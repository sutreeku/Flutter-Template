import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:komandor_start/features/analytics/domain/analytics_service.dart';
import 'package:talker/talker.dart';

class FirebaseAnalyticsService implements AnalyticsService {
  FirebaseAnalyticsService({
    required Talker talker,
    FirebaseAnalytics? analytics,
  })  : _talker = talker,
        _analytics = analytics ?? FirebaseAnalytics.instance;

  final Talker _talker;
  final FirebaseAnalytics _analytics;

  @override
  Future<void> init() async {
    _talker.info('FirebaseAnalytics initialized');
  }

  @override
  Future<void> setUserId(String? userId) {
    return _analytics.setUserId(id: userId);
  }

  @override
  Future<void> logEvent(String name, {Map<String, Object>? parameters}) {
    return _analytics.logEvent(name: name, parameters: parameters);
  }

  @override
  Future<void> logScreenView(String screenName) {
    return _analytics.logScreenView(screenName: screenName);
  }
}
