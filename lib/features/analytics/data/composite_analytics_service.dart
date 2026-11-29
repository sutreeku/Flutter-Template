import 'package:komandor_start/features/analytics/domain/analytics_service.dart';

class CompositeAnalyticsService implements AnalyticsService {
  CompositeAnalyticsService(this._services);

  final List<AnalyticsService> _services;

  @override
  Future<void> init() async {
    for (final service in _services) {
      await service.init();
    }
  }

  @override
  Future<void> setUserId(String? userId) async {
    for (final service in _services) {
      await service.setUserId(userId);
    }
  }

  @override
  Future<void> logEvent(String name, {Map<String, Object>? parameters}) async {
    for (final service in _services) {
      await service.logEvent(name, parameters: parameters);
    }
  }

  @override
  Future<void> logScreenView(String screenName) async {
    for (final service in _services) {
      await service.logScreenView(screenName);
    }
  }
}
