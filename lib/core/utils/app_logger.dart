import 'package:flutter/foundation.dart';

/// Lightweight structured logger for Nova Store diagnostics.
class AppLogger {
  AppLogger._();

  static void info(String tag, String message) {
    if (kDebugMode) {
      debugPrint('[Nova:$tag] $message');
    }
  }

  static void warn(String tag, String message, [Object? error]) {
    if (kDebugMode) {
      debugPrint('[Nova:$tag][WARN] $message${error != null ? ' ($error)' : ''}');
    }
  }

  static void error(
    String tag,
    String message, [
    Object? error,
    StackTrace? stackTrace,
  ]) {
    if (kDebugMode) {
      debugPrint('[Nova:$tag][ERR] $message${error != null ? ': $error' : ''}');
      if (stackTrace != null) {
        debugPrint(stackTrace.toString());
      }
    }
  }
}
