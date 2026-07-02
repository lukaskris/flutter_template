import 'package:flutter/widgets.dart';

import 'package:flutter_template/core/animation/app_curve.dart';
import 'package:flutter_template/core/animation/app_duration.dart';

/// Implicit fade-in + small upward slide for list/grid items.
///
/// The staggered delay is capped (`index` vs `_maxStaggeredIndex`) so long
/// lists only animate the first few rows — keeping scroll jank-free. Uses
/// implicit animation, so no [AnimationController] lifecycle to manage.
class AppAnimatedListItem extends StatefulWidget {
  const AppAnimatedListItem({
    required this.child,
    this.index = 0,
    this.enabled = true,
    super.key,
  });

  final Widget child;
  final int index;

  /// Set false to skip the entrance animation (e.g. paginated inserts).
  final bool enabled;

  /// Maximum number of items that receive a staggered delay.
  static const int _maxStaggeredIndex = 8;
  static const Duration _staggerStep = Duration(milliseconds: 35);

  @override
  State<AppAnimatedListItem> createState() => _AppAnimatedListItemState();
}

class _AppAnimatedListItemState extends State<AppAnimatedListItem>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fade;
  late final Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: AppDuration.listItem,
      vsync: this,
    );
    final curved = CurvedAnimation(
      parent: _controller,
      curve: AppCurve.easeOut,
    );
    _fade = Tween<double>(begin: 0, end: 1).animate(curved);
    _slide = Tween<Offset>(
      begin: const Offset(0, 0.08),
      end: Offset.zero,
    ).animate(curved);

    if (widget.enabled) {
      final clampedIndex = widget.index.clamp(
        0,
        AppAnimatedListItem._maxStaggeredIndex,
      );
      Future<void>.delayed(AppAnimatedListItem._staggerStep * clampedIndex, () {
        if (mounted) _controller.forward();
      });
    } else {
      _controller.value = 1;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fade,
      child: SlideTransition(position: _slide, child: widget.child),
    );
  }
}
