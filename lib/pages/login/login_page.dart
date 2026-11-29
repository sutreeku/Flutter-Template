import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:komandor_start/features/auth/auth_providers.dart';
import 'package:komandor_start/shared/api/api_error_mapper.dart';
import 'package:komandor_start/shared/api/app_exception.dart';
import 'package:komandor_start/shared/config/env_providers.dart';
import 'package:komandor_start/shared/i18n/translations.g.dart';
import 'package:komandor_start/shared/ui/app_action_button.dart';
import 'package:komandor_start/shared/ui/app_text_field.dart';
import 'package:komandor_start/shared/ui/auth_scaffold.dart';
import 'package:komandor_start/shared/ui/phone_or_email_formatter.dart';
import 'package:komandor_start/shared/ui/theme_build_context.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  var _submitting = false;
  String? _errorText;

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _submitting = true;
      _errorText = null;
    });

    try {
      await ref.read(authSessionProvider.notifier).login(
            username: PhoneOrEmailFormatter.normalizeForAuth(
              _usernameController.text,
            ),
            password: _passwordController.text,
          );
    } on AppException catch (error) {
      setState(() => _errorText = _messageFor(error));
    } on DioException catch (error) {
      setState(
        () => _errorText = _messageFor(const ApiErrorMapper().map(error)),
      );
    } on Object catch (_) {
      setState(() => _errorText = t.errors.unknown);
    } finally {
      if (mounted) {
        setState(() => _submitting = false);
      }
    }
  }

  String _messageFor(AppException error) {
    if (error.message == 'invalidCredentials') {
      return t.auth.invalidCredentials;
    }
    return switch (error.kind) {
      AppErrorKind.network => t.errors.network,
      AppErrorKind.unauthorized => t.auth.invalidCredentials,
      AppErrorKind.forbidden => t.errors.forbidden,
      AppErrorKind.validation => t.errors.validation,
      AppErrorKind.server => t.errors.server,
      AppErrorKind.unknown || AppErrorKind.cancelled => t.errors.unknown,
    };
  }

  Future<void> _demoLogin() async {
    setState(() {
      _submitting = true;
      _errorText = null;
    });
    try {
      await ref.read(authSessionProvider.notifier).loginDemo();
    } finally {
      if (mounted) {
        setState(() => _submitting = false);
      }
    }
  }

  void _onForgotPassword() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(t.auth.forgotPasswordComingSoon)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final env = ref.watch(envConfigProvider);
    final styles = context.textTheme;
    final colors = context.colorTheme;

    return AuthScaffold(
      body: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(t.auth.loginTitle, style: styles.authTitle),
            const SizedBox(height: 8),
            Text(t.auth.loginSubtitle, style: styles.authSubtitle),
            const SizedBox(height: 32),
            AppTextField(
              controller: _usernameController,
              label: t.auth.username,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              autofillHints: const [
                AutofillHints.username,
                AutofillHints.email,
                AutofillHints.telephoneNumber,
              ],
              inputFormatters: const [PhoneOrEmailFormatter()],
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return t.auth.usernameRequired;
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            AppPasswordField(
              controller: _passwordController,
              label: t.auth.password,
              textInputAction: TextInputAction.done,
              autofillHints: const [AutofillHints.password],
              onFieldSubmitted: (_) => _submit(),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return t.auth.passwordRequired;
                }
                return null;
              },
            ),
            const SizedBox(height: 12),
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton(
                onPressed: _submitting ? null : _onForgotPassword,
                child: Text(t.auth.forgotPassword),
              ),
            ),
            if (_errorText != null) ...[
              const SizedBox(height: 12),
              Text(
                _errorText!,
                style: styles.bodyMedium.copyWith(color: colors.error),
              ),
            ],
            const SizedBox(height: 24),
            AppActionButton(
              label: t.auth.signIn,
              loading: _submitting,
              onPressed: _submit,
            ),
            if (kDebugMode || env.flavor.isDev) ...[
              const SizedBox(height: 12),
              OutlinedButton(
                onPressed: _submitting ? null : _demoLogin,
                child: Text(t.auth.demoLogin),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
