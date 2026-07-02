import 'package:flutter/material.dart';

import 'package:flutter_template/core/animation/app_curve.dart';
import 'package:flutter_template/core/animation/app_duration.dart';
import 'package:flutter_template/core/widgets/app_empty_state.dart';
import 'package:flutter_template/core/widgets/app_error_state.dart';
import 'package:flutter_template/core/widgets/app_loading_indicator.dart';

/// Phase of an async surface rendered with [AppStateSwitcher].
enum LoadStatus { loading, content, empty, error }

/// Standardized animated transition between loading / content / empty / error.
/// Each child is keyed so [AnimatedSwitcher] cross-fades instead of popping.
///
/// Use this on any page that fetches data so every screen behaves the same way
/// during load and failure.
class AppStateSwitcher extends StatelessWidget {
  const AppStateSwitcher({
    required this.status,
    required this.content,
    this.emptyTitle = 'Nothing here yet',
    this.emptyMessage,
    this.emptyIcon = Icons.inbox_rounded,
    this.errorMessage = 'Could not load this content.',
    this.onRetry,
    super.key,
  });

  final LoadStatus status;
  final Widget content;
  final String emptyTitle;
  final String? emptyMessage;
  final IconData emptyIcon;
  final String errorMessage;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: AppDuration.normal,
      switchInCurve: AppCurve.easeOut,
      switchOutCurve: AppCurve.easeIn,
      child: _child(context),
    );
  }

  Widget _child(BuildContext context) {
    return switch (status) {
      LoadStatus.loading => const AppLoadingIndicator(key: ValueKey('loading')),
      LoadStatus.empty => AppEmptyState(
        key: const ValueKey('empty'),
        icon: emptyIcon,
        title: emptyTitle,
        message: emptyMessage,
      ),
      LoadStatus.error => AppErrorState(
        key: const ValueKey('error'),
        message: errorMessage,
        onRetry: onRetry,
      ),
      LoadStatus.content => KeyedSubtree(
        key: const ValueKey('content'),
        child: content,
      ),
    };
  }
}
