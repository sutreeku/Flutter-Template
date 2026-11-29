import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_state.freezed.dart';

enum AuthStep { phoneInput, waitingForCall, accountCreated }

@freezed
abstract class AuthState with _$AuthState {
  const factory AuthState({
    required String token,
    @Default(AuthStep.phoneInput) AuthStep step,
    @Default(null) String? requestId,
    @Default('') String phone,
    @Default(false) bool personalDataConsent,
  }) = _AuthState;
}