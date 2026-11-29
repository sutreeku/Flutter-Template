import 'package:komandor_start/features/analytics/domain/analytics_service.dart';
import 'package:talker/talker.dart';

class AmplitudeAnalyticsService implements AnalyticsService {
  AmplitudeAnalyticsService({required this.apiKey, required Talker talker})
    : _talker = talker;

  final String apiKey;
  final Talker _talker;

  @override
  Future<void> init() async {
    _talker.info('Amplitude stub init (key length: ${apiKey.length})');
  }

  @override
  Future<void> setUserId(String? userId) async {
    _talker.debug('Amplitude.setUserId($userId)');
  }

  @override
  Future<void> logEvent(String name, {Map<String, Object>? parameters}) async {
    _talker.debug('Amplitude.logEvent($name, $parameters)');
  }

  @override
  Future<void> logScreenView(String screenName) async {
    _talker.debug('Amplitude.logScreenView($screenName)');
  }
}
