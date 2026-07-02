import 'package:flutter/material.dart';

import 'package:flutter_template/core/ui/app_spacing.dart';

/// Centered circular progress indicator. Use for page-level loading states.
class AppLoadingIndicator extends StatelessWidget {
  const AppLoadingIndicator({this.label, super.key});

  /// Optional message shown under the spinner.
  final String? label;

  @override
  Widget build(BuildContext context) {
    final indicator = CircularProgressIndicator(
      strokeWidth: 3,
      color: Theme.of(context).colorScheme.primary,
    );

    if (label == null) {
      return Center(child: indicator);
    }

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          indicator,
          const SizedBox(height: AppSpacing.md),
          Text(
            label!,
            style: Theme.of(context).textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
