import 'dart:async';
import 'package:flutter/material.dart';

abstract class BottomSheetService {
  /// Show a modal bottom sheet and return result (if any).
  Future<T?> showBottomSheet<T>(
    BuildContext context, {
    required Widget content,
    Key? key,
    Color? backgroundColor,
    ShapeBorder? shape,
    double radius = 20,
    bool isScrollControlled = false,
    bool isDismissible = true,
    bool enableDrag = true,
    bool useRootNavigator = false,
  });
}

class DefaultBottomSheetService implements BottomSheetService {
  /// Test-only override for showBottomSheet
  static Future<T?> Function<T>({
    required BuildContext context,
    required Widget content,
    Key? key,
  })? testOverride;

  @override
  Future<T?> showBottomSheet<T>(
    BuildContext context, {
    required Widget content,
    Key? key,
    Color? backgroundColor,
    ShapeBorder? shape,
    double radius = 20,
    bool isScrollControlled = false,
    bool isDismissible = true,
    bool enableDrag = true,
    bool useRootNavigator = false,
  }) async {
    if (testOverride != null) {
      return testOverride!<T>(content: content, context: context, key: key);
    }
    return await showModalBottomSheet<T>(
      context: context,
      backgroundColor: backgroundColor ?? Colors.white,
      shape: shape ??
          RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(radius),
              topRight: Radius.circular(radius),
            ),
          ),
      clipBehavior: Clip.hardEdge,
      isScrollControlled: isScrollControlled,
      isDismissible: isDismissible,
      enableDrag: enableDrag,
      useRootNavigator: useRootNavigator,
      builder: (ctx) => SafeArea(
        child: Container(
          key: key,
          child: content,
        ),
      ),
    );
  }
}
