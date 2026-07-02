/// Centralized animation durations. Always reference these instead of writing
/// inline `Duration(milliseconds: ...)` so motion stays consistent and tunable.
abstract final class AppDuration {
  const AppDuration._();

  static const Duration fast = Duration(milliseconds: 150);
  static const Duration normal = Duration(milliseconds: 250);
  static const Duration slow = Duration(milliseconds: 350);

  /// Route transitions.
  static const Duration pageTransition = normal;
  static const Duration pageTransitionReverse = fast;

  /// Staggered list item fade-in.
  static const Duration listItem = normal;
}
