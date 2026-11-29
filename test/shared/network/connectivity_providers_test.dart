import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:komandor_start/shared/network/connectivity_providers.dart';

void main() {
  test('isConnectivityOnline returns false when all results are none', () {
    expect(isConnectivityOnline([ConnectivityResult.none]), isFalse);
    expect(
      isConnectivityOnline([ConnectivityResult.none, ConnectivityResult.none]),
      isFalse,
    );
  });

  test('isConnectivityOnline returns true when any interface is available', () {
    expect(isConnectivityOnline([ConnectivityResult.wifi]), isTrue);
    expect(
      isConnectivityOnline([
        ConnectivityResult.none,
        ConnectivityResult.mobile,
      ]),
      isTrue,
    );
  });
}
