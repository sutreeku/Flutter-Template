import 'package:komandor_start/shared/ui/auth_app_bar.dart';
import 'package:komandor_start/shared/ui/auth_gradient_background.dart';
import 'package:material_ui/material_ui.dart';

/// Shared layout for authorization screens.
class AuthScaffold extends StatelessWidget {
  const AuthScaffold({
    required this.body,
    super.key,
    this.showBack = false,
    this.bottom,
  });

  final Widget body;
  final bool showBack;
  final Widget? bottom;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AuthAppBar(showBack: showBack),
      body: AuthGradientBackground(
        child: SafeArea(
          top: false,
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 32, 16, 24),
                  child: body,
                ),
              ),
              if (bottom != null)
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  child: bottom,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
