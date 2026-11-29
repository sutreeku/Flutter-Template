import 'dart:io';

import 'package:dio/dio.dart';
import 'package:komandor_start/shared/api/app_exception.dart';

class ApiErrorMapper {
  const ApiErrorMapper();

  AppException map(Object error) {
    if (error is AppException) {
      return error;
    }

    if (error is DioException) {
      return _mapDio(error);
    }

    return AppException(
      kind: AppErrorKind.unknown,
      message: error.toString(),
      cause: error,
    );
  }

  AppException _mapDio(DioException error) {
    final method = error.requestOptions.method;
    final endpoint = error.requestOptions.uri.toString();

    switch (error.type) {
      case DioExceptionType.cancel:
        return AppException(
          kind: AppErrorKind.cancelled,
          message: 'Request cancelled',
          method: method,
          endpoint: endpoint,
          cause: error,
        );
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.connectionError:
      case DioExceptionType.transformTimeout:
        return AppException(
          kind: AppErrorKind.network,
          message: 'Network error',
          method: method,
          endpoint: endpoint,
          cause: error,
        );
      case DioExceptionType.badResponse:
        return _mapResponse(error);
      case DioExceptionType.badCertificate:
      case DioExceptionType.unknown:
        if (error.error is SocketException) {
          return AppException(
            kind: AppErrorKind.network,
            message: 'Network error',
            method: method,
            endpoint: endpoint,
            cause: error,
          );
        }
        return AppException(
          kind: AppErrorKind.unknown,
          message: error.message ?? 'Unknown error',
          method: method,
          endpoint: endpoint,
          cause: error,
        );
    }
  }

  AppException _mapResponse(DioException error) {
    final statusCode = error.response?.statusCode;
    final data = error.response?.data;
    String? code;
    var message = error.message ?? 'Request failed';

    if (data is Map<String, dynamic>) {
      code = data['errorCode']?.toString() ?? data['code']?.toString();
      message =
          data['message']?.toString() ??
          data['title']?.toString() ??
          data['detail']?.toString() ??
          message;
    }

    final kind = switch (statusCode) {
      401 => AppErrorKind.unauthorized,
      403 => AppErrorKind.forbidden,
      400 || 422 => AppErrorKind.validation,
      final code when code != null && code >= 500 => AppErrorKind.server,
      429 => AppErrorKind.tooManyRequests,
      _ => AppErrorKind.unknown,
    };

    return AppException(
      kind: kind,
      message: message,
      code: code,
      statusCode: statusCode,
      method: error.requestOptions.method,
      endpoint: error.requestOptions.uri.toString(),
      cause: error,
    );
  }
}
