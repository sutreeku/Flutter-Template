import 'package:dio/dio.dart';
import 'package:dio_cache_interceptor/dio_cache_interceptor.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:komandor_start/shared/api/generated/mobile_api.dart';
import 'package:talker_dio_logger/talker_dio_logger.dart';
import 'package:komandor_start/features/auth/auth_providers.dart';
import 'package:komandor_start/features/auth/data/auth_interceptor.dart';
import 'package:komandor_start/features/auth/data/keycloak_auth_client.dart';
import 'package:komandor_start/shared/api/api_error_mapper.dart';
import 'package:komandor_start/shared/api/app_exception.dart';
import 'package:komandor_start/shared/config/env_providers.dart';
import 'package:komandor_start/shared/logging/app_providers.dart';
import 'package:komandor_start/shared/ui/error_snackbar.dart';

final apiErrorMapperProvider = Provider<ApiErrorMapper>((ref) {
  return const ApiErrorMapper();
});

final cacheOptionsProvider = Provider<CacheOptions>((ref) {
  return CacheOptions(
    store: MemCacheStore(),
    maxStale: const Duration(days: 7),
  );
});

final dioProvider = Provider<Dio>((ref) {
  final env = ref.watch(envConfigProvider);
  final talker = ref.watch(talkerProvider);
  final tokenStorage = ref.watch(tokenStorageProvider);
  final errorMapper = ref.watch(apiErrorMapperProvider);
  final snackbars = ref.watch(errorSnackbarControllerProvider);
  final cacheOptions = ref.watch(cacheOptionsProvider);

  final dio = Dio(
    BaseOptions(
      baseUrl: env.apiBaseUrl,
      connectTimeout: const Duration(seconds: 20),
      receiveTimeout: const Duration(seconds: 20),
      sendTimeout: const Duration(seconds: 20),
      headers: const {'Accept': 'application/json'},
    ),
  );

  final refreshDio = Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 20),
      receiveTimeout: const Duration(seconds: 20),
    ),
  );

  final authClient = KeycloakAuthClient(dio: refreshDio, env: env);

  dio.interceptors.addAll([
    AuthInterceptor(
      tokenStorage: tokenStorage,
      authClient: authClient,
      talker: talker,
      dio: dio,
      onSessionExpired: () => ref.read(authSessionProvider.notifier).clear(),
    ),
    DioCacheInterceptor(options: cacheOptions),
    TalkerDioLogger(
      talker: talker,
      settings: const TalkerDioLoggerSettings(printRequestHeaders: true),
    ),
    InterceptorsWrapper(
      onError: (error, handler) {
        final mapped = errorMapper.map(error);
        if (error.requestOptions.extra['skipErrorSnackbar'] != true &&
            mapped.isUserFacing) {
          snackbars.show(mapped);
        }
        handler.next(
          DioException(
            requestOptions: error.requestOptions,
            response: error.response,
            type: error.type,
            error: mapped,
            message: mapped.message,
          ),
        );
      },
    ),
  ]);

  ref
    ..onDispose(dio.close)
    ..onDispose(refreshDio.close);

  return dio;
});

final mobileApiProvider = Provider<MobileApi>(
  (ref) => MobileApi(ref.watch(dioProvider)),
);

extension DioSafeCall on Dio {
  Future<T> safe<T>(Future<T> Function() call) async {
    try {
      return await call();
    } on DioException catch (error) {
      final mapped = error.error;
      if (mapped is AppException) {
        throw mapped;
      }
      throw const ApiErrorMapper().map(error);
    }
  }
}
