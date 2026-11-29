import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:komandor_start/shared/api/api_error_mapper.dart';
import 'package:komandor_start/shared/api/app_exception.dart';

void main() {
  const mapper = ApiErrorMapper();

  test('maps connection errors to network', () {
    final mapped = mapper.map(
      DioException(
        requestOptions: RequestOptions(path: '/'),
        type: DioExceptionType.connectionError,
      ),
    );
    expect(mapped.kind, AppErrorKind.network);
  });

  test('maps 401 to unauthorized', () {
    final mapped = mapper.map(
      DioException(
        requestOptions: RequestOptions(path: '/'),
        type: DioExceptionType.badResponse,
        response: Response(
          requestOptions: RequestOptions(path: '/'),
          statusCode: 401,
          data: {'message': 'nope'},
        ),
      ),
    );
    expect(mapped.kind, AppErrorKind.unauthorized);
    expect(mapped.message, 'nope');
  });
}
