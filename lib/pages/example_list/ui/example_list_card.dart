// import 'package:komandor_start/shared/api/generated/models/charging_session_list_model.dart';
// import 'package:komandor_start/shared/ui/theme_build_context.dart';
// import 'package:material_ui/material_ui.dart';

// class ExampleListCard extends StatelessWidget {
//   const ExampleListCard({required this.item, super.key});

//   final ChargingSessionListModel item;

//   @override
//   Widget build(BuildContext context) {
//     final colors = context.colorTheme;
//     final text = context.textTheme;

//     return Card(
//       margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
//       color: colors.surfaceMuted,
//       elevation: 0,
//       child: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(item.station.name, style: text.titleLarge),
//             const SizedBox(height: 4),
//             Text(item.status.json ?? item.status.name, style: text.bodyMuted),
//             const SizedBox(height: 8),
//             Text(
//               '${item.energy.toStringAsFixed(1)} kWh · ${item.amount.toStringAsFixed(0)} AMD',
//               style: text.bodyMedium,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
