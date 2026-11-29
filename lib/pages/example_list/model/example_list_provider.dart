// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:komandor_start/app/di/network_providers.dart';
// import 'package:komandor_start/shared/lib/pagination.dart';

// class ExampleListNotifier
//     extends AsyncNotifier<PaginationState<ChargingSessionListModel>> {
//    get _api =>
//       ref.read(restClientProvider).jobs;

//   var _isLoadingMore = false;

//   @override
//   Future<PaginationState<ChargingSessionListModel>> build() async {
//     final result = await _api
//         .getApiUsersChargingSessions(offset: 0, limit: pageSize)
//         .then((value) => value.sessions);

//     return PaginationState<ChargingSessionListModel>(
//       items: result.items ?? [],
//       totalCount: result.totalCount,
//       offset: result.offset,
//       limit: result.limit,
//     );
//   }

//   Future<void> loadMore() async {
//     final current = state.value;
    
//     if (current == null || !current.hasMore || _isLoadingMore) {
//       return;
//     }

//     _isLoadingMore = true;
//     try {
//       final result = await _api
//           .getApiUsersChargingSessions(
//             offset: current.items.length,
//             limit: pageSize,
//           )
//           .then((value) => value.sessions);

//       state = AsyncData(
//         current.copyWith(
//           items: [...current.items, ...(result.items ?? [])],
//           offset: result.offset,
//           limit: result.limit,
//           totalCount: result.totalCount,
//         ),
//       );
//     } finally {
//       _isLoadingMore = false;
//     }
//   }
// }

// final exampleListProvider = AsyncNotifierProvider.autoDispose(
//   ExampleListNotifier.new,
// );
