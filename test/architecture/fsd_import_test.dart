import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('FSD layer import rules', () {
    final violations = <String>[];

    final sharedFiles = _dartFiles('lib/shared');
    for (final file in sharedFiles) {
      final content = File(file).readAsStringSync();
      if (content.contains('package:komandor_start/features/') ||
          content.contains('package:komandor_start/pages/') ||
          content.contains('package:komandor_start/app/')) {
        violations.add('$file imports upper FSD layer');
      }
    }

    final featureFiles = _dartFiles('lib/features');
    for (final file in featureFiles) {
      final content = File(file).readAsStringSync();
      if (content.contains('package:komandor_start/pages/') ||
          content.contains('package:komandor_start/app/')) {
        violations.add('$file imports pages/app');
      }

      final relative = file.replaceFirst('lib/features/', '');
      final currentFeature = relative.split('/').first;
      final crossImports = RegExp(
        'package:komandor_start/features/([a-z_]+)/',
      ).allMatches(content);
      for (final match in crossImports) {
        final other = match.group(1)!;
        if (other != currentFeature &&
            content.contains('features/$other/data/') &&
            !file.endsWith('index.dart') &&
            other != 'auth') {
          violations.add('$file deep-imports feature $other data');
        }
      }
    }

    expect(violations, isEmpty, reason: violations.join('\n'));
  });
}

List<String> _dartFiles(String root) {
  final dir = Directory(root);
  if (!dir.existsSync()) {
    return const [];
  }
  return dir
      .listSync(recursive: true)
      .whereType<File>()
      .where((f) => f.path.endsWith('.dart') && !f.path.endsWith('.g.dart'))
      .where((f) => !f.path.contains('/generated/'))
      .map((f) => f.path)
      .toList();
}
