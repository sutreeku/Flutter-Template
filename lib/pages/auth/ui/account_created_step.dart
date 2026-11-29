import 'package:go_router/go_router.dart';
import 'package:komandor_start/shared/i18n/translations.g.dart';
import 'package:material_ui/material_ui.dart';

import 'package:komandor_start/shared/ui/action_button.dart';

class AccountCreatedStep extends StatelessWidget {
  const AccountCreatedStep({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                Center(
                  child: Container(
                    width: 64,
                    height: 64,
                    decoration: const BoxDecoration(
                      color: Color(0xFF0D7F75),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.shield_outlined,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                Text(
                  t.auth.accountCreated,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Color(0xFF101917),
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                  ),
                ),

                const SizedBox(height: 12),

                Text(
                  t.auth.completeProfileDescription,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Color(0xFF667471),
                    fontSize: 13,
                  ),
                ),

                const SizedBox(height: 12),

                ActionButton(
                  label: t.auth.completeProfile,
                  onPressed: () => context.go('/edit-profile'),
                ),

                const SizedBox(height: 8),

                ActionButton(
                  variant: ActionButtonVariant.text,
                  label: t.auth.later,
                  onPressed: () => context.go('/home'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
