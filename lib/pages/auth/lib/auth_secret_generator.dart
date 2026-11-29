import 'dart:convert';
import 'dart:math';

import 'package:uuid/uuid.dart';

class AuthSecretGenerator {
  static final Random _random = Random.secure();

  static String generateToken() {
    final bytes = List<int>.generate(32, (_) => _random.nextInt(256));

    return base64Url.encode(bytes).replaceAll('=', '');
  }

  static String generateRequestId() {
    return const Uuid().v4();
  }
}
