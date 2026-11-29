import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:komandor_start/features/app_config/app_config_providers.dart';
import 'package:komandor_start/shared/i18n/translations.g.dart';
import 'package:material_ui/material_ui.dart';

class MaintenancePage extends ConsumerWidget {
  const MaintenancePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final message = ref
        .watch(appGateControllerProvider)
        .value
        ?.config
        ?.maintenanceMessage;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(),
              Icon(
                Icons.cloud_off_outlined,
                size: 64,
                color: Theme.of(context).colorScheme.error,
              ),
              const SizedBox(height: 24),
              Text(
                t.maintenance.title,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 12),
              Text(
                message ?? t.maintenance.message,
                textAlign: TextAlign.center,
              ),
              const Spacer(),
              OutlinedButton(
                onPressed: () =>
                    ref.read(appGateControllerProvider.notifier).refresh(),
                child: Text(t.common.retry),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
