import 'package:flutter/foundation.dart';

/// Minimal app logger. Debug builds print; release builds stay silent
/// (no personal data or locations are ever logged).
abstract final class Log {
  static void info(String message) {
    if (kDebugMode) debugPrint('[hr] $message');
  }

  static void error(Object error, [StackTrace? stack]) {
    if (kDebugMode) debugPrint('[hr] ERROR $error${stack == null ? '' : '\n$stack'}');
  }
}
