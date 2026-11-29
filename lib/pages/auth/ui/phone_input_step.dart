import 'package:komandor_start/shared/i18n/translations.g.dart';
import 'package:komandor_start/shared/lib/phone_validator.dart';
import 'package:komandor_start/shared/ui/action_button.dart';
import 'package:komandor_start/shared/ui/alert.dart';
import 'package:komandor_start/shared/ui/consent_checkbox.dart';
import 'package:komandor_start/shared/ui/exception_text.dart';
import 'package:komandor_start/shared/ui/phone_input.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:komandor_start/pages/auth/providers/auth_provider.dart';

class PhoneInputStep extends ConsumerStatefulWidget {
  const PhoneInputStep({super.key});

  @override
  ConsumerState<PhoneInputStep> createState() => _PhoneInputStepState();
}

class _PhoneInputStepState extends ConsumerState<PhoneInputStep> {
  late final TextEditingController _phoneController;

  @override
  void initState() {
    super.initState();

    _phoneController = TextEditingController(
      text: ref.read(authProvider).phone.replaceFirst(RegExp(r'^\+7'), ''),
    );
  }

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  void _hideKeyboard() {
    FocusScope.of(context).unfocus();
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);
    final challengeState = ref.watch(challengeProvider);

    final isPhoneValid = PhoneValidator.isValid(authState.phone);

    final canSubmit =
        isPhoneValid &&
        authState.personalDataConsent &&
        !challengeState.isLoading;

    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: _hideKeyboard,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (challengeState.error != null) ...[
                        Alert(
                          text: ExceptionText(exception: challengeState.error!),
                        ),
                        const SizedBox(height: 12),
                      ],

                      PhoneInput(
                        label: t.auth.phoneNumber,
                        controller: _phoneController,
                        error: authState.phone.isNotEmpty && !isPhoneValid,
                        onChanged: (value) {
                          ref.read(authProvider.notifier).updatePhone(value);
                        },
                      ),

                      const SizedBox(height: 16),

                      ConsentCheckbox(
                        label: t.auth.personalDataConsent,
                        value: authState.personalDataConsent,
                        onChanged: (value) {
                          _hideKeyboard();
                          ref
                              .read(authProvider.notifier)
                              .setPersonalDataConsent(value);
                        },
                      ),

                      const SizedBox(height: 16),

                      ActionButton(
                        label: t.auth.continueButton,
                        loading: challengeState.isLoading,
                        onPressed: canSubmit
                            ? () async {
                                _hideKeyboard();
                                await ref
                                    .read(challengeProvider.notifier)
                                    .createChallenge();
                              }
                            : null,
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
