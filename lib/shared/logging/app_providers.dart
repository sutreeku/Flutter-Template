import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:komandor_start/shared/logging/talker_setup.dart';
import 'package:talker_flutter/talker_flutter.dart';

final talkerProvider = Provider<Talker>((ref) {
  return createTalker();
});
