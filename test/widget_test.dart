import 'package:flutter_test/flutter_test.dart';
import 'package:komandor_start/shared/config/flavor.dart';

void main() {
  test('Flavor.fromString falls back to dev', () {
    expect(Flavor.fromString('prod'), Flavor.prod);
    expect(Flavor.fromString('unknown'), Flavor.dev);
  });
}
