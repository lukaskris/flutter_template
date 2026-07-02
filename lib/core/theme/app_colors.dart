import 'package:flutter/material.dart';

/// Semantic brand colors exposed to widgets via `Theme.of(context).extension<AppColors>()`.
///
/// Keeps status colors out of inline hex literals and lets light/dark differ.
@immutable
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.success,
    required this.warning,
    required this.info,
    required this.danger,
    required this.brand,
  });

  final Color success;
  final Color warning;
  final Color info;
  final Color danger;
  final Color brand;

  static const AppColors light = AppColors(
    success: Color(0xFF1F8A4C),
    warning: Color(0xFFB26A00),
    info: Color(0xFF1A6BCC),
    danger: Color(0xFFC32F27),
    brand: Color(0xFF1B5BFF),
  );

  static const AppColors dark = AppColors(
    success: Color(0xFF62C68A),
    warning: Color(0xFFE0A33E),
    info: Color(0xFF7FB0F0),
    danger: Color(0xFFFF8A80),
    brand: Color(0xFF6E94FF),
  );

  static AppColors of(BuildContext context) {
    return Theme.of(context).extension<AppColors>() ?? light;
  }

  @override
  AppColors copyWith({
    Color? success,
    Color? warning,
    Color? info,
    Color? danger,
    Color? brand,
  }) {
    return AppColors(
      success: success ?? this.success,
      warning: warning ?? this.warning,
      info: info ?? this.info,
      danger: danger ?? this.danger,
      brand: brand ?? this.brand,
    );
  }

  @override
  AppColors lerp(ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) return this;
    return AppColors(
      success: Color.lerp(success, other.success, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      info: Color.lerp(info, other.info, t)!,
      danger: Color.lerp(danger, other.danger, t)!,
      brand: Color.lerp(brand, other.brand, t)!,
    );
  }
}
