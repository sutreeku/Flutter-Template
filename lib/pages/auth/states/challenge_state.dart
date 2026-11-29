import 'package:freezed_annotation/freezed_annotation.dart';

part 'challenge_state.freezed.dart';

enum ChallengeStep { idle, checking, success, failed }

@freezed
abstract class ChallengeState with _$ChallengeState {
  const factory ChallengeState({
    @Default('') String challengeId,
    @Default('') String confirmationNumber,
    DateTime? expiresAt,
    @Default(ChallengeStep.idle) ChallengeStep step,
  }) = _ChallengeState;
}
