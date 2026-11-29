import 'package:equatable/equatable.dart';

enum AppErrorKind {
  network,
  unauthorized,
  forbidden,
  validation,
  server,
  unknown,
  cancelled,
  tooManyRequests,
}

class AppException extends Equatable implements Exception {
  const AppException({
    required this.kind,
    required this.message,
    this.code,
    this.statusCode,
    this.method,
    this.endpoint,
    this.cause,
  });

  final AppErrorKind kind;
  final String message;
  final String? code;
  final int? statusCode;
  final String? method;
  final String? endpoint;
  final Object? cause;

  bool get isUserFacing => kind != AppErrorKind.cancelled;

  /// Payload for debug copy from the error snackbar.
  Map<String, Object?> toDebugJson() => {
    'method': method,
    'endpoint': endpoint,
    'statusCode': statusCode,
    'code': code,
    'message': message,
    'kind': kind.name,
  };

  @override
  List<Object?> get props => [
    kind,
    message,
    code,
    statusCode,
    method,
    endpoint,
  ];

  @override
  String toString() =>
      'AppException(kind: $kind, code: $code, status: $statusCode, '
      'endpoint: $method $endpoint, message: $message)';
}
