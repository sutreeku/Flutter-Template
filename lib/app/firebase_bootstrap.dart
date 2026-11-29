import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:komandor_start/shared/config/env_config.dart';
import 'package:talker_flutter/talker_flutter.dart';

class FirebaseBootstrap {
  const FirebaseBootstrap();

  Future<bool> init({
    required EnvConfig env,
    required Talker talker,
  }) async {
    if (!env.enableFirebase) {
      talker.info('Firebase disabled by env');
      return false;
    }

    try {
      await Firebase.initializeApp();
      talker.info('Firebase initialized');

      if (env.enableCrashlytics && !kIsWeb) {
        FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;
        PlatformDispatcher.instance.onError = (error, stack) {
          FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
          return true;
        };
        await FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(!kDebugMode);
      }

      return true;
    } on Object catch (error, stackTrace) {
      talker.handle(error, stackTrace, 'Firebase init failed (placeholder config?)');
      return false;
    }
  }
}
