// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:komandor_start/pages/example_list/model/example_list_provider.dart';
// import 'package:komandor_start/pages/example_list/ui/example_list_card.dart';
// import 'package:komandor_start/shared/i18n/translations.g.dart';
// import 'package:material_ui/material_ui.dart';

// class ExampleListPage extends ConsumerStatefulWidget {
//   const ExampleListPage({super.key});

//   @override
//   ConsumerState<ExampleListPage> createState() => _ExampleListPageState();
// }

// class _ExampleListPageState extends ConsumerState<ExampleListPage> {
//   final _controller = ScrollController();

//   @override
//   void initState() {
//     super.initState();
//     _controller.addListener(_onScroll);
//   }

//   @override
//   void dispose() {
//     _controller
//       ..removeListener(_onScroll)
//       ..dispose();
//     super.dispose();
//   }

//   void _onScroll() {
//     if (!_controller.hasClients) {
//       return;
//     }
//     final position = _controller.position;
//     if (position.pixels >= position.maxScrollExtent - 200) {
//       ref.read(exampleListProvider.notifier).loadMore();
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final state = ref.watch(exampleListProvider);

//     return Scaffold(
//       appBar: AppBar(title: Text(t.exampleList.title)),
//       body: state.when(
//         data: (data) {
//           if (data.items.isEmpty) {
//             return const Center(child: Text('Empty'));
//           }

//           final showLoader = data.hasMore;

//           return ListView.builder(
//             controller: _controller,
//             itemCount: data.items.length + (showLoader ? 1 : 0),
//             itemBuilder: (context, index) {
//               if (index >= data.items.length) {
//                 return const Padding(
//                   padding: EdgeInsets.all(24),
//                   child: Center(
//                     child: SizedBox(
//                       width: 24,
//                       height: 24,
//                       child: CircularProgressIndicator(strokeWidth: 2),
//                     ),
//                   ),
//                 );
//               }

//               return ExampleListCard(item: data.items[index]);
//             },
//           );
//         },
//         error: (error, stackTrace) => Center(child: Text(error.toString())),
//         loading: () => const Center(child: CircularProgressIndicator()),
//       ),
//     );
//   }
// }
