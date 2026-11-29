import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:komandor_start/shared/config/env_config.dart';

final envConfigProvider = Provider<EnvConfig>((ref) {
  return EnvConfig.fromEnvironment();
});
