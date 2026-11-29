import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:komandor_start/features/app_config/app_config_providers.dart';
import 'package:komandor_start/shared/config/env_providers.dart';
import 'package:komandor_start/shared/i18n/translations.g.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

class ForceUpdatePage extends ConsumerWidget {
  const ForceUpdatePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final gate = ref.watch(appGateControllerProvider).value;
    final storeUrl = gate?.config?.storeUrl ?? ref.watch(envConfigProvider).storeUrl;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(),
              Icon(
                Icons.system_update,
                size: 64,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(height: 24),
              Text(
                t.forceUpdate.title,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 12),
              Text(
                t.forceUpdate.message,
                textAlign: TextAlign.center,
              ),
              const Spacer(),
              FilledButton(
                onPressed: () async {
                  final uri = Uri.parse(storeUrl);
                  await launchUrl(uri, mode: LaunchMode.externalApplication);
                },
                child: Text(t.forceUpdate.action),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
