import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:document_chatbot/core/exception/exceptions.dart';

/// Checks connectivity before allowing network calls to proceed.
class NoInternetExceptionThrower {
  const NoInternetExceptionThrower();

  /// Throws a [NoInternetException] if device reports no connectivity.
  /// Uses `connectivity_plus` for a quick pre-flight check. Note this is a
  /// best-effort check and does not guarantee upstream reachability.
  Future<void> ensureConnected() async {
    final result = await Connectivity().checkConnectivity();
    if (result.isEmpty || result.contains(ConnectivityResult.none)) {
      throw NoInternetException();
    }
  }
}

