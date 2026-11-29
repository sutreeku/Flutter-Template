import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:komandor_start/app/di/network_providers.dart';
import 'package:komandor_start/features/auth/auth_providers.dart';
import 'package:komandor_start/features/auth/domain/auth_tokens.dart';
import 'package:komandor_start/pages/auth/lib/auth_secret_generator.dart';
import 'package:komandor_start/shared/api/api_error_mapper.dart';
import 'package:komandor_start/shared/api/app_exception.dart';
import 'package:komandor_start/shared/lib/async_state.dart/async_state.dart';
import 'package:komandor_start/shared/lib/phone_validator.dart';
import 'package:komandor_start/pages/auth/states/auth_state.dart';
import 'package:komandor_start/pages/auth/states/challenge_state.dart';
import 'package:komandor_start/shared/api/generated/mobile_api.dart';

const challengeExpirationTime = Duration(minutes: 5);
const challengePollingInterval = Duration(seconds: 15);

final authProvider = NotifierProvider<AuthNotifier, AuthState>(
  AuthNotifier.new,
);

final challengeProvider =
    NotifierProvider<ChallengeNotifier, AsyncState<ChallengeState>>(
      ChallengeNotifier.new,
    );

class AuthNotifier extends Notifier<AuthState> {
  @override
  AuthState build() {
    return AuthState(token: AuthSecretGenerator.generateToken());
  }

  void updatePhone(String value) {
    state = state.copyWith(phone: value);
  }

  void setPersonalDataConsent(bool value) {
    state = state.copyWith(personalDataConsent: value);
  }

  void startNewAttempt() {
    state = state.copyWith(
      step: AuthStep.phoneInput,
      token: AuthSecretGenerator.generateToken(),
      requestId: AuthSecretGenerator.generateRequestId(),
    );

    ref.read(challengeProvider.notifier).reset();
  }

  void setStep(AuthStep step) {
    state = state.copyWith(step: step);
  }
}

class ChallengeNotifier extends Notifier<AsyncState<ChallengeState>> {
  late final MobileApi _api;

  Timer? _pollingTimer;
  Timer? _expirationTimer;
  bool _isPolling = false;
  bool _isDisposed = false;
  int _attemptId = 0;

  @override
  AsyncState<ChallengeState> build() {
    _api = ref.read(mobileApiProvider);

    ref.onDispose(() {
      _isDisposed = true;
      _stopTimers();
    });

    return const AsyncState(data: ChallengeState());
  }

  Future<void> createChallenge() async {
    if (state.isLoading) return;

    final auth = ref.read(authProvider);

    if (!PhoneValidator.isValid(auth.phone) || !auth.personalDataConsent) {
      return;
    }

    if (auth.requestId == null) {
      ref.read(authProvider.notifier).startNewAttempt();
    }
    final currentAuth = ref.read(authProvider);
    final attemptId = ++_attemptId;
    _stopTimers();

    state = const AsyncState(data: ChallengeState(), isLoading: true);

    await _api.mobile
        .startMobileCallAuthMobileCallChallengesPost(
          body: MobileCallStartRequest$Request(
            phone: PhoneValidator.normalize(currentAuth.phone),
            token: currentAuth.token,
            requestId: currentAuth.requestId!,
            personalDataConsent:
                MobileCallStartRequestPersonalDataConsent.true2,
          ),
        )
        .then((response) async {
          if (_isDisposed || attemptId != _attemptId) return;

          if (response.hasMobilePasswordRequiredResponse) {
            state = const AsyncState(
              data: ChallengeState(step: ChallengeStep.failed),
              error: AppException(
                kind: AppErrorKind.unknown,
                message: 'Необходим вход по паролю',
              ),
            );
            return;
          }

          final number = response.asMobileCallStartResponse!.confirmationNumber;
          final expiresAt = DateTime.now().add(challengeExpirationTime);
          final challengeId = response.asMobileCallStartResponse!.challengeId;

          state = AsyncState(
            data: ChallengeState(
              confirmationNumber: number,
              expiresAt: expiresAt,
              challengeId: challengeId,
            ),
          );

          ref.read(authProvider.notifier).setStep(AuthStep.waitingForCall);
          _startExpirationTimer(attemptId);
          unawaited(startPolling());
        })
        .onError((error, _) {
          if (_isDisposed || attemptId != _attemptId || error == null) return;

          state = AsyncState(
            data: const ChallengeState(),
            error: const ApiErrorMapper().map(error),
          );
        });
  }

  // polling

