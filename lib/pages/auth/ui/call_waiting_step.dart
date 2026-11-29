import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:komandor_start/shared/i18n/translations.g.dart';
import 'package:komandor_start/shared/lib/phone_validator.dart';
import 'package:komandor_start/pages/auth/states/challenge_state.dart';
import 'package:komandor_start/shared/ui/alert.dart';
import 'package:komandor_start/shared/ui/exception_text.dart';
import 'package:material_ui/material_ui.dart';

import 'package:komandor_start/pages/auth/lib/call_launcher.dart';
import 'package:komandor_start/pages/auth/providers/auth_provider.dart';
import 'package:komandor_start/shared/ui/action_button.dart';

class CallWaitingStep extends ConsumerStatefulWidget {
  final VoidCallback onBack;

  const CallWaitingStep({super.key, required this.onBack});

  @override
  ConsumerState<CallWaitingStep> createState() => _CallWaitingStepState();
}

class _CallWaitingStepState extends ConsumerState<CallWaitingStep>
    with WidgetsBindingObserver {
  Timer? _timer;

  Duration _timeToExpire = Duration.zero;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addObserver(this);

    _updateTime();

    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _updateTime());
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) return;

    // Recalculate countdown after returning from the system dialer.
    _updateTime();

    // Immediately request the latest challenge status.
    ref.read(challengeProvider.notifier).refreshStatusNow();
  }

  void _updateTime() {
    if (!mounted) return;

    final challenge = ref.read(challengeProvider).data;
    final expiresAt = challenge.expiresAt;

    if (expiresAt == null) return;

    final remaining = expiresAt.difference(DateTime.now());

    setState(() {
      _timeToExpire = remaining.isNegative ? Duration.zero : remaining;
    });

    if (remaining.isNegative &&
        (challenge.step == ChallengeStep.idle ||
            challenge.step == ChallengeStep.checking)) {
      ref.read(challengeProvider.notifier).expireChallenge();
    }
  }

  String _formatDuration(Duration duration) {
    final minutes = duration.inMinutes;
    final seconds = duration.inSeconds % 60;

    return '${minutes.toString().padLeft(2, '0')}:'
        '${seconds.toString().padLeft(2, '0')}';
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _timer?.cancel();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);
    final challengeState = ref.watch(challengeProvider);

    final challenge = challengeState.data;
    final confirmationNumber = challenge.confirmationNumber;

    final isExpired = challenge.step == ChallengeStep.failed;

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (challengeState.error != null) ...[
              Alert(text: ExceptionText(exception: challengeState.error!)),
              const SizedBox(height: 12),
            ],

            Text(
              t.auth.callOnNumber,
              style: const TextStyle(color: Color(0xFF101917), fontSize: 15),
            ),

            const SizedBox(height: 4),

            SelectableText(
              confirmationNumber.isNotEmpty
                  ? PhoneValidator.format(confirmationNumber)
                  : '-',
              style: const TextStyle(
                color: Color(0xFF101917),
                fontWeight: FontWeight.w600,
                fontSize: 22,
              ),
            ),

            const SizedBox(height: 12),

            if (isExpired) ...[
              Text(
                t.auth.confirmationExpired,
                style: const TextStyle(color: Color(0xFF5E6F6D), fontSize: 14),
              ),
            ] else ...[
              Text(
                '${t.auth.confirmationInstructions(time: _formatDuration(_timeToExpire))}\n${t.auth.callWillBeDroppedAutomatically}',
                style: const TextStyle(color: Color(0xFF101917), fontSize: 15),
              ),
            ],

            const SizedBox(height: 16),

            ActionButton(
              label: isExpired ? t.auth.retryAttempt : t.auth.call,
              onPressed: isExpired
                  ? widget.onBack
                  : () {
                      unawaited(CallLauncher.call(confirmationNumber));
                    },
            ),

            const SizedBox(height: 16),

            Text(
              '${t.auth.callFrom} ${PhoneValidator.format(authState.phone)}',
              textAlign: TextAlign.center,
              style: const TextStyle(color: Color(0xFF5E6F6D), fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }
}
