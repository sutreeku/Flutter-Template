import 'package:go_router/go_router.dart';
import 'package:komandor_start/shared/i18n/translations.g.dart';
import 'package:komandor_start/shared/ui/app_action_button.dart';
import 'package:komandor_start/shared/ui/app_text_field.dart';
import 'package:komandor_start/shared/ui/auth_scaffold.dart';
import 'package:komandor_start/shared/ui/theme_build_context.dart';
import 'package:material_ui/material_ui.dart';

/// Mock registration UI — no backend logic yet.
class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onSubmit() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(t.auth.signUpComingSoon)),
    );
    context.go('/login');
  }

  @override
  Widget build(BuildContext context) {
    final styles = context.textTheme;

    return AuthScaffold(
      showBack: true,
      body: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(t.auth.signUpTitle, style: styles.authTitle),
            const SizedBox(height: 8),
            Text(t.auth.signUpSubtitle, style: styles.authSubtitle),
            const SizedBox(height: 32),
            AppTextField(
              controller: _nameController,
              label: t.auth.name,
              textInputAction: TextInputAction.next,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return t.auth.nameRequired;
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            AppTextField(
              controller: _emailController,
              label: t.auth.email,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return t.auth.emailRequired;
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            AppPasswordField(
              controller: _passwordController,
              label: t.auth.password,
              textInputAction: TextInputAction.done,
              onFieldSubmitted: (_) => _onSubmit(),
              validator: (value) {
                if (value == null || value.length < 6) {
                  return t.auth.passwordMinLength;
                }
                return null;
              },
            ),
            const SizedBox(height: 24),
            AppActionButton(
              label: t.auth.signUp,
              onPressed: _onSubmit,
            ),
            const SizedBox(height: 12),
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton(
                onPressed: () => context.go('/login'),
                child: Text(t.auth.haveAccount),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
