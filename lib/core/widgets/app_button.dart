import 'package:flutter/material.dart';

import 'package:flutter_template/core/ui/app_spacing.dart';

enum AppButtonVariant { filled, tonal, outlined, text }

/// Primary action button with built-in loading + disabled states.
///
/// While [isLoading] is true the button absorbs pointer events so an in-flight
/// action cannot be triggered twice.
class AppButton extends StatelessWidget {
  const AppButton({
    required this.label,
    this.onPressed,
    this.isLoading = false,
    this.variant = AppButtonVariant.filled,
    this.leading,
    this.trailing,
    this.isExpanded = true,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final AppButtonVariant variant;
  final Widget? leading;
  final Widget? trailing;
  final bool isExpanded;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final spinnerColor = _activeForeground(theme);

    final content = Row(
      mainAxisSize: isExpanded ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (isLoading)
          Padding(
            padding: const EdgeInsets.only(right: AppSpacing.sm),
            child: SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(
                strokeWidth: 2.5,
                valueColor: AlwaysStoppedAnimation(spinnerColor),
              ),
            ),
          )
        else if (leading != null)
          Padding(
            padding: const EdgeInsets.only(right: AppSpacing.sm),
            child: leading,
          ),
        Flexible(child: Text(label)),
        if (trailing != null)
          Padding(
            padding: const EdgeInsets.only(left: AppSpacing.sm),
            child: trailing!,
          ),
      ],
    );

    final style = _baseStyle(theme).copyWith(
      backgroundColor: WidgetStateProperty.resolveWith(
        (states) => _background(theme, states),
      ),
      foregroundColor: WidgetStateProperty.resolveWith(
        (states) => _foreground(theme, states),
      ),
    );

    final Widget button = switch (variant) {
      AppButtonVariant.filled => FilledButton(
        onPressed: isLoading ? null : onPressed,
        style: style,
        child: content,
      ),
      AppButtonVariant.tonal => FilledButton.tonal(
        onPressed: isLoading ? null : onPressed,
        style: style,
        child: content,
      ),
      AppButtonVariant.outlined => OutlinedButton(
        onPressed: isLoading ? null : onPressed,
        style: style,
        child: content,
      ),
      AppButtonVariant.text => TextButton(
        onPressed: isLoading ? null : onPressed,
        style: style,
        child: content,
      ),
    };

    final interactive = AbsorbPointer(absorbing: isLoading, child: button);
    return isExpanded
        ? SizedBox(width: double.infinity, child: interactive)
        : interactive;
  }

  ButtonStyle _baseStyle(ThemeData theme) {
    return switch (variant) {
      AppButtonVariant.filled =>
        theme.filledButtonTheme.style ?? const ButtonStyle(),
      AppButtonVariant.tonal =>
        theme.filledButtonTheme.style ?? const ButtonStyle(),
      AppButtonVariant.outlined =>
        theme.outlinedButtonTheme.style ?? const ButtonStyle(),
      AppButtonVariant.text =>
        theme.textButtonTheme.style ?? const ButtonStyle(),
    };
  }

  Color? _background(ThemeData theme, Set<WidgetState> states) {
    if (states.contains(WidgetState.disabled)) {
      return variant == AppButtonVariant.outlined ||
              variant == AppButtonVariant.text
          ? Colors.transparent
          : theme.colorScheme.onSurface.withValues(alpha: 0.12);
    }
    return switch (variant) {
      AppButtonVariant.filled => theme.colorScheme.primary,
      AppButtonVariant.tonal => theme.colorScheme.secondaryContainer,
      _ => Colors.transparent,
    };
  }

  Color _foreground(ThemeData theme, Set<WidgetState> states) {
    if (states.contains(WidgetState.disabled)) {
      return theme.colorScheme.onSurface.withValues(alpha: 0.38);
    }
    return _activeForeground(theme);
  }

  /// Foreground for an "active" (non-disabled) button.
  Color _activeForeground(ThemeData theme) => switch (variant) {
    AppButtonVariant.filled => theme.colorScheme.onPrimary,
    AppButtonVariant.tonal => theme.colorScheme.onSecondaryContainer,
    AppButtonVariant.outlined => theme.colorScheme.primary,
    AppButtonVariant.text => theme.colorScheme.primary,
  };
}
