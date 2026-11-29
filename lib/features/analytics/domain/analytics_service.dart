abstract class AnalyticsService {
  Future<void> init();

  Future<void> setUserId(String? userId);

  Future<void> logEvent(String name, {Map<String, Object>? parameters});

  Future<void> logScreenView(String screenName);
}

class NoopAnalyticsService implements AnalyticsService {
  @override
  Future<void> init() async {}

  @override
  Future<void> setUserId(String? userId) async {}

  @override
  Future<void> logEvent(String name, {Map<String, Object>? parameters}) async {}

  @override
  Future<void> logScreenView(String screenName) async {}
}
