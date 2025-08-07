import 'package:freezed_annotation/freezed_annotation.dart';
import 'user_model.dart';
import 'greenhouse_model.dart';

part 'app_state.freezed.dart';
part 'app_state.g.dart';

@freezed
class AppState with _$AppState {
  const factory AppState({
    @Default(false) bool isInitialized,
    @Default(false) bool isLoading,
    String? error,
    required AuthState authState,
    required GreenhouseState greenhouseState,
    required ThemeState themeState,
    required NotificationState notificationState,
  }) = _AppState;

  factory AppState.initial() => const AppState(
    authState: AuthState(),
    greenhouseState: GreenhouseState(),
    themeState: ThemeState(),
    notificationState: NotificationState(),
  );
}

@freezed
class ThemeState with _$ThemeState {
  const factory ThemeState({
    @Default(ThemeMode.system) ThemeMode themeMode,
    @Default(false) bool isDarkMode,
    String? primaryColor,
    String? accentColor,
  }) = _ThemeState;
}

@freezed
class NotificationState with _$NotificationState {
  const factory NotificationState({
    @Default([]) List<AppNotification> notifications,
    @Default(0) int unreadCount,
    @Default(true) bool pushNotificationsEnabled,
    @Default(true) bool emailNotificationsEnabled,
  }) = _NotificationState;
}

@freezed
class AppNotification with _$AppNotification {
  const factory AppNotification({
    required String id,
    required String title,
    required String message,
    required NotificationType type,
    required DateTime timestamp,
    @Default(false) bool isRead,
    Map<String, dynamic>? data,
  }) = _AppNotification;

  factory AppNotification.fromJson(Map<String, dynamic> json) => _$AppNotificationFromJson(json);
}

enum NotificationType {
  @JsonValue('info')
  info,
  @JsonValue('warning')
  warning,
  @JsonValue('error')
  error,
  @JsonValue('success')
  success,
  @JsonValue('alert')
  alert,
}

enum ThemeMode {
  @JsonValue('light')
  light,
  @JsonValue('dark')
  dark,
  @JsonValue('system')
  system,
} 