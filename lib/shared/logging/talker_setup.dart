import 'package:flutter/foundation.dart';
import 'package:talker_flutter/talker_flutter.dart';

Talker createTalker() {
  if (kReleaseMode) {
    return TalkerFlutter.init(
      settings: TalkerSettings(useConsoleLogs: false),
    );
  }
  return TalkerFlutter.init();
}