  Future<void> startPolling() async {
    if (_isPolling) return;

    final challenge = state.data;

    if (challenge.step != ChallengeStep.idle || challenge.expiresAt == null) {
      return;
    }

    if (!challenge.expiresAt!.isAfter(DateTime.now())) {
      expireChallenge();
      return;
    }

    _isPolling = true;

    final attemptId = _attemptId;

    _pollingTimer = Timer.periodic(challengePollingInterval, (_) async {
      await _checkStatus(attemptId);
    });

    await _checkStatus(attemptId);
  }

  void _startExpirationTimer(int attemptId) {
    _expirationTimer?.cancel();

    final expiresAt = state.data.expiresAt;

    if (expiresAt == null) return;

    final remaining = expiresAt.difference(DateTime.now());

    if (remaining <= Duration.zero) {
      expireChallenge();
      return;
    }

    _expirationTimer = Timer(remaining, () {
      if (attemptId != _attemptId) return;

      expireChallenge();
    });
  }

  Future<void> _completeChallenge() async {
    final token = ref.read(authProvider).token;
    final challengeId = state.data.challengeId;

    await _api.mobile
        .finishMobileCallAuthMobileCallChallengesChallengeIdCompletePost(
          challengeId: challengeId,
          body: MobileCallTokenRequest$Request(token: token),
        )
        .then((response) async {
          ref.read(authProvider.notifier).setStep(AuthStep.accountCreated);
          await ref
              .read(authSessionProvider.notifier)
              .setTokens(
                AuthTokens(
                  accessToken: response.accessToken,
                  refreshToken: response.refreshToken,
                ),
              );
        })
        .onError((error, _) {
          if (_isDisposed || error == null) return;

          state = AsyncState(
            data: const ChallengeState(),
            error: const ApiErrorMapper().map(error),
          );
        });
    ;
  }

  Future<void> _checkStatus(int attemptId) async {
    if (!_isPolling ||
        _isDisposed ||
        attemptId != _attemptId ||
        state.data.step != ChallengeStep.idle) {
      return;
    }

    final challengeId = state.data.challengeId;
    final token = ref.read(authProvider).token;

    if (challengeId.isEmpty) return;

    state = state.copyWith(
      data: state.data.copyWith(step: ChallengeStep.checking),
    );

    await _api.mobile
        .mobileCallStatusAuthMobileCallChallengesChallengeIdStatusPost(
          challengeId: challengeId,
          body: MobileCallTokenRequest$Request(token: token),
        )
        .then((response) {
          if (_isDisposed || attemptId != _attemptId) return;

          final expiresAt = state.data.expiresAt;

          if (expiresAt == null || !expiresAt.isAfter(DateTime.now())) {
            expireChallenge();
            return;
          }

          if (response.status == MobileCallStatusResponseStatus.confirmed) {
            completePolling();
            unawaited(_completeChallenge());
            return;
          }

          if (response.status == MobileCallStatusResponseStatus.expired) {
            expireChallenge();
            return;
          }

          state = state.copyWith(
            data: state.data.copyWith(step: ChallengeStep.idle),
            error: null,
          );
        })
        .onError((error, _) {
          if (_isDisposed || attemptId != _attemptId || error == null) return;

          state = AsyncState(
            data: const ChallengeState(),
            error: const ApiErrorMapper().map(error),
          );
        });
    ;
  }

  void refreshStatusNow() {
    if (!_isPolling || _isDisposed) return;

    final challenge = state.data;
    final expiresAt = challenge.expiresAt;

    if (expiresAt == null || !expiresAt.isAfter(DateTime.now())) {
      expireChallenge();
      return;
    }

    if (challenge.step == ChallengeStep.idle) {
      unawaited(_checkStatus(_attemptId));
    }
  }

  void completePolling() {
    if (state.data.step != ChallengeStep.idle &&
        state.data.step != ChallengeStep.checking) {
      return;
    }

    _stopTimers();

    state = state.copyWith(
      data: state.data.copyWith(step: ChallengeStep.success),
      isLoading: false,
    );
  }

  void expireChallenge() {
    if (state.data.step != ChallengeStep.idle &&
        state.data.step != ChallengeStep.checking) {
      return;
    }

    _stopTimers();

    state = AsyncState(data: state.data.copyWith(step: ChallengeStep.failed));
  }

  void cancelChallenge() {
    if (state.data.step == ChallengeStep.success) {
      return;
    }

    _attemptId++;
    _stopTimers();

    state = AsyncState(data: state.data.copyWith(step: ChallengeStep.failed));
  }

  void reset() {
    _attemptId++;
    _stopTimers();

    state = const AsyncState(data: ChallengeState());
  }

  void _stopTimers() {
    _pollingTimer?.cancel();
    _expirationTimer?.cancel();

    _pollingTimer = null;
    _expirationTimer = null;

    _isPolling = false;
  }
}
