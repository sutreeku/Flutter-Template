import 'dart:async';

import 'package:dio/dio.dart';
import 'package:komandor_start/features/auth/data/token_storage.dart';
import 'package:komandor_start/features/auth/domain/auth_tokens.dart';
import 'package:komandor_start/shared/api/generated/mobile_api.dart';
import 'package:talker/talker.dart';

typedef OnSessionExpired = FutureOr<void> Function();

class AuthInterceptor extends QueuedInterceptor {
  AuthInterceptor({
    required TokenStorage tokenStorage,
    // required KeycloakAuthClient authClient,
    required MobileApi authClient,
    required Talker talker,
    required Dio dio,
    this.onSessionExpired,
  }) : _tokenStorage = tokenStorage,
       _authClient = authClient,
       _talker = talker,
       _dio = dio;

  final TokenStorage _tokenStorage;
  final MobileApi _authClient;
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

    try {
      final tokens = await _tokenStorage.read();

      if (tokens != null && tokens.hasAccessToken) {
        options.headers['Authorization'] = 'Bearer ${tokens.accessToken}';
      }

      handler.next(options);
    } catch (error, stackTrace) {
      _talker.handle(error, stackTrace, 'Failed to read auth tokens');
      handler.reject(DioException(requestOptions: options, error: error));
    }
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (err.response?.statusCode != 401 ||
        err.requestOptions.extra['skipAuth'] == true) {
      handler.next(err);
      return;
    }

    if (err.requestOptions.extra['retried'] == true) {
      await _expireSession();
      handler.next(err);
      return;
    }

    try {
      final authorization =
          err.requestOptions.headers['Authorization'] as String?;

      final failedAccessToken = authorization?.startsWith('Bearer ') == true
          ? authorization!.substring(7)
          : null;

      final tokens = await _refreshTokens(failedAccessToken);

      if (tokens == null || !tokens.hasAccessToken) {
        await _expireSession();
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

      await _expireSession();

      handler.next(err);
    }
  }

  Future<AuthTokens?> _refreshTokens(String? failedAccessToken) {
    return _refreshFuture ??= _performRefresh(
      failedAccessToken,
    ).whenComplete(() => _refreshFuture = null);
  }

  Future<AuthTokens?> _performRefresh(String? failedAccessToken) async {
    final current = await _tokenStorage.read();

    if (current == null || !current.hasRefreshToken) {
      return null;
    }

    // Another request may already have refreshed the token.
    // In that case, reuse the new access token instead of refreshing again.
    if (failedAccessToken != null &&
        current.hasAccessToken &&
        current.accessToken != failedAccessToken) {
      return current;
    }

    final response = await _authClient.mobile
        .mobileRefreshAuthMobileRefreshPost(
          body: MobileRefreshRequest$Request(
            refreshToken: current.refreshToken,
          ),
        );

    final refreshed = AuthTokens(
      accessToken: response.accessToken,
      refreshToken: response.refreshToken,
    );

    await _tokenStorage.write(refreshed);

    return refreshed;
  }

  Future<void> _expireSession() async {
    if (onSessionExpired != null) {
      await onSessionExpired!.call();
    } else {
      await _tokenStorage.clear();
    }
  }
}
