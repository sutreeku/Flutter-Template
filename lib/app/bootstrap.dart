import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:komandor_start/app/firebase_bootstrap.dart';
import 'package:komandor_start/app/app.dart';
import 'package:komandor_start/features/analytics/analytics_providers.dart';
import 'package:komandor_start/features/push/push_providers.dart';
import 'package:komandor_start/shared/config/env_providers.dart';
import 'package:komandor_start/shared/config/flavor.dart';
import 'package:komandor_start/shared/i18n/translations.g.dart';
import 'package:komandor_start/shared/logging/app_providers.dart';
import 'package:komandor_start/shared/logging/talker_setup.dart';
import 'package:material_ui/material_ui.dart';
import 'package:talker_riverpod_logger/talker_riverpod_logger.dart';

Future<void> bootstrap(Flavor flavor) async {
  WidgetsFlutterBinding.ensureInitialized();

  final talker = createTalker()..info('Bootstrapping flavor=${flavor.name}');

  final container = ProviderContainer(
    overrides: [talkerProvider.overrideWithValue(talker)],
    observers: [TalkerRiverpodObserver(talker: talker)],
  );

  final env = container.read(envConfigProvider);
  talker.info('Env apiBaseUrl=${env.apiBaseUrl}');

  await LocaleSettings.useDeviceLocale();

  final firebaseReady = await const FirebaseBootstrap().init(
    env: env,
    talker: talker,
  );

  if (firebaseReady) {
    await container.read(analyticsServiceProvider).init();
    try {
      await container.read(pushNotificationServiceProvider).init();
    } on Object catch (error, stackTrace) {
      talker.handle(error, stackTrace, 'Push init failed');
    }
  }

  runApp(
    UncontrolledProviderScope(
      container: container,
      child: TranslationProvider(child: const KomandorStartApp()),
    ),
  );
}
