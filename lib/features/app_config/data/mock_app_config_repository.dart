import 'package:komandor_start/features/app_config/domain/app_config.dart';

abstract class AppConfigRepository {
  Future<AppRemoteConfig> fetch();
}

/// Toggle flags here to simulate backend gate responses.
class MockAppConfigRepository implements AppConfigRepository {
  MockAppConfigRepository({
    this.minAppVersion = '1.0.0',
    this.isServiceAvailable = true,
    this.storeUrl,
    this.maintenanceMessage,
  });

  final String minAppVersion;
  final bool isServiceAvailable;
  final String? storeUrl;
  final String? maintenanceMessage;

  @override
  Future<AppRemoteConfig> fetch() async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    return AppRemoteConfig(
      minAppVersion: minAppVersion,
      isServiceAvailable: isServiceAvailable,
      storeUrl: storeUrl,
      maintenanceMessage: maintenanceMessage,
    );
  }
}
