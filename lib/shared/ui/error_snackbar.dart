import 'dart:async';
import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:komandor_start/shared/api/app_exception.dart';
import 'package:komandor_start/shared/i18n/translations.g.dart';
import 'package:komandor_start/shared/ui/exception_text.dart';
import 'package:material_ui/material_ui.dart';

final errorSnackbarControllerProvider = Provider<ErrorSnackbarController>((
  ref,
) {
  final controller = ErrorSnackbarController();
  ref.onDispose(controller.dispose);
  return controller;
});

class ErrorSnackbarController {
  final _controller = StreamController<AppException>.broadcast();

  Stream<AppException> get stream => _controller.stream;

  void show(AppException exception) {
    if (!exception.isUserFacing) {
      return;
    }
    _controller.add(exception);
  }

  void dispose() {
    unawaited(_controller.close());
  }
}

class ErrorSnackbarHost extends ConsumerStatefulWidget {
  const ErrorSnackbarHost({required this.child, super.key});

  final Widget child;

  @override
  ConsumerState<ErrorSnackbarHost> createState() => _ErrorSnackbarHostState();
}

class _ErrorSnackbarHostState extends ConsumerState<ErrorSnackbarHost> {
  StreamSubscription<AppException>? _subscription;

  @override
  void initState() {
    super.initState();
    _subscription = ref
        .read(errorSnackbarControllerProvider)
        .stream
        .listen(_onError);
  }

  @override
  void dispose() {
    unawaited(_subscription?.cancel());
    super.dispose();
  }

  void _onError(AppException exception) {
    final messenger = ScaffoldMessenger.maybeOf(context);
    if (messenger == null) {
      return;
    }

    final t = Translations.of(context);

    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 8),
          content: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => _copyErrorDetails(messenger, exception),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ExceptionText(exception: exception),
                      const SizedBox(height: 2),
                      Text(
                        t.errors.tapToCopyDetails,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(Icons.copy_outlined, size: 18),
              ],
            ),
          ),
        ),
      );
  }

  Future<void> _copyErrorDetails(
    ScaffoldMessengerState messenger,
    AppException exception,
  ) async {
    final json = const JsonEncoder.withIndent(
      '  ',
    ).convert(exception.toDebugJson());
    await Clipboard.setData(ClipboardData(text: json));

    if (!mounted) {
      return;
    }

    final t = Translations.of(context);
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(t.errors.detailsCopied),
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
        ),
      );
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
