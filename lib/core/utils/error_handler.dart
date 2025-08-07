import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'logger.dart';

/// Centralized error handling utility
class ErrorHandler {
  static final ErrorHandler _instance = ErrorHandler._internal();
  factory ErrorHandler() => _instance;
  ErrorHandler._internal();

  /// Handle and log errors with context
  static void handleError(
    dynamic error,
    StackTrace? stackTrace, {
    String? context,
    String? userId,
    Map<String, dynamic>? additionalData,
  }) {
    try {
      // Log the error
      Logger.error(
        'Error${context != null ? ' in $context' : ''}: $error',
        stackTrace: stackTrace,
      );

      // Add additional context if provided
      if (additionalData != null) {
        Logger.info('Additional error data: $additionalData');
      }

      // TODO: Send error to crash reporting service (e.g., Firebase Crashlytics)
      // _reportErrorToService(error, stackTrace, context, userId, additionalData);
    } catch (e) {
      // Fallback logging if error handling itself fails
      print('Error in error handler: $e');
    }
  }

  /// Get user-friendly error message
  static String getUserFriendlyMessage(dynamic error) {
    if (error is String) {
      return error;
    }

    if (error is Exception) {
      final errorString = error.toString().toLowerCase();
      
      // Network errors
      if (errorString.contains('network') || errorString.contains('connection')) {
        return 'Network error. Please check your internet connection and try again.';
      }
      
      // Timeout errors
      if (errorString.contains('timeout')) {
        return 'Request timed out. Please try again.';
      }
      
      // Authentication errors
      if (errorString.contains('unauthorized') || errorString.contains('auth')) {
        return 'Authentication failed. Please log in again.';
      }
      
      // Permission errors
      if (errorString.contains('permission') || errorString.contains('forbidden')) {
        return 'You don\'t have permission to perform this action.';
      }
      
      // Server errors
      if (errorString.contains('server') || errorString.contains('500')) {
        return 'Server error. Please try again later.';
      }
      
      // Validation errors
      if (errorString.contains('validation') || errorString.contains('invalid')) {
        return 'Invalid data provided. Please check your input.';
      }
      
      // Location errors
      if (errorString.contains('location') || errorString.contains('gps')) {
        return 'Location service error. Please enable location services.';
      }
      
      // Camera/Gallery errors
      if (errorString.contains('camera') || errorString.contains('gallery')) {
        return 'Camera or gallery access denied. Please check permissions.';
      }
    }

    // Default error message
    return 'An unexpected error occurred. Please try again.';
  }

  /// Show error snackbar
  static void showErrorSnackBar(
    BuildContext context,
    String message, {
    Duration duration = const Duration(seconds: 4),
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(
              Icons.error_outline,
              color: Colors.white,
              size: 20,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                message,
                style: const TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
        backgroundColor: Colors.red[600],
        duration: duration,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        action: SnackBarAction(
          label: 'Dismiss',
          textColor: Colors.white,
          onPressed: () {
            ScaffoldMessenger.of(context).hideCurrentSnackBar();
          },
        ),
      ),
    );
  }

