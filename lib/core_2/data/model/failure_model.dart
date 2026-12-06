import 'dart:convert';

class FailureModel {
  final String? message;
  const FailureModel({this.message});

  /// Build a FailureModel from a variety of server error payload shapes.
  ///
  /// The server may return a map, a list, a plain string, or numeric values.
  /// This helper attempts to extract a readable message in a best-effort way.
  static FailureModel fromMap(dynamic src) {
    if (src == null) return const FailureModel(message: null);

    // If it's already a string or number, convert to string directly.
    if (src is String) {
      // Strings may themselves be JSON-encoded payloads (e.g. '{"message":"unauth"}').
      // Try to decode and recurse so we extract nested primitive messages instead
      // of returning the whole JSON string.
      try {
        final decoded = jsonDecode(src);
        return fromMap(decoded);
      } catch (_) {
        return FailureModel(message: src);
      }
    }
    if (src is num) return FailureModel(message: src.toString());

    // If it's a List, join elements into a readable string.
    if (src is List) {
      try {
        final parts = src
            .map((e) => e?.toString() ?? '')
            .where((s) => s.isNotEmpty)
            .toList();
        if (parts.isNotEmpty) return FailureModel(message: parts.join(', '));
      } catch (_) {
        return FailureModel(message: src.toString());
      }
    }

    // If it's a Map, look for common keys or nested messages.
    if (src is Map) {
      // Common keys to check in order of preference.
      const keys = [
        'message',
        'userMessage',
        'error',
        'error_description',
        'user_message',
      ];
      for (final k in keys) {
        if (src.containsKey(k) && src[k] != null) {
          final v = src[k];
          // Recurse to handle nested shapes (e.g., arrays or numbers)
          final nested = fromMap(v);
          if (nested.message != null && nested.message!.isNotEmpty) {
            return nested;
          }
        }
      }

      // If no common keys, search for the first string-valued entry.
      try {
        for (final entry in src.entries) {
          final v = entry.value;
          if (v is String && v.isNotEmpty) return FailureModel(message: v);
          if (v is num) return FailureModel(message: v.toString());
          if (v is List) {
            final nested = fromMap(v);
            if (nested.message != null && nested.message!.isNotEmpty) {
              return nested;
            }
          }
        }
      } catch (_) {
        // ignore and fall through
      }

      // Fallback: serialize the map to JSON so callers can at least display
      // something human-readable instead of an empty string.
      try {
        return FailureModel(message: jsonEncode(src));
      } catch (_) {
        return FailureModel(message: src.toString());
      }
    }

    // Unknown types: stringify as last resort.
    return FailureModel(message: src.toString());
  }
}
