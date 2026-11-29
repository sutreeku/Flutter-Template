import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';

class AppVersion extends ConsumerStatefulWidget {
  const AppVersion({super.key});

  @override
  ConsumerState<AppVersion> createState() => _AppVersionState();
}

class _AppVersionState extends ConsumerState<AppVersion> {
  late final Future<PackageInfo> _packageInfo;

  @override
  void initState() {
    super.initState();
    _packageInfo = PackageInfo.fromPlatform();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<PackageInfo>(
      future: _packageInfo,
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const SizedBox(height: 32);
        }

        final info = snapshot.data!;
        final version = '${info.version}+${info.buildNumber}';

        return SizedBox(
          width: double.infinity,
          child: Padding(
            padding: const EdgeInsets.only(bottom: 12, top: 8),
            child: Text(
              version,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 11, color: Color(0xFF8A9997)),
            ),
          ),
        );
      },
    );
  }
}
