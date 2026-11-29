import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final connectivityProvider = StreamProvider<List<ConnectivityResult>>((
  ref,
) async* {
  final connectivity = Connectivity();
  yield await connectivity.checkConnectivity();
  yield* connectivity.onConnectivityChanged;
});

bool isConnectivityOnline(List<ConnectivityResult> results) {
  return results.isNotEmpty &&
      !results.every((result) => result == ConnectivityResult.none);
}

final isOnlineProvider = Provider<bool>((ref) {
  final async = ref.watch(connectivityProvider);
  return async.when(
    data: isConnectivityOnline,
    loading: () => true,
    error: (_, __) => false,
  );
});
