import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:talker_flutter/talker_flutter.dart';
import 'package:komandor_start/features/auth/auth_providers.dart';
import 'package:komandor_start/shared/config/env_providers.dart';
import 'package:komandor_start/shared/i18n/translations.g.dart';
import 'package:komandor_start/shared/logging/app_providers.dart';
import 'package:komandor_start/shared/ui/theme_build_context.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final env = ref.watch(envConfigProvider);
    final session = ref.watch(authSessionProvider);
    final text = context.textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(t.home.title),
        actions: [
          if (kDebugMode)
            IconButton(
              tooltip: t.home.openLogs,
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) =>
                        TalkerScreen(talker: ref.read(talkerProvider)),
                  ),
                );
              },
              icon: const Icon(Icons.bug_report_outlined),
            ),
          // IconButton(
          //   tooltip: t.auth.signOut,
          //   onPressed: () => ref.read(authSessionProvider.notifier).clear(),
          //   icon: const Icon(Icons.logout),
          // ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(t.home.subtitle, style: text.headlineSmall),
            const SizedBox(height: 12),
            Text(
              t.home.flavor(flavor: env.flavor.name),
              style: text.bodyMedium,
            ),
            const SizedBox(height: 8),
            Text(
              session.when(
                data: (tokens) => tokens == null
                    ? t.home.sessionAnonymous
                    : t.home.sessionActive(
                        token: tokens.accessToken.substring(
                          0,
                          tokens.accessToken.length.clamp(0, 8),
                        ),
                      ),
                loading: () => t.home.sessionLoading,
                error: (e, _) => t.home.sessionError(error: '$e'),
              ),
              style: text.bodyMuted,
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () => context.push('/example-list'),
                child: Text(t.home.openExampleList),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
