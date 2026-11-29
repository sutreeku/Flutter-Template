import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:komandor_start/features/analytics/data/amplitude_analytics_service.dart';
import 'package:komandor_start/features/analytics/data/composite_analytics_service.dart';
import 'package:komandor_start/features/analytics/data/firebase_analytics_service.dart';
import 'package:komandor_start/features/analytics/domain/analytics_service.dart';
import 'package:komandor_start/shared/config/env_providers.dart';
import 'package:komandor_start/shared/logging/app_providers.dart';

final analyticsServiceProvider = Provider<AnalyticsService>((ref) {
  final env = ref.watch(envConfigProvider);
  final talker = ref.watch(talkerProvider);
  final services = <AnalyticsService>[];

  if (env.enableAnalytics && env.enableFirebase) {
    services.add(FirebaseAnalyticsService(talker: talker));
  }

  if (env.enableAmplitude) {
    services.add(
      AmplitudeAnalyticsService(
        apiKey: env.amplitudeApiKey,
        talker: talker,
      ),
    );
  }

  if (services.isEmpty) {
    return NoopAnalyticsService();
  }

  return CompositeAnalyticsService(services);
});
