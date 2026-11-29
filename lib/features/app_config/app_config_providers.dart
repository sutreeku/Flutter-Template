import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:komandor_start/features/app_config/data/mock_app_config_repository.dart';
import 'package:komandor_start/features/app_config/domain/app_config.dart';
import 'package:komandor_start/features/app_config/domain/app_gate_evaluator.dart';
import 'package:komandor_start/shared/config/env_providers.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_config_providers.g.dart';

final appConfigRepositoryProvider = Provider<AppConfigRepository>((ref) {
  final env = ref.watch(envConfigProvider);
  return MockAppConfigRepository(
    // Flip these flags to demo gate screens.
    storeUrl: env.storeUrl,
  );
});

final appGateEvaluatorProvider = Provider<AppGateEvaluator>((ref) {
  return AppGateEvaluator();
});

@Riverpod(keepAlive: true)
class AppGateController extends _$AppGateController {
  @override
  Future<AppGateState> build() async {
    return _load();
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = AsyncData(await _load());
  }

  Future<AppGateState> _load() async {
    try {
      final config = await ref.read(appConfigRepositoryProvider).fetch();
      final packageInfo = await PackageInfo.fromPlatform();
      return ref.read(appGateEvaluatorProvider).evaluate(
            config: config,
            packageInfo: packageInfo,
          );
    } on Object catch (error) {
      return AppGateState(
        status: AppGateStatus.error,
        errorMessage: error.toString(),
      );
    }
  }
}
