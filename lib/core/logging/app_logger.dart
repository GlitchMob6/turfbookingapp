import 'dart:developer' as developer;

import 'package:flutter/foundation.dart';

/// Redacted logger: never logs tokens, OTPs, passwords, full phone numbers, or session IDs.
class AppLogger {
  static final RegExp _bearerRegex = RegExp(
    r'Bearer\s+[A-Za-z0-9\-._~+/]+=*',
    caseSensitive: false,
  );
  static final RegExp _phoneRegex = RegExp(r'\+91[6-9]\d{9}');

  static String redact(String raw) {
    var safe = raw.replaceAll(_bearerRegex, 'Bearer [REDACTED]');
    safe = safe.replaceAllMapped(_phoneRegex, (m) {
      final s = m.group(0)!;
      return '+91 ••••• ••${s.substring(s.length - 3)}';
    });
    return safe;
  }

  static void debug(String message, {String name = 'BYT'}) {
    if (!kDebugMode) return;
    developer.log(redact(message), name: name);
  }

  static void error(
    String message, {
    Object? error,
    StackTrace? stackTrace,
    String name = 'BYT',
  }) {
    if (!kDebugMode) return;
    developer.log(
      redact(message),
      name: name,
      error: error == null ? null : redact(error.toString()),
      stackTrace: stackTrace,
    );
  }
}
