import 'package:komandor_start/shared/i18n/translations.g.dart';
import 'package:komandor_start/shared/ui/theme_build_context.dart';
import 'package:material_ui/material_ui.dart';

class OfflineConnectivityBanner extends StatelessWidget {
  const OfflineConnectivityBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colorTheme;
    final text = context.textTheme;

    return Material(
      color: colors.surfaceMuted,
      elevation: 1,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Row(
            children: [
              SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: colors.onSurfaceMuted,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(t.common.noConnection, style: text.bodyMuted),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
