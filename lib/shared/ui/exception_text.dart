import 'package:flutter/widgets.dart';
import 'package:komandor_start/shared/api/app_exception.dart';
import 'package:komandor_start/shared/i18n/translations.g.dart';

class ExceptionText extends StatelessWidget {
  final AppException exception;

  const ExceptionText({super.key, required this.exception});

  @override
  Widget build(BuildContext context) {
    return Text(switch (exception.kind) {
      AppErrorKind.network => t.errors.network,
      AppErrorKind.unauthorized => t.errors.unauthorized,
      AppErrorKind.forbidden => t.errors.forbidden,
      AppErrorKind.validation => t.errors.validation,
      AppErrorKind.server => t.errors.server,
      AppErrorKind.unknown => t.errors.unknown,
      AppErrorKind.cancelled => t.errors.unknown,
      AppErrorKind.tooManyRequests => t.errors.tooManyRequests,
    });
  }
}
