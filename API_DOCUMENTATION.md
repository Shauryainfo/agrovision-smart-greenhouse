# Greenhouse Smartech Enterprise - API Documentation

## Overview

This document provides comprehensive documentation for the Greenhouse Smartech Enterprise mobile application APIs, services, and data models.

## Table of Contents

1. [Authentication Service](#authentication-service)
2. [Greenhouse Service](#greenhouse-service)
3. [Weather Service](#weather-service)
4. [Location Service](#location-service)
5. [Notification Service](#notification-service)
6. [Storage Service](#storage-service)
7. [Cache Service](#cache-service)
8. [Error Handling](#error-handling)
9. [Data Models](#data-models)
10. [Configuration](#configuration)

## Authentication Service

### Overview
The `AuthService` handles user authentication, registration, and session management using Firebase Authentication.

### Methods

#### `login(String email, String password)`
Authenticates a user with email and password.

**Parameters:**
- `email` (String): User's email address
- `password` (String): User's password

**Returns:** `Future<AuthResult>`

**Example:**
```dart
final authService = AuthService();
final result = await authService.login('user@example.com', 'password123');

if (result.success) {
  print('Login successful: ${result.user?.email}');
} else {
  print('Login failed: ${result.error}');
}
```

#### `register(String email, String password, String name)`
Registers a new user account.

**Parameters:**
- `email` (String): User's email address
- `password` (String): User's password (minimum 6 characters)
- `name` (String): User's display name

**Returns:** `Future<AuthResult>`

#### `logout()`
Signs out the current user and clears local data.

**Returns:** `Future<void>`

#### `resetPassword(String email)`
Sends a password reset email to the specified address.

**Parameters:**
- `email` (String): User's email address

**Returns:** `Future<AuthResult>`

#### `updateProfile({String? displayName, String? photoURL})`
Updates the current user's profile information.

**Parameters:**
- `displayName` (String?, optional): New display name
- `photoURL` (String?, optional): New profile photo URL

**Returns:** `Future<AuthResult>`

### Error Codes
- `user-not-found`: No user found with this email address
- `wrong-password`: Incorrect password
- `email-already-in-use`: An account with this email already exists
- `weak-password`: Password is too weak
- `invalid-email`: Invalid email address
- `user-disabled`: This account has been disabled
- `too-many-requests`: Too many failed attempts
- `operation-not-allowed`: This operation is not allowed
- `network-request-failed`: Network error

## Greenhouse Service

### Overview
The `GreenhouseService` manages greenhouse data, monitoring, and control operations.

### Methods

#### `getGreenhouses()`
Retrieves all greenhouses for the current user.

**Returns:** `Future<List<Greenhouse>>`

#### `getGreenhouse(String id)`
Retrieves a specific greenhouse by ID.

**Parameters:**
- `id` (String): Greenhouse ID

**Returns:** `Future<Greenhouse?>`

#### `createGreenhouse(Greenhouse greenhouse)`
Creates a new greenhouse.

**Parameters:**
- `greenhouse` (Greenhouse): Greenhouse data

**Returns:** `Future<Greenhouse>`

#### `updateGreenhouse(String id, Map<String, dynamic> data)`
Updates an existing greenhouse.

**Parameters:**
- `id` (String): Greenhouse ID
- `data` (Map<String, dynamic>): Updated data

**Returns:** `Future<void>`

#### `deleteGreenhouse(String id)`
Deletes a greenhouse.

**Parameters:**
- `id` (String): Greenhouse ID

**Returns:** `Future<void>`

#### `getGreenhouseMetrics(String id, {DateTime? startDate, DateTime? endDate})`
Retrieves greenhouse metrics for a specific time period.

**Parameters:**
- `id` (String): Greenhouse ID
- `startDate` (DateTime?, optional): Start date for metrics
- `endDate` (DateTime?, optional): End date for metrics

**Returns:** `Future<List<GreenhouseMetric>>`

## Weather Service

### Overview
The `WeatherService` provides weather data and forecasts for greenhouse locations.

### Methods

#### `getCurrentWeather({double? lat, double? lng})`
Retrieves current weather data for a location.

**Parameters:**
- `lat` (double?, optional): Latitude
- `lng` (double?, optional): Longitude

**Returns:** `Future<WeatherData?>`

#### `getWeatherForecast({double? lat, double? lng, int days = 7})`
Retrieves weather forecast for a location.

**Parameters:**
- `lat` (double?, optional): Latitude
- `lng` (double?, optional): Longitude
- `days` (int): Number of days for forecast (default: 7)

**Returns:** `Future<List<WeatherData>>`

#### `startRealTimeUpdates()`
Starts real-time weather updates.

**Returns:** `void`

#### `stopRealTimeUpdates()`
Stops real-time weather updates.

**Returns:** `void`

## Location Service

### Overview
The `LocationService` handles device location services and permissions.

### Methods

#### `getCurrentLocation()`
Retrieves the current device location.

**Returns:** `Future<Position?>`

#### `requestLocationPermission()`
Requests location permission from the user.

**Returns:** `Future<bool>`

#### `isLocationEnabled()`
Checks if location services are enabled.

**Returns:** `Future<bool>`

#### `getLocationStatus()`
Gets the current location service status.

**Returns:** `Future<Map<String, dynamic>>`

## Notification Service

### Overview
The `NotificationService` manages push notifications and local notifications.

### Methods

#### `initialize()`
Initializes the notification service.

**Returns:** `Future<void>`

#### `requestPermission()`
Requests notification permission from the user.

**Returns:** `Future<bool>`

#### `showLocalNotification({
  required String title,
  required String body,
  String? payload,
})`
Shows a local notification.

**Parameters:**
- `title` (String): Notification title
- `body` (String): Notification body
- `payload` (String?, optional): Additional data

**Returns:** `Future<void>`

#### `scheduleNotification({
  required String title,
  required String body,
  required DateTime scheduledDate,
  String? payload,
})`
Schedules a notification for a specific time.

**Parameters:**
- `title` (String): Notification title
- `body` (String): Notification body
- `scheduledDate` (DateTime): When to show the notification
- `payload` (String?, optional): Additional data

**Returns:** `Future<void>`

## Storage Service

### Overview
The `StorageService` handles file uploads and downloads using Firebase Storage.

### Methods

#### `uploadFile(String path, File file)`
Uploads a file to Firebase Storage.

**Parameters:**
- `path` (String): Storage path
- `file` (File): File to upload

**Returns:** `Future<String>` (download URL)

#### `downloadFile(String url, String localPath)`
Downloads a file from a URL.

**Parameters:**
- `url` (String): File URL
- `localPath` (String): Local path to save the file

**Returns:** `Future<File>`

#### `deleteFile(String path)`
Deletes a file from Firebase Storage.

**Parameters:**
- `path` (String): Storage path

**Returns:** `Future<void>`

## Cache Service

### Overview
The `CacheService` provides offline data persistence and caching capabilities.

### Methods

#### `setData(String key, dynamic data, {Duration? expiration, String? category})`
Stores data in cache with optional expiration.

**Parameters:**
- `key` (String): Cache key
- `data` (dynamic): Data to cache
- `expiration` (Duration?, optional): Cache expiration time
- `category` (String?, optional): Data category

**Returns:** `Future<void>`

#### `getData<T>(String key)`
Retrieves data from cache.

**Parameters:**
- `key` (String): Cache key

**Returns:** `Future<T?>`

#### `hasData(String key)`
Checks if data exists in cache and is not expired.

**Parameters:**
- `key` (String): Cache key

**Returns:** `Future<bool>`

#### `removeData(String key)`
Removes data from cache.

**Parameters:**
- `key` (String): Cache key

**Returns:** `Future<void>`

#### `clearCache()`
Clears all cached data.

**Returns:** `Future<void>`

#### `getCacheStats()`
Gets cache statistics.

**Returns:** `Future<CacheStats>`

#### `cleanupExpiredEntries()`
Removes expired cache entries.

**Returns:** `Future<void>`

## Error Handling

### Overview
The `ErrorHandler` provides centralized error handling and user-friendly error messages.

### Methods

#### `handleError(dynamic error, StackTrace? stackTrace, {String? context, String? userId, Map<String, dynamic>? additionalData})`
Handles and logs errors with context.

**Parameters:**
- `error` (dynamic): The error object
- `stackTrace` (StackTrace?, optional): Error stack trace
- `context` (String?, optional): Error context
- `userId` (String?, optional): User ID for error reporting
- `additionalData` (Map<String, dynamic>?, optional): Additional error data

**Returns:** `void`

#### `getUserFriendlyMessage(dynamic error)`
Converts technical errors to user-friendly messages.

**Parameters:**
- `error` (dynamic): The error object

**Returns:** `String`

#### `showErrorSnackBar(BuildContext context, String message, {Duration duration})`
Shows an error message in a snackbar.

**Parameters:**
- `context` (BuildContext): Build context
- `message` (String): Error message
- `duration` (Duration, optional): Display duration

**Returns:** `void`

#### `showErrorDialog(BuildContext context, String title, String message, {String? actionText, VoidCallback? onAction})`
Shows an error dialog.

**Parameters:**
- `context` (BuildContext): Build context
- `title` (String): Dialog title
- `message` (String): Error message
- `actionText` (String?, optional): Action button text
- `onAction` (VoidCallback?, optional): Action callback

**Returns:** `Future<void>`

### Validation Methods

#### `validateEmail(String? email)`
Validates email format.

**Parameters:**
- `email` (String?): Email to validate

**Returns:** `String?` (error message or null if valid)

#### `validatePassword(String? password)`
Validates password strength.

**Parameters:**
- `password` (String?): Password to validate

**Returns:** `String?` (error message or null if valid)

#### `validatePhone(String? phone)`
Validates phone number format.

**Parameters:**
- `phone` (String?): Phone number to validate

**Returns:** `String?` (error message or null if valid)

## Data Models

### AuthResult
```dart
class AuthResult {
  final bool success;
  final User? user;
  final String? error;
  final String? message;
}
```

### Greenhouse
```dart
class Greenhouse {
  final String id;
  final String name;
  final String location;
  final double temperature;
  final double humidity;
  final double lightLevel;
  final String status;
  final DateTime lastUpdated;
}
```

### WeatherData
```dart
class WeatherData {
  final double temperature;
  final double humidity;
  final double windSpeed;
  final String description;
  final String icon;
  final DateTime timestamp;
}
```

### CacheEntry
```dart
class CacheEntry {
  final dynamic data;
  final DateTime timestamp;
  final Duration expiration;
  final String? category;
}
```

### CacheStats
```dart
class CacheStats {
  final int totalEntries;
  final int validEntries;
  final int expiredEntries;
  final int totalSize;
  final int? lastCleanup;
}
```

## Configuration

### AppConfig
The application configuration is managed through the `AppConfig` class:

```dart
class AppConfig {
  static const String appName = 'Greenhouse Smartech Enterprise';
  static const String appVersion = '1.0.0';
  static const String baseUrl = 'http://localhost:5001';
  static const String apiVersion = 'v1';
  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
  static const Duration cacheExpiry = Duration(hours: 24);
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;
}
```

### Environment Variables
- `ENVIRONMENT`: Set to 'development', 'staging', or 'production'
- `FIREBASE_API_KEY`: Firebase API key
- `FIREBASE_PROJECT_ID`: Firebase project ID
- `WEATHER_API_KEY`: Weather API key

## Best Practices

### Error Handling
1. Always use `ErrorHandler.handleError()` for logging errors
2. Display user-friendly messages using `ErrorHandler.getUserFriendlyMessage()`
3. Implement proper validation before making API calls
4. Handle network errors gracefully with retry mechanisms

### Caching
1. Cache frequently accessed data to improve performance
2. Set appropriate expiration times for different types of data
3. Clean up expired cache entries regularly
4. Use categories to organize cached data

### Security
1. Validate all user inputs before processing
2. Use secure authentication methods
3. Implement proper permission checks
4. Sanitize data before storing or displaying

### Performance
1. Use pagination for large data sets
2. Implement lazy loading for images and heavy content
3. Optimize API calls with proper caching
4. Monitor and log performance metrics

## Troubleshooting

### Common Issues

#### Authentication Errors
- Check Firebase configuration
- Verify email and password format
- Ensure Firebase project is properly set up

#### Location Services
- Check device location permissions
- Verify location services are enabled
- Handle location permission denial gracefully

#### Network Issues
- Implement offline mode with cached data
- Add retry mechanisms for failed requests
- Show appropriate error messages to users

#### Cache Issues
- Monitor cache size and cleanup regularly
- Handle cache corruption gracefully
- Implement fallback mechanisms

## Support

For technical support or questions about the API:
- Check the error logs for detailed information
- Review the Firebase console for authentication issues
- Contact the development team for critical issues

---

**Version:** 1.0.0  
**Last Updated:** December 2024  
**Maintainer:** Greenhouse Smartech Development Team 