import 'dart:async';

import 'package:dio/dio.dart';
import 'package:komandor_start/features/auth/data/keycloak_auth_client.dart';
import 'package:komandor_start/features/auth/data/token_storage.dart';
import 'package:komandor_start/features/auth/domain/auth_tokens.dart';
import 'package:talker/talker.dart';

typedef OnSessionExpired = FutureOr<void> Function();

class AuthInterceptor extends QueuedInterceptor {
  AuthInterceptor({
    required TokenStorage tokenStorage,
    required KeycloakAuthClient authClient,
    required Talker talker,
    required Dio dio,
    this.onSessionExpired,
  })  : _tokenStorage = tokenStorage,
        _authClient = authClient,
        _talker = talker,
        _dio = dio;

  final TokenStorage _tokenStorage;
  final KeycloakAuthClient _authClient;
  final Talker _talker;
  final Dio _dio;
  final OnSessionExpired? onSessionExpired;

  Future<AuthTokens?>? _refreshFuture;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (options.extra['skipAuth'] == true) {
      handler.next(options);
      return;
    }

    final tokens = await _tokenStorage.read();
    if (tokens != null && tokens.hasAccessToken) {
      options.headers['Authorization'] = 'Bearer ${tokens.accessToken}';
    }
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (err.response?.statusCode != 401 || err.requestOptions.extra['skipAuth'] == true) {
      handler.next(err);
      return;
    }

    if (err.requestOptions.extra['retried'] == true) {
      await onSessionExpired?.call();
      handler.next(err);
      return;
    }

    try {
      final tokens = await _refreshTokens();
      if (tokens == null || !tokens.hasAccessToken) {
        await onSessionExpired?.call();
        handler.next(err);
        return;
      }

      final request = err.requestOptions
        ..headers['Authorization'] = 'Bearer ${tokens.accessToken}'
        ..extra['retried'] = true;

      final response = await _dio.fetch<dynamic>(request);
      handler.resolve(response);
    } on Object catch (error, stackTrace) {
      _talker.handle(error, stackTrace, 'Token refresh failed');
      await _tokenStorage.clear();
      await onSessionExpired?.call();
      handler.next(err);
    }
  }

  Future<AuthTokens?> _refreshTokens() {
    return _refreshFuture ??= () async {
      try {
        final current = await _tokenStorage.read();
        if (current == null || !current.hasRefreshToken) {
          return null;
        }
        final refreshed = await _authClient.refresh(current.refreshToken);
        await _tokenStorage.write(refreshed);
        return refreshed;
      } finally {
        _refreshFuture = null;
      }
    }();
  }
}
