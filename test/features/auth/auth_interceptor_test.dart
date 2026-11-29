import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:komandor_start/features/auth/data/auth_interceptor.dart';
import 'package:komandor_start/features/auth/data/keycloak_auth_client.dart';
import 'package:komandor_start/features/auth/data/token_storage.dart';
import 'package:komandor_start/features/auth/domain/auth_tokens.dart';
import 'package:komandor_start/shared/config/env_config.dart';
import 'package:komandor_start/shared/config/flavor.dart';
import 'package:komandor_start/shared/storage/secure_storage.dart';
import 'package:talker/talker.dart';

class _MemoryStorage implements SecureStorage {
  final map = <String, String>{};

  @override
  Future<void> delete({required String key}) async => map.remove(key);

  @override
  Future<void> deleteAll() async => map.clear();

  @override
  Future<String?> read({required String key}) async => map[key];

  @override
  Future<void> write({required String key, required String? value}) async {
    if (value == null) {
      map.remove(key);
    } else {
      map[key] = value;
    }
  }
}

void main() {
  test('AuthInterceptor refreshes once and retries request', () async {
    final storage = TokenStorage(_MemoryStorage());
    await storage.write(
      const AuthTokens(accessToken: 'old', refreshToken: 'refresh-1'),
    );

    var refreshCalls = 0;
    var protectedCalls = 0;

    final dio = Dio();
    final refreshDio = Dio();
    Future<ResponseBody> handle(RequestOptions options) async {
      if (options.uri.path.contains('openid-connect/token') ||
          options.path.contains('openid-connect/token')) {
        refreshCalls++;
        return ResponseBody.fromString(
          '{"access_token":"new","refresh_token":"refresh-2"}',
          200,
          headers: {
            Headers.contentTypeHeader: [Headers.jsonContentType],
          },
        );
      }

      protectedCalls++;
      final auth = options.headers['Authorization'];
      if (auth == 'Bearer old') {
        return ResponseBody.fromString('unauthorized', 401);
      }
      if (auth == 'Bearer new') {
        return ResponseBody.fromString('{"ok":true}', 200);
      }
      return ResponseBody.fromString('fail', 500);
    }

    dio.httpClientAdapter = _Adapter(onFetch: handle);
    refreshDio.httpClientAdapter = _Adapter(onFetch: handle);

    final talker = Talker();
    const env = EnvConfig(
      flavor: Flavor.dev,
      apiBaseUrl: 'https://example.com',
      keycloakAuthUrl: 'https://example.com',
      keycloakClientId: 'client',
      keycloakScope: 'openid',
      keycloakRedirectUrl: 'app://login-callback',
      storeUrl: 'https://apps.apple.com',
      enableFirebase: false,
      enableAnalytics: false,
      enableCrashlytics: false,
      enableAmplitude: false,
      amplitudeApiKey: '',
      appDisplayName: 'Test',
    );

    dio.interceptors.add(
      AuthInterceptor(
        tokenStorage: storage,
        authClient: KeycloakAuthClient(dio: refreshDio, env: env),
        talker: talker,
        dio: dio,
      ),
    );

    final response = await dio.get<dynamic>('/api/secure');
    expect(response.statusCode, 200);
    expect(refreshCalls, 1);
    expect(protectedCalls, 2);

    final tokens = await storage.read();
    expect(tokens?.accessToken, 'new');
    expect(tokens?.refreshToken, 'refresh-2');
  });
}

typedef FetchHandler = Future<ResponseBody> Function(RequestOptions options);

class _Adapter implements HttpClientAdapter {
  _Adapter({required this.onFetch});

  final FetchHandler onFetch;

  @override
  void close({bool force = false}) {}

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<List<int>>? requestStream,
    Future<void>? cancelFuture,
  ) {
    return onFetch(options);
  }
}
