import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_template/core/theme/app_colors.dart';
import 'package:flutter_template/core/ui/app_radius.dart';
import 'package:flutter_template/core/ui/app_spacing.dart';
import 'package:google_fonts/google_fonts.dart';

/// Material 3 theme configuration.
///
/// Brand = corporate blue, font = Roboto (via google_fonts). For true
/// production safety, bundle the Roboto `.ttf` files under `assets/fonts/` and
/// drop the google_fonts dependency to remove the runtime font fetch.
abstract final class AppTheme {
  const AppTheme._();

  static ThemeData get light => _build(Brightness.light);
  static ThemeData get dark => _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) {
    final flexTheme = brightness == Brightness.light
        ? FlexThemeData.light(scheme: FlexScheme.blue, useMaterial3: true)
        : FlexThemeData.dark(scheme: FlexScheme.blue, useMaterial3: true);

    final colors = brightness == Brightness.light
        ? AppColors.light
        : AppColors.dark;
    final colorScheme = flexTheme.colorScheme.copyWith(primary: colors.brand);

    return flexTheme.copyWith(
      colorScheme: colorScheme,
      extensions: [colors],
      textTheme: _robotoTextTheme(flexTheme.textTheme, brightness),
      scaffoldBackgroundColor: colorScheme.surface,
      appBarTheme: AppBarTheme(
        centerTitle: false,
        elevation: 0,
        scrolledUnderElevation: 0.5,
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        surfaceTintColor: Colors.transparent,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: colorScheme.surfaceContainerHighest,
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.lgAll),
        margin: EdgeInsets.zero,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size.fromHeight(52),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.md,
          ),
          shape: const RoundedRectangleBorder(borderRadius: AppRadius.mdAll),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size.fromHeight(52),
          shape: const RoundedRectangleBorder(borderRadius: AppRadius.mdAll),
        ),
      ),
      inputDecorationTheme: _inputDecorationTheme(colorScheme),
      dividerTheme: DividerThemeData(
        color: colorScheme.outlineVariant.withValues(alpha: 0.6),
        space: 1,
        thickness: 1,
      ),
    );
  }

  static TextTheme _robotoTextTheme(TextTheme base, Brightness brightness) {
    final themed = GoogleFonts.robotoTextTheme(base);
    // google_fonts returns a light TextTheme by default; rebuild body styles so
    // the correct on-surface contrast is used in dark mode.
    return brightness == Brightness.dark
        ? GoogleFonts.robotoTextTheme(
            themed.apply(displayColor: Colors.white, bodyColor: Colors.white),
          )
        : themed;
  }

  static InputDecorationTheme _inputDecorationTheme(ColorScheme colorScheme) {
    final outline = OutlineInputBorder(
      borderRadius: AppRadius.mdAll,
      borderSide: BorderSide(color: colorScheme.outline),
    );
    return InputDecorationTheme(
      filled: true,
      fillColor: colorScheme.surfaceContainerHighest,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.md,
      ),
      border: outline,
      enabledBorder: outline,
      focusedBorder: OutlineInputBorder(
        borderRadius: AppRadius.mdAll,
        borderSide: BorderSide(color: colorScheme.primary, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: AppRadius.mdAll,
        borderSide: BorderSide(color: colorScheme.error, width: 1.5),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: AppRadius.mdAll,
        borderSide: BorderSide(color: colorScheme.error, width: 2),
      ),
      labelStyle: TextStyle(color: colorScheme.onSurfaceVariant),
      hintStyle: TextStyle(
        color: colorScheme.onSurfaceVariant.withValues(alpha: 0.7),
      ),
    );
  }
}