  /// Show error dialog
  static Future<void> showErrorDialog(
    BuildContext context,
    String title,
    String message, {
    String? actionText,
    VoidCallback? onAction,
  }) async {
    return showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Row(
            children: [
              Icon(
                Icons.error_outline,
                color: Colors.red[600],
                size: 24,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            if (actionText != null && onAction != null)
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  onAction();
                },
                child: Text(actionText),
              ),
          ],
        );
      },
    );
  }

  /// Handle async operations with error handling
  static Future<T?> safeAsync<T>(
    Future<T> Function() operation, {
    String? context,
    WidgetRef? ref,
    BuildContext? buildContext,
    String? errorMessage,
    bool showSnackBar = true,
    bool showDialog = false,
  }) async {
    try {
      return await operation();
    } catch (error, stackTrace) {
      handleError(error, stackTrace, context: context);
      
      final userMessage = errorMessage ?? getUserFriendlyMessage(error);
      
      if (buildContext != null && showSnackBar) {
        showErrorSnackBar(buildContext, userMessage);
      }
      
      if (buildContext != null && showDialog) {
        await showErrorDialog(
          buildContext,
          'Error',
          userMessage,
        );
      }
      
      return null;
    }
  }

  /// Validate input with error handling
  static String? validateInput({
    String? value,
    String? fieldName,
    bool required = false,
    int? minLength,
    int? maxLength,
    String? pattern,
    String? customValidation,
  }) {
    // Required field validation
    if (required && (value == null || value.trim().isEmpty)) {
      return '$fieldName is required';
    }

    // Skip other validations if value is empty and not required
    if (value == null || value.trim().isEmpty) {
      return null;
    }

    // Length validation
    if (minLength != null && value.length < minLength) {
      return '$fieldName must be at least $minLength characters';
    }

    if (maxLength != null && value.length > maxLength) {
      return '$fieldName must be no more than $maxLength characters';
    }

    // Pattern validation
    if (pattern != null && !RegExp(pattern).hasMatch(value)) {
      return '$fieldName format is invalid';
    }

    // Custom validation
    if (customValidation != null) {
      return customValidation;
    }

    return null;
  }

  /// Validate email format
  static String? validateEmail(String? email) {
    return validateInput(
      value: email,
      fieldName: 'Email',
      required: true,
      pattern: r'^[^@]+@[^@]+\.[^@]+$',
    );
  }

  /// Validate password strength
  static String? validatePassword(String? password) {
    if (password == null || password.isEmpty) {
      return 'Password is required';
    }

    if (password.length < 6) {
      return 'Password must be at least 6 characters';
    }

    if (password.length < 8) {
      return 'Password should be at least 8 characters for better security';
    }

    // Check for at least one uppercase letter
    if (!RegExp(r'[A-Z]').hasMatch(password)) {
      return 'Password should contain at least one uppercase letter';
    }

    // Check for at least one lowercase letter
    if (!RegExp(r'[a-z]').hasMatch(password)) {
      return 'Password should contain at least one lowercase letter';
    }

    // Check for at least one number
    if (!RegExp(r'[0-9]').hasMatch(password)) {
      return 'Password should contain at least one number';
    }

    return null;
  }

  /// Validate phone number
  static String? validatePhone(String? phone) {
    return validateInput(
      value: phone,
      fieldName: 'Phone number',
      pattern: r'^\+?[\d\s\-\(\)]+$',
    );
  }

  /// Validate URL
  static String? validateUrl(String? url) {
    return validateInput(
      value: url,
      fieldName: 'URL',
      pattern: r'^https?:\/\/.+',
    );
  }

  /// Handle network errors specifically
  static bool isNetworkError(dynamic error) {
    final errorString = error.toString().toLowerCase();
    return errorString.contains('network') ||
           errorString.contains('connection') ||
           errorString.contains('timeout') ||
           errorString.contains('socket');
  }

  /// Handle authentication errors specifically
  static bool isAuthError(dynamic error) {
    final errorString = error.toString().toLowerCase();
    return errorString.contains('unauthorized') ||
           errorString.contains('auth') ||
           errorString.contains('token') ||
           errorString.contains('login');
  }

  /// Retry mechanism for failed operations
  static Future<T?> retryOperation<T>(
    Future<T> Function() operation, {
    int maxRetries = 3,
    Duration delay = const Duration(seconds: 1),
    String? context,
  }) async {
    int attempts = 0;
    
    while (attempts < maxRetries) {
      try {
        return await operation();
      } catch (error, stackTrace) {
        attempts++;
        
        if (attempts >= maxRetries) {
          handleError(error, stackTrace, context: context);
          return null;
        }
        
        Logger.info('Retry attempt $attempts for $context');
        await Future.delayed(delay * attempts); // Exponential backoff
      }
    }
    
    return null;
  }
}

/// Error state provider for global error handling
final errorStateProvider = StateNotifierProvider<ErrorStateNotifier, ErrorState>((ref) {
  return ErrorStateNotifier();
});

class ErrorState {
  final String? lastError;
  final DateTime? lastErrorTime;
  final int errorCount;
  final bool hasNetworkError;

  const ErrorState({
    this.lastError,
    this.lastErrorTime,
    this.errorCount = 0,
    this.hasNetworkError = false,
  });

  ErrorState copyWith({
    String? lastError,
    DateTime? lastErrorTime,
    int? errorCount,
    bool? hasNetworkError,
  }) {
    return ErrorState(
      lastError: lastError ?? this.lastError,
      lastErrorTime: lastErrorTime ?? this.lastErrorTime,
      errorCount: errorCount ?? this.errorCount,
      hasNetworkError: hasNetworkError ?? this.hasNetworkError,
    );
  }
}

class ErrorStateNotifier extends StateNotifier<ErrorState> {
  ErrorStateNotifier() : super(const ErrorState());

  void setError(String error) {
    state = state.copyWith(
      lastError: error,
      lastErrorTime: DateTime.now(),
      errorCount: state.errorCount + 1,
      hasNetworkError: ErrorHandler.isNetworkError(error),
    );
  }

  void clearError() {
    state = state.copyWith(
      lastError: null,
      lastErrorTime: null,
      hasNetworkError: false,
    );
  }

  void resetErrorCount() {
    state = state.copyWith(errorCount: 0);
  }
} 