import 'package:flutter/material.dart';

class RootStack extends StatelessWidget {
  final Widget? snackbar;
  final Widget? progressIndicator;
  final bool enableDrawer;
  final Widget? drawer;
  final Widget? appBar;
  final Widget? firstChild;
  final Widget? child;

  const RootStack({
    super.key,
    this.snackbar,
    this.progressIndicator,
    this.enableDrawer = false,
    this.drawer,
    this.appBar,
    this.firstChild,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: enableDrawer ? drawer : null,
      body: Stack(
        children: [
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (appBar != null) appBar!,
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Material(
                      elevation: 0,
                      color: Theme.of(context).colorScheme.surface,
                      child: firstChild ?? child ?? const SizedBox.shrink(),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Positioned.fill(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 220),
              switchInCurve: Curves.easeOut,
              switchOutCurve: Curves.easeIn,
              transitionBuilder: (child, animation) =>
                  FadeTransition(opacity: animation, child: child),
              child: progressIndicator ?? const SizedBox.shrink(),
            ),
          ),
        ],
      ),
    );
  }
}
