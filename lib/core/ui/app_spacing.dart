import 'package:flutter/widgets.dart';

/// Spacing design token. Never hardcode padding/gap numbers in widgets.
abstract final class AppSpacing {
  const AppSpacing._();

  static const double xs = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
  static const double xxl = 48;
}

/// Common [SizedBox] gaps so callers don't allocate ad-hoc widgets everywhere.
class Gaps {
  const Gaps._();

  static const SizedBox xs = SizedBox(
    width: AppSpacing.xs,
    height: AppSpacing.xs,
  );
  static const SizedBox sm = SizedBox(
    width: AppSpacing.sm,
    height: AppSpacing.sm,
  );
  static const SizedBox md = SizedBox(
    width: AppSpacing.md,
    height: AppSpacing.md,
  );
  static const SizedBox lg = SizedBox(
    width: AppSpacing.lg,
    height: AppSpacing.lg,
  );
  static const SizedBox xl = SizedBox(
    width: AppSpacing.xl,
    height: AppSpacing.xl,
  );
  static const SizedBox xxl = SizedBox(
    width: AppSpacing.xxl,
    height: AppSpacing.xxl,
  );
}
