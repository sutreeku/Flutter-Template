import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:komandor_start/features/auth/domain/auth_tokens.dart';
import 'package:komandor_start/shared/api/app_exception.dart';
import 'package:komandor_start/shared/config/env_config.dart';

/// Keycloak ROPC for Tomcell realm (`UserClient`).
class KeycloakAuthClient {
  KeycloakAuthClient({
    required Dio dio,
    required EnvConfig env,
  })  : _dio = dio,
        _env = env;

  final Dio _dio;
  final EnvConfig _env;

  Future<AuthTokens> login({
    required String username,
    required String password,
  }) async {
    try {
      final response = await _dio.post<dynamic>(
        _env.keycloakTokenUrl,
        data: {
          'client_id': _env.keycloakClientId,
          'grant_type': 'password',
          'username': username,
          'password': password,
        },
        options: Options(
          contentType: Headers.formUrlEncodedContentType,
          headers: const {
            'cache-control': 'no-cache',
          },
          responseType: ResponseType.json,
          extra: const {'skipAuth': true, 'skipErrorSnackbar': true},
        ),
      );
      return _tokensFromResponse(response.data);
    } on DioException catch (error) {
      final status = error.response?.statusCode;
      if (status == 401 || status == 400) {
        throw const AppException(
          kind: AppErrorKind.unauthorized,
          message: 'invalidCredentials',
          statusCode: 401,
        );
      }
      rethrow;
    }
  }

  Future<AuthTokens> refresh(String refreshToken) async {
    final response = await _dio.post<dynamic>(
      _env.keycloakTokenUrl,
      data: {
        'client_id': _env.keycloakClientId,
        'grant_type': 'refresh_token',
        'refresh_token': refreshToken,
      },
      options: Options(
        contentType: Headers.formUrlEncodedContentType,
        headers: const {
          'cache-control': 'no-cache',
        },
        responseType: ResponseType.json,
        extra: const {'skipAuth': true, 'skipErrorSnackbar': true},
      ),
    );
    return _tokensFromResponse(response.data, fallbackRefresh: refreshToken);
  }

  AuthTokens _tokensFromResponse(
    Object? raw, {
    String? fallbackRefresh,
  }) {
    final data = _asMap(raw);
    final access = data['access_token'] as String?;
    final refresh = data['refresh_token'] as String? ?? fallbackRefresh;

    if (access == null || access.isEmpty || refresh == null || refresh.isEmpty) {
      throw StateError('Keycloak response missing tokens');
    }

    return AuthTokens(accessToken: access, refreshToken: refresh);
  }

  Map<String, dynamic> _asMap(Object? raw) {
    if (raw is Map<String, dynamic>) {
      return raw;
    }
    if (raw is Map) {
      return Map<String, dynamic>.from(raw);
    }
    if (raw is String) {
      return Map<String, dynamic>.from(jsonDecode(raw) as Map);
    }
    throw StateError('Unexpected Keycloak payload: ${raw.runtimeType}');
  }
}
