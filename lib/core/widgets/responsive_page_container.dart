import 'package:flutter/widgets.dart';

import 'package:flutter_template/core/ui/app_layout.dart';
import 'package:flutter_template/core/ui/context_extensions.dart';

/// Centers its child within a capped max width and applies width-aware
/// horizontal padding. Use this on every scrollable page so phones use the full
/// width while tablets/desktop stay readable.
class ResponsivePageContainer extends StatelessWidget {
  const ResponsivePageContainer({
    required this.child,
    super.key,
    this.maxWidth = AppLayout.maxContentWidth,
    this.verticalPadding = 0,
  });

  final Widget child;
  final double maxWidth;
  final double verticalPadding;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: context.pagePadding,
            vertical: verticalPadding,
          ),
          child: child,
        ),
      ),
    );
  }
}

/// Centers and caps a form (e.g. login) at [AppLayout.maxFormWidth].
class CenteredFormContainer extends StatelessWidget {
  const CenteredFormContainer({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppLayout.maxFormWidth),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: context.pagePadding,
              vertical: AppLayout.compactPadding,
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}
