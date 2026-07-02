import 'package:flutter/material.dart';

/// Brand mark used on splash + login. Purely decorative placeholder — swap for
/// the real logo asset when available.
class LoginLogo extends StatelessWidget {
  const LoginLogo({this.size = 88, super.key});

  final double size;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [colors.primary, colors.primaryContainer],
        ),
        borderRadius: BorderRadius.circular(size * 0.3),
        boxShadow: [
          BoxShadow(
            color: colors.primary.withValues(alpha: 0.25),
            blurRadius: 24,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Icon(
        Icons.bolt_rounded,
        size: size * 0.5,
        color: colors.onPrimary,
      ),
    );
  }
}
