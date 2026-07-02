import 'package:flutter/material.dart';

/// Standard scaffold with SafeArea, keyboard-dismiss-on-tap-outside and an
/// optional loading overlay. Use [AppForm] for forms instead of [AppScaffold]
/// when an autofill scope is required.
class AppScaffold extends StatelessWidget {
  const AppScaffold({
    required this.body,
    super.key,
    this.appBar,
    this.backgroundColor,
    this.bottomNavigationBar,
    this.floatingActionButton,
    this.resizeToAvoidBottomInset = true,
    this.safeArea = true,
  });

  final Widget body;
  final PreferredSizeWidget? appBar;
  final Color? backgroundColor;
  final Widget? bottomNavigationBar;
  final Widget? floatingActionButton;
  final bool resizeToAvoidBottomInset;
  final bool safeArea;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      behavior: HitTestBehavior.translucent,
      child: Scaffold(
        backgroundColor:
            backgroundColor ?? Theme.of(context).colorScheme.surface,
        appBar: appBar,
        resizeToAvoidBottomInset: resizeToAvoidBottomInset,
        bottomNavigationBar: bottomNavigationBar,
        floatingActionButton: floatingActionButton,
        body: safeArea
            ? SafeArea(top: false, bottom: false, child: body)
            : body,
      ),
    );
  }
}

/// Wraps form fields in an [AutofillGroup] so credential autofill (e.g.
/// password managers) fills the whole scope at once.
class AppForm extends StatelessWidget {
  const AppForm({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AutofillGroup(child: child);
  }
}
