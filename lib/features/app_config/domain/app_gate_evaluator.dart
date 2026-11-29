import 'package:komandor_start/features/app_config/domain/app_config.dart';
import 'package:package_info_plus/package_info_plus.dart';

class VersionComparator {
  const VersionComparator();

  /// Returns true when [current] is strictly lower than [minimum].
  bool isLower(String current, String minimum) {
    final currentParts = _parse(current);
    final minimumParts = _parse(minimum);
    final length = currentParts.length > minimumParts.length
        ? currentParts.length
        : minimumParts.length;

    for (var i = 0; i < length; i++) {
      final a = i < currentParts.length ? currentParts[i] : 0;
      final b = i < minimumParts.length ? minimumParts[i] : 0;
      if (a < b) {
        return true;
      }
      if (a > b) {
        return false;
      }
    }
    return false;
  }
}

List<int> _parse(String version) {
  return version
      .split('+')
      .first
      .split('.')
      .map((part) => int.tryParse(part.replaceAll(RegExp('[^0-9]'), '')) ?? 0)
      .toList();
}

class AppGateEvaluator {
  AppGateEvaluator({
    VersionComparator comparator = const VersionComparator(),
  }) : _comparator = comparator;

  final VersionComparator _comparator;

  AppGateState evaluate({
    required AppRemoteConfig config,
    required PackageInfo packageInfo,
  }) {
    if (!config.isServiceAvailable) {
      return AppGateState(
        status: AppGateStatus.maintenance,
        config: config,
        currentVersion: packageInfo.version,
      );
    }

    if (_comparator.isLower(packageInfo.version, config.minAppVersion)) {
      return AppGateState(
        status: AppGateStatus.forceUpdate,
        config: config,
        currentVersion: packageInfo.version,
      );
    }

    return AppGateState(
      status: AppGateStatus.ready,
      config: config,
      currentVersion: packageInfo.version,
    );
  }
}
