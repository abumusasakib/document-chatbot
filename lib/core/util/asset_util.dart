import 'package:document_chatbot/core/util/safe_runner.dart';
import 'package:flutter/services.dart';

class AssetUtil {
  /// Loads bytes from the asset bundle safely. Returns null if the asset is
  /// missing or cannot be loaded, without throwing exceptions to the caller.
  static Future<ByteData?> loadSafe(String path, {AssetBundle? bundle}) async {
    final activeBundle = bundle ?? rootBundle;
    return SafeRunner.runSafe(() => activeBundle.load(path));
  }
}
