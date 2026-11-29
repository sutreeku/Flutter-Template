import 'package:material_ui/material_ui.dart';

abstract final class AppColors {
  static const Color brand = Color(0xFFFF5C39);
  static const Color brandSoft = Color(0x80FF5C39);
  static const Color baseBlack = Color(0xFF323544);
  static const Color gray4 = Color(0xFFA9A9A9);
  static const Color gray2 = Color(0xFFE8E8E8);
  static const Color white = Color(0xFFFFFFFF);
  static const Color error = Color(0xFFE53935);
}

@immutable
class CustomColors extends ThemeExtension<CustomColors> {
  const CustomColors({
    required this.primary,
    required this.onSurface,
    required this.onSurfaceMuted,
    required this.surfaceMuted,
    required this.error,
    required this.baseBlack,
    required this.gray4,
    required this.brandSoft,
  });

  factory CustomColors.tomcell() {
    return const CustomColors(
      primary: AppColors.brand,
      onSurface: AppColors.baseBlack,
      onSurfaceMuted: AppColors.gray4,
      surfaceMuted: AppColors.gray2,
      error: AppColors.error,
      baseBlack: AppColors.baseBlack,
      gray4: AppColors.gray4,
      brandSoft: AppColors.brandSoft,
    );
  }

  final Color primary;
  final Color onSurface;
  final Color onSurfaceMuted;
  final Color surfaceMuted;
  final Color error;
  final Color baseBlack;
  final Color gray4;
  final Color brandSoft;

  @override
  CustomColors copyWith({
    Color? primary,
    Color? onSurface,
    Color? onSurfaceMuted,
    Color? surfaceMuted,
    Color? error,
    Color? baseBlack,
    Color? gray4,
    Color? brandSoft,
  }) {
    return CustomColors(
      primary: primary ?? this.primary,
      onSurface: onSurface ?? this.onSurface,
      onSurfaceMuted: onSurfaceMuted ?? this.onSurfaceMuted,
      surfaceMuted: surfaceMuted ?? this.surfaceMuted,
      error: error ?? this.error,
      baseBlack: baseBlack ?? this.baseBlack,
      gray4: gray4 ?? this.gray4,
      brandSoft: brandSoft ?? this.brandSoft,
    );
  }

  @override
  CustomColors lerp(ThemeExtension<CustomColors>? other, double t) {
    if (other is! CustomColors) {
      return this;
    }

    return CustomColors(
      primary: Color.lerp(primary, other.primary, t)!,
      onSurface: Color.lerp(onSurface, other.onSurface, t)!,
      onSurfaceMuted: Color.lerp(onSurfaceMuted, other.onSurfaceMuted, t)!,
      surfaceMuted: Color.lerp(surfaceMuted, other.surfaceMuted, t)!,
      error: Color.lerp(error, other.error, t)!,
      baseBlack: Color.lerp(baseBlack, other.baseBlack, t)!,
      gray4: Color.lerp(gray4, other.gray4, t)!,
      brandSoft: Color.lerp(brandSoft, other.brandSoft, t)!,
    );
  }
}
