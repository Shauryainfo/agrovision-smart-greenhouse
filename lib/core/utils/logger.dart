import 'dart:developer' as developer;
import 'package:flutter/foundation.dart';

class Logger {
  static bool _initialized = false;
  static String _tag = 'GreenhouseApp';

  static void init({String? tag}) {
    if (tag != null) {
      _tag = tag;
    }
    _initialized = true;
    info('Logger initialized');
  }

  static void debug(
      String message, {
        Object? error,
        StackTrace? stackTrace,
        Map<String, dynamic>? context,
      }) {
    if (!_initialized || !kDebugMode) return;

    _log(
      message: message,
      level: 500, // Debug level
      error: error,
      stackTrace: stackTrace,
      context: context,
    );
  }

  static void info(
      String message, {
        Object? error,
        StackTrace? stackTrace,
        Map<String, dynamic>? context,
      }) {
    if (!_initialized) return;

    _log(
      message: message,
      level: 800, // Info level
      error: error,
      stackTrace: stackTrace,
      context: context,
    );
  }

  static void warning(
      String message, {
        Object? error,
        StackTrace? stackTrace,
        Map<String, dynamic>? context,
      }) {
    if (!_initialized) return;

    _log(
      message: message,
      level: 900, // Warning level
      error: error,
      stackTrace: stackTrace,
      context: context,
    );
  }

  static void error(
      String message, {
        Object? error,
        StackTrace? stackTrace,
        Map<String, dynamic>? context,
      }) {
    if (!_initialized) return;

    _log(
      message: message,
      level: 1000, // Error level
      error: error,
      stackTrace: stackTrace,
      context: context,
    );
  }

  static void wtf(
      String message, {
        Object? error,
        StackTrace? stackTrace,
        Map<String, dynamic>? context,
      }) {
    if (!_initialized) return;

    _log(
      message: message,
      level: 1200, // WTF level
      error: error,
      stackTrace: stackTrace,
      context: context,
    );
  }

  // Private unified logging method
  static void _log({
    required String message,
    required int level,
    Object? error,
    StackTrace? stackTrace,
    Map<String, dynamic>? context,
  }) {
    String fullMessage = message;

    if (context != null && context.isNotEmpty) {
      fullMessage += '\nContext: ${_formatContext(context)}';
    }

    developer.log(
      fullMessage,
      name: _tag,
      level: level,
      error: error,
      stackTrace: stackTrace,
      time: DateTime.now(),
    );
  }

  // Format context map for logging
  static String _formatContext(Map<String, dynamic> context) {
    return context.entries
        .map((e) => '${e.key}: ${e.value}')
        .join(', ');
  }
}