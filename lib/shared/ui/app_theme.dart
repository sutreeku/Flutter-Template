import 'package:komandor_start/shared/ui/app_text_styles.dart';
import 'package:komandor_start/shared/ui/custom_colors.dart';
import 'package:material_ui/material_ui.dart';

ThemeData buildAppTheme() {
  final colors = CustomColors.tomcell();
  final textStyles = AppTextStyles.from(colors);
  final scheme = ColorScheme.fromSeed(
    seedColor: AppColors.brand,
    primary: AppColors.brand,
    onPrimary: AppColors.white,
    surface: AppColors.white,
    onSurface: AppColors.baseBlack,
    error: AppColors.error,
  );

  final inputBorder = OutlineInputBorder(
    borderRadius: BorderRadius.circular(12),
    borderSide: const BorderSide(color: AppColors.gray2),
  );

  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: AppColors.white,
    fontFamily: AppFonts.segoeUi,
    textTheme: TextTheme(
      bodyMedium: textStyles.bodyMedium,
      bodyLarge: textStyles.bodyMedium,
      titleLarge: textStyles.titleLarge,
      headlineSmall: textStyles.headlineSmall,
      labelMedium: textStyles.labelMedium,
    ),
    extensions: [colors, textStyles],
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      foregroundColor: AppColors.baseBlack,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      hintStyle: textStyles.bodyMuted,
      labelStyle: textStyles.bodyMuted,
      border: inputBorder,
      enabledBorder: inputBorder,
      focusedBorder: inputBorder.copyWith(
        borderSide: const BorderSide(color: AppColors.brand, width: 1.5),
      ),
      errorBorder: inputBorder.copyWith(
        borderSide: const BorderSide(color: AppColors.error),
      ),
      focusedErrorBorder: inputBorder.copyWith(
        borderSide: const BorderSide(color: AppColors.error, width: 1.5),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.brand,
        foregroundColor: AppColors.white,
        disabledBackgroundColor: AppColors.brand.withValues(alpha: 0.4),
        minimumSize: const Size.fromHeight(52),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        textStyle: textStyles.buttonLabel,
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppColors.brand,
        padding: EdgeInsets.zero,
        minimumSize: Size.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        textStyle: textStyles.textButton,
      ),
    ),
    snackBarTheme: const SnackBarThemeData(behavior: SnackBarBehavior.floating),
  );
}
