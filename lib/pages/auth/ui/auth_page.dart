import 'package:flutter/services.dart';
import 'package:komandor_start/pages/auth/ui/account_created_step.dart';
import 'package:komandor_start/shared/i18n/translations.g.dart';
import 'package:komandor_start/shared/ui/app_version.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:komandor_start/pages/auth/providers/auth_provider.dart';
import 'package:komandor_start/pages/auth/states/auth_state.dart';
import 'package:komandor_start/pages/auth/ui/call_waiting_step.dart';
import 'package:komandor_start/pages/auth/ui/phone_input_step.dart';

class AuthPage extends ConsumerWidget {
  const AuthPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);

    return Scaffold(
      appBar: AppBar(
        systemOverlayStyle: const SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.dark, // Android
          statusBarBrightness: Brightness.light, // iOS
        ),
        titleSpacing: authState.step == AuthStep.waitingForCall ? 0 : null,
        title: Text(switch (authState.step) {
          AuthStep.phoneInput => t.auth.phoneLoginTitle,
          AuthStep.waitingForCall => t.auth.waitingForCallTitle,
          AuthStep.accountCreated => t.auth.accountCreatedTitle,
        }),
        leading: authState.step == AuthStep.waitingForCall
            ? IconButton(
                onPressed: () =>
                    ref.read(authProvider.notifier).startNewAttempt(),
                icon: const Icon(Icons.arrow_back),
              )
            : null,
      ),

      resizeToAvoidBottomInset: true,
      backgroundColor: const Color(0xFFF4F7F7),

      body: SafeArea(
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 170),
          reverseDuration: const Duration(milliseconds: 170),
          switchInCurve: Curves.easeOutCubic,
          switchOutCurve: Curves.easeInCubic,
          transitionBuilder: (child, animation) {
            final slideAnimation = Tween<Offset>(
              begin: const Offset(0, 0.025),
              end: Offset.zero,
            ).animate(animation);

            final scaleAnimation = Tween<double>(
              begin: 0.985,
              end: 1,
            ).animate(animation);

            return FadeTransition(
              opacity: animation,
              child: SlideTransition(
                position: slideAnimation,
                child: ScaleTransition(scale: scaleAnimation, child: child),
              ),
            );
          },
          child: switch (authState.step) {
            AuthStep.phoneInput => const PhoneInputStep(
              key: ValueKey(AuthStep.phoneInput),
            ),
            AuthStep.waitingForCall => CallWaitingStep(
              key: const ValueKey(AuthStep.waitingForCall),
              onBack: () => ref.read(authProvider.notifier).startNewAttempt(),
            ),
            AuthStep.accountCreated => const AccountCreatedStep(
              key: ValueKey(AuthStep.accountCreated),
            ),
          },
        ),
      ),

      bottomNavigationBar: const Padding(
        padding: EdgeInsets.only(bottom: 12, top: 8),
        child: AppVersion(),
      ),
    );
  }
}
