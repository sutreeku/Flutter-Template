import 'package:komandor_start/shared/i18n/translations.g.dart';
import 'package:komandor_start/shared/ui/custom_colors.dart';
import 'package:komandor_start/shared/ui/theme_build_context.dart';
import 'package:material_ui/material_ui.dart';

class LocaleSelector extends StatelessWidget {
  const LocaleSelector({super.key});

  @override
  Widget build(BuildContext context) {
    final current = LocaleSettings.currentLocale;

    return PopupMenuButton<AppLocale>(
      tooltip: t.common.language,
      offset: const Offset(0, 36),
      onSelected: LocaleSettings.setLocale,
      itemBuilder: (context) => [
        for (final locale in AppLocale.values)
          PopupMenuItem(
            value: locale,
            child: Text(locale.languageCode.toUpperCase()),
          ),
      ],
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppColors.gray2),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              current.languageCode.toUpperCase(),
              style: context.textTheme.labelMedium.copyWith(
                color: context.colorTheme.baseBlack,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(width: 4),
            Icon(
              Icons.keyboard_arrow_down_rounded,
              size: 18,
              color: context.colorTheme.baseBlack,
            ),
          ],
        ),
      ),
    );
  }
}
