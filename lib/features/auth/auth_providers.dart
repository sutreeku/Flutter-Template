import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:komandor_start/features/auth/data/keycloak_auth_client.dart';
import 'package:komandor_start/features/auth/data/onboarding_storage.dart';
import 'package:komandor_start/features/auth/data/token_storage.dart';
import 'package:komandor_start/features/auth/domain/auth_tokens.dart';
import 'package:komandor_start/shared/config/env_providers.dart';
import 'package:komandor_start/shared/storage/flutter_secure_storage_impl.dart';
import 'package:komandor_start/shared/storage/secure_storage.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_providers.g.dart';

final secureStorageProvider = Provider<SecureStorage>((ref) {
  return FlutterSecureStorageImpl();
});

final tokenStorageProvider = Provider<TokenStorage>((ref) {
  return TokenStorage(ref.watch(secureStorageProvider));
});

final onboardingStorageProvider = Provider<OnboardingStorage>((ref) {
  return OnboardingStorage(ref.watch(secureStorageProvider));
});

final keycloakAuthClientProvider = Provider<KeycloakAuthClient>((ref) {
  return KeycloakAuthClient(
    dio: Dio(),
    env: ref.watch(envConfigProvider),
  );
});

@Riverpod(keepAlive: true)
class AuthSession extends _$AuthSession {
  @override
  Future<AuthTokens?> build() async {
    return ref.watch(tokenStorageProvider).read();
  }

  Future<void> setTokens(AuthTokens tokens) async {
    await ref.read(tokenStorageProvider).write(tokens);
    state = AsyncData(tokens);
  }

  Future<void> clear() async {
    await ref.read(tokenStorageProvider).clear();
    state = const AsyncData(null);
  }

  Future<void> login({
    required String username,
    required String password,
  }) async {
    final tokens = await ref.read(keycloakAuthClientProvider).login(
          username: username,
          password: password,
        );
    await setTokens(tokens);
  }

  /// Local session for UI flow when Keycloak Direct Access Grants are unavailable.
  Future<void> loginDemo() async {
    await setTokens(
      const AuthTokens(
        accessToken: 'demo-access-token',
        refreshToken: 'demo-refresh-token',
      ),
    );
  }
}

@Riverpod(keepAlive: true)
class OnboardingCompleted extends _$OnboardingCompleted {
  @override
  Future<bool> build() async {
    return ref.watch(onboardingStorageProvider).isCompleted();
  }

  Future<void> complete() async {
    await ref.read(onboardingStorageProvider).markCompleted();
    state = const AsyncData(true);
  }
}
