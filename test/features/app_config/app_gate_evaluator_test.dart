import 'package:flutter_test/flutter_test.dart';
import 'package:komandor_start/features/app_config/domain/app_config.dart';
import 'package:komandor_start/features/app_config/domain/app_gate_evaluator.dart';
import 'package:package_info_plus/package_info_plus.dart';

void main() {
  const comparator = VersionComparator();
  final evaluator = AppGateEvaluator();

  group('VersionComparator', () {
    test('detects lower versions', () {
      expect(comparator.isLower('1.0.0', '1.0.1'), isTrue);
      expect(comparator.isLower('1.0.0', '2.0.0'), isTrue);
      expect(comparator.isLower('1.0.0', '1.0.0'), isFalse);
      expect(comparator.isLower('1.2.0', '1.1.9'), isFalse);
    });
  });

  group('AppGateEvaluator', () {
    final packageInfo = PackageInfo(
      appName: 'Komandor.Start',
      packageName: 'com.example.komandor.start',
      version: '1.0.0',
      buildNumber: '1',
    );

    test('returns forceUpdate when behind min version', () {
      final state = evaluator.evaluate(
        config: const AppRemoteConfig(
          minAppVersion: '1.1.0',
          isServiceAvailable: true,
        ),
        packageInfo: packageInfo,
      );
      expect(state.status, AppGateStatus.forceUpdate);
    });

    test('returns maintenance when service unavailable', () {
      final state = evaluator.evaluate(
        config: const AppRemoteConfig(
          minAppVersion: '1.0.0',
          isServiceAvailable: false,
        ),
        packageInfo: packageInfo,
      );
      expect(state.status, AppGateStatus.maintenance);
    });

    test('returns ready when version ok and service up', () {
      final state = evaluator.evaluate(
        config: const AppRemoteConfig(
          minAppVersion: '1.0.0',
          isServiceAvailable: true,
        ),
        packageInfo: packageInfo,
      );
      expect(state.status, AppGateStatus.ready);
    });
  });
}
