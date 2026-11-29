import 'package:komandor_start/shared/ui/custom_colors.dart';
import 'package:material_ui/material_ui.dart';

abstract final class AppFonts {
  static const String segoeUi = 'Segoe UI';
}

@immutable
class AppTextStyles extends ThemeExtension<AppTextStyles> {
  const AppTextStyles({
    required this.bodyMedium,
    required this.bodyMuted,
    required this.headlineSmall,
    required this.titleLarge,
    required this.labelMedium,
    required this.authTitle,
    required this.authSubtitle,
    required this.buttonLabel,
    required this.textButton,
  });

  factory AppTextStyles.from(CustomColors colors) {
    TextStyle base({
      required double size,
      FontWeight weight = FontWeight.w400,
      Color? color,
      double? height,
    }) {
      return TextStyle(
        fontFamily: AppFonts.segoeUi,
        fontFamilyFallback: const ['SF Pro Text', 'Roboto', 'Arial', 'sans-serif'],
        fontSize: size,
        fontWeight: weight,
        color: color ?? colors.onSurface,
        height: height,
      );
    }

    return AppTextStyles(
      bodyMedium: base(size: 16),
      bodyMuted: base(size: 16, color: colors.onSurfaceMuted),
      headlineSmall: base(size: 24, weight: FontWeight.w600),
      titleLarge: base(size: 20, weight: FontWeight.w600),
      labelMedium: base(size: 14, color: colors.onSurfaceMuted),
      authTitle: base(
        size: 24,
        weight: FontWeight.w600,
        color: colors.baseBlack,
        height: 1.25,
      ),
      authSubtitle: base(
        size: 16,
        color: colors.gray4,
        height: 1.4,
      ),
      buttonLabel: base(
        size: 16,
        weight: FontWeight.w600,
        color: AppColors.white,
      ),
      textButton: base(
        size: 14,
        weight: FontWeight.w500,
        color: colors.primary,
      ),
    );
  }

  final TextStyle bodyMedium;
  final TextStyle bodyMuted;
  final TextStyle headlineSmall;
  final TextStyle titleLarge;
  final TextStyle labelMedium;
  final TextStyle authTitle;
  final TextStyle authSubtitle;
  final TextStyle buttonLabel;
  final TextStyle textButton;

  @override
  AppTextStyles copyWith({
    TextStyle? bodyMedium,
    TextStyle? bodyMuted,
    TextStyle? headlineSmall,
    TextStyle? titleLarge,
    TextStyle? labelMedium,
    TextStyle? authTitle,
    TextStyle? authSubtitle,
    TextStyle? buttonLabel,
    TextStyle? textButton,
  }) {
    return AppTextStyles(
      bodyMedium: bodyMedium ?? this.bodyMedium,
      bodyMuted: bodyMuted ?? this.bodyMuted,
      headlineSmall: headlineSmall ?? this.headlineSmall,
      titleLarge: titleLarge ?? this.titleLarge,
      labelMedium: labelMedium ?? this.labelMedium,
      authTitle: authTitle ?? this.authTitle,
      authSubtitle: authSubtitle ?? this.authSubtitle,
      buttonLabel: buttonLabel ?? this.buttonLabel,
      textButton: textButton ?? this.textButton,
    );
  }

  @override
  AppTextStyles lerp(ThemeExtension<AppTextStyles>? other, double t) {
    if (other is! AppTextStyles) {
      return this;
    }

    return AppTextStyles(
      bodyMedium: TextStyle.lerp(bodyMedium, other.bodyMedium, t)!,
      bodyMuted: TextStyle.lerp(bodyMuted, other.bodyMuted, t)!,
      headlineSmall: TextStyle.lerp(headlineSmall, other.headlineSmall, t)!,
      titleLarge: TextStyle.lerp(titleLarge, other.titleLarge, t)!,
      labelMedium: TextStyle.lerp(labelMedium, other.labelMedium, t)!,
      authTitle: TextStyle.lerp(authTitle, other.authTitle, t)!,
      authSubtitle: TextStyle.lerp(authSubtitle, other.authSubtitle, t)!,
      buttonLabel: TextStyle.lerp(buttonLabel, other.buttonLabel, t)!,
      textButton: TextStyle.lerp(textButton, other.textButton, t)!,
    );
  }
}
