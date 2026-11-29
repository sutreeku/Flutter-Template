import 'package:komandor_start/shared/ui/app_text_styles.dart';
import 'package:komandor_start/shared/ui/custom_colors.dart';
import 'package:material_ui/material_ui.dart';

extension ThemeBuildContext on BuildContext {
  CustomColors get colorTheme => Theme.of(this).extension<CustomColors>()!;
  AppTextStyles get textTheme => Theme.of(this).extension<AppTextStyles>()!;
}
