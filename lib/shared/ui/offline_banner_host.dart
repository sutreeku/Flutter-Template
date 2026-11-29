import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:komandor_start/shared/network/connectivity_providers.dart';
import 'package:komandor_start/shared/ui/offline_connectivity_banner.dart';
import 'package:material_ui/material_ui.dart';

class OfflineBannerHost extends ConsumerWidget {
  const OfflineBannerHost({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isOnline = ref.watch(isOnlineProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AnimatedSize(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
          alignment: Alignment.topCenter,
          child: isOnline
              ? const SizedBox.shrink()
              : const OfflineConnectivityBanner(),
        ),
        Expanded(child: child),
      ],
    );
  }
}
