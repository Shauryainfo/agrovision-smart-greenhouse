import 'package:flutter/material.dart';

// User Profile Model
class UserProfile {
  final String id;
  final String name;
  final String email;
  final String? phone;
  final String? avatar;
  final String role;
  final DateTime createdAt;
  final DateTime? lastLogin;

  const UserProfile({
    required this.id,
    required this.name,
    required this.email,
    this.phone,
    this.avatar,
    required this.role,
    required this.createdAt,
    this.lastLogin,
  });

  UserProfile copyWith({
    String? id,
    String? name,
    String? email,
    String? phone,
    String? avatar,
    String? role,
    DateTime? createdAt,
    DateTime? lastLogin,
  }) {
    return UserProfile(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      avatar: avatar ?? this.avatar,
      role: role ?? this.role,
      createdAt: createdAt ?? this.createdAt,
      lastLogin: lastLogin ?? this.lastLogin,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'avatar': avatar,
      'role': role,
      'createdAt': createdAt.toIso8601String(),
      'lastLogin': lastLogin?.toIso8601String(),
    };
  }

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      phone: json['phone'] as String?,
      avatar: json['avatar'] as String?,
      role: json['role'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      lastLogin: json['lastLogin'] != null 
          ? DateTime.parse(json['lastLogin'] as String) 
          : null,
    );
  }
}

// App Preferences Model
class AppPreferences {
  final String language;
  final String defaultLocation;
  final bool autoRefreshEnabled;
  final int refreshInterval;
  final bool showNotifications;
  final bool showWeatherAlerts;
  final bool showSystemAlerts;
  final bool showGreenhouseAlerts;
  final ThemeMode themeMode;
  final bool useSystemTheme;
  final bool enableAnimations;
  final bool enableHapticFeedback;
  final bool enableSoundEffects;
  final String temperatureUnit;
  final String distanceUnit;

  const AppPreferences({
    this.language = 'en',
    this.defaultLocation = 'New Delhi,IN',
    this.autoRefreshEnabled = true,
    this.refreshInterval = 5,
    this.showNotifications = true,
    this.showWeatherAlerts = true,
    this.showSystemAlerts = true,
    this.showGreenhouseAlerts = true,
    this.themeMode = ThemeMode.system,
    this.useSystemTheme = true,
    this.enableAnimations = true,
    this.enableHapticFeedback = true,
    this.enableSoundEffects = true,
    this.temperatureUnit = 'celsius',
    this.distanceUnit = 'metric',
  });

  AppPreferences copyWith({
    String? language,
    String? defaultLocation,
    bool? autoRefreshEnabled,
    int? refreshInterval,
    bool? showNotifications,
    bool? showWeatherAlerts,
    bool? showSystemAlerts,
    bool? showGreenhouseAlerts,
    ThemeMode? themeMode,
    bool? useSystemTheme,
    bool? enableAnimations,
    bool? enableHapticFeedback,
    bool? enableSoundEffects,
    String? temperatureUnit,
    String? distanceUnit,
  }) {
    return AppPreferences(
      language: language ?? this.language,
      defaultLocation: defaultLocation ?? this.defaultLocation,
      autoRefreshEnabled: autoRefreshEnabled ?? this.autoRefreshEnabled,
      refreshInterval: refreshInterval ?? this.refreshInterval,
      showNotifications: showNotifications ?? this.showNotifications,
      showWeatherAlerts: showWeatherAlerts ?? this.showWeatherAlerts,
      showSystemAlerts: showSystemAlerts ?? this.showSystemAlerts,
      showGreenhouseAlerts: showGreenhouseAlerts ?? this.showGreenhouseAlerts,
      themeMode: themeMode ?? this.themeMode,
      useSystemTheme: useSystemTheme ?? this.useSystemTheme,
      enableAnimations: enableAnimations ?? this.enableAnimations,
      enableHapticFeedback: enableHapticFeedback ?? this.enableHapticFeedback,
      enableSoundEffects: enableSoundEffects ?? this.enableSoundEffects,
      temperatureUnit: temperatureUnit ?? this.temperatureUnit,
      distanceUnit: distanceUnit ?? this.distanceUnit,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'language': language,
      'defaultLocation': defaultLocation,
      'autoRefreshEnabled': autoRefreshEnabled,
      'refreshInterval': refreshInterval,
      'showNotifications': showNotifications,
      'showWeatherAlerts': showWeatherAlerts,
      'showSystemAlerts': showSystemAlerts,
      'showGreenhouseAlerts': showGreenhouseAlerts,
      'themeMode': themeMode.index,
      'useSystemTheme': useSystemTheme,
      'enableAnimations': enableAnimations,
      'enableHapticFeedback': enableHapticFeedback,
      'enableSoundEffects': enableSoundEffects,
      'temperatureUnit': temperatureUnit,
      'distanceUnit': distanceUnit,
    };
  }

  factory AppPreferences.fromJson(Map<String, dynamic> json) {
    return AppPreferences(
      language: json['language'] as String? ?? 'en',
      defaultLocation: json['defaultLocation'] as String? ?? 'Mumbai,IN',
      autoRefreshEnabled: json['autoRefreshEnabled'] as bool? ?? true,
      refreshInterval: json['refreshInterval'] as int? ?? 5,
      showNotifications: json['showNotifications'] as bool? ?? true,
      showWeatherAlerts: json['showWeatherAlerts'] as bool? ?? true,
      showSystemAlerts: json['showSystemAlerts'] as bool? ?? true,
      showGreenhouseAlerts: json['showGreenhouseAlerts'] as bool? ?? true,
      themeMode: ThemeMode.values[json['themeMode'] as int? ?? 0],
      useSystemTheme: json['useSystemTheme'] as bool? ?? true,
      enableAnimations: json['enableAnimations'] as bool? ?? true,
      enableHapticFeedback: json['enableHapticFeedback'] as bool? ?? true,
      enableSoundEffects: json['enableSoundEffects'] as bool? ?? true,
      temperatureUnit: json['temperatureUnit'] as String? ?? 'celsius',
      distanceUnit: json['distanceUnit'] as String? ?? 'metric',
    );
  }
}

// Notification Settings Model
class NotificationSettings {
  final bool pushNotificationsEnabled;
  final bool emailNotificationsEnabled;
  final bool smsNotificationsEnabled;
  final bool weatherAlerts;
  final bool systemAlerts;
  final bool greenhouseAlerts;
  final bool maintenanceReminders;
  final bool dailyReports;
  final bool weeklyReports;
  final bool monthlyReports;
  final TimeOfDay quietHoursStart;
  final TimeOfDay quietHoursEnd;
  final bool quietHoursEnabled;

  const NotificationSettings({
    this.pushNotificationsEnabled = true,
    this.emailNotificationsEnabled = true,
    this.smsNotificationsEnabled = false,
    this.weatherAlerts = true,
    this.systemAlerts = true,
    this.greenhouseAlerts = true,
    this.maintenanceReminders = true,
    this.dailyReports = false,
    this.weeklyReports = true,
    this.monthlyReports = true,
    this.quietHoursStart = const TimeOfDay(hour: 22, minute: 0),
    this.quietHoursEnd = const TimeOfDay(hour: 7, minute: 0),
    this.quietHoursEnabled = false,
  });

  NotificationSettings copyWith({
    bool? pushNotificationsEnabled,
    bool? emailNotificationsEnabled,
    bool? smsNotificationsEnabled,
    bool? weatherAlerts,
    bool? systemAlerts,
    bool? greenhouseAlerts,
    bool? maintenanceReminders,
    bool? dailyReports,
    bool? weeklyReports,
    bool? monthlyReports,
    TimeOfDay? quietHoursStart,
    TimeOfDay? quietHoursEnd,
    bool? quietHoursEnabled,
  }) {
    return NotificationSettings(
      pushNotificationsEnabled: pushNotificationsEnabled ?? this.pushNotificationsEnabled,
      emailNotificationsEnabled: emailNotificationsEnabled ?? this.emailNotificationsEnabled,
      smsNotificationsEnabled: smsNotificationsEnabled ?? this.smsNotificationsEnabled,
      weatherAlerts: weatherAlerts ?? this.weatherAlerts,
      systemAlerts: systemAlerts ?? this.systemAlerts,
      greenhouseAlerts: greenhouseAlerts ?? this.greenhouseAlerts,
      maintenanceReminders: maintenanceReminders ?? this.maintenanceReminders,
      dailyReports: dailyReports ?? this.dailyReports,
      weeklyReports: weeklyReports ?? this.weeklyReports,
      monthlyReports: monthlyReports ?? this.monthlyReports,
      quietHoursStart: quietHoursStart ?? this.quietHoursStart,
      quietHoursEnd: quietHoursEnd ?? this.quietHoursEnd,
      quietHoursEnabled: quietHoursEnabled ?? this.quietHoursEnabled,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'pushNotificationsEnabled': pushNotificationsEnabled,
      'emailNotificationsEnabled': emailNotificationsEnabled,
      'smsNotificationsEnabled': smsNotificationsEnabled,
      'weatherAlerts': weatherAlerts,
      'systemAlerts': systemAlerts,
      'greenhouseAlerts': greenhouseAlerts,
      'maintenanceReminders': maintenanceReminders,
      'dailyReports': dailyReports,
      'weeklyReports': weeklyReports,
      'monthlyReports': monthlyReports,
      'quietHoursStart': '${quietHoursStart.hour}:${quietHoursStart.minute}',
      'quietHoursEnd': '${quietHoursEnd.hour}:${quietHoursEnd.minute}',
      'quietHoursEnabled': quietHoursEnabled,
    };
  }

  factory NotificationSettings.fromJson(Map<String, dynamic> json) {
    final startParts = (json['quietHoursStart'] as String? ?? '22:0').split(':');
    final endParts = (json['quietHoursEnd'] as String? ?? '7:0').split(':');
    
    return NotificationSettings(
      pushNotificationsEnabled: json['pushNotificationsEnabled'] as bool? ?? true,
      emailNotificationsEnabled: json['emailNotificationsEnabled'] as bool? ?? true,
      smsNotificationsEnabled: json['smsNotificationsEnabled'] as bool? ?? false,
      weatherAlerts: json['weatherAlerts'] as bool? ?? true,
      systemAlerts: json['systemAlerts'] as bool? ?? true,
      greenhouseAlerts: json['greenhouseAlerts'] as bool? ?? true,
      maintenanceReminders: json['maintenanceReminders'] as bool? ?? true,
      dailyReports: json['dailyReports'] as bool? ?? false,
      weeklyReports: json['weeklyReports'] as bool? ?? true,
      monthlyReports: json['monthlyReports'] as bool? ?? true,
      quietHoursStart: TimeOfDay(
        hour: int.parse(startParts[0]),
        minute: int.parse(startParts[1]),
      ),
      quietHoursEnd: TimeOfDay(
        hour: int.parse(endParts[0]),
        minute: int.parse(endParts[1]),
      ),
      quietHoursEnabled: json['quietHoursEnabled'] as bool? ?? false,
    );
  }
}

// Theme Settings Model
class ThemeSettings {
  final ThemeMode themeMode;
  final bool useSystemTheme;
  final String primaryColor;
  final String accentColor;
  final bool enableAnimations;
  final bool enableHapticFeedback;
  final double fontSize;
  final String fontFamily;

  const ThemeSettings({
    this.themeMode = ThemeMode.system,
    this.useSystemTheme = true,
    this.primaryColor = '#2E7D32',
    this.accentColor = '#4CAF50',
    this.enableAnimations = true,
    this.enableHapticFeedback = true,
    this.fontSize = 14.0,
    this.fontFamily = 'Roboto',
  });

  ThemeSettings copyWith({
    ThemeMode? themeMode,
    bool? useSystemTheme,
    String? primaryColor,
    String? accentColor,
    bool? enableAnimations,
    bool? enableHapticFeedback,
    double? fontSize,
    String? fontFamily,
  }) {
    return ThemeSettings(
      themeMode: themeMode ?? this.themeMode,
      useSystemTheme: useSystemTheme ?? this.useSystemTheme,
      primaryColor: primaryColor ?? this.primaryColor,
      accentColor: accentColor ?? this.accentColor,
      enableAnimations: enableAnimations ?? this.enableAnimations,
      enableHapticFeedback: enableHapticFeedback ?? this.enableHapticFeedback,
      fontSize: fontSize ?? this.fontSize,
      fontFamily: fontFamily ?? this.fontFamily,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'themeMode': themeMode.index,
      'useSystemTheme': useSystemTheme,
      'primaryColor': primaryColor,
      'accentColor': accentColor,
      'enableAnimations': enableAnimations,
      'enableHapticFeedback': enableHapticFeedback,
      'fontSize': fontSize,
      'fontFamily': fontFamily,
    };
  }

  factory ThemeSettings.fromJson(Map<String, dynamic> json) {
    return ThemeSettings(
      themeMode: ThemeMode.values[json['themeMode'] as int? ?? 0],
      useSystemTheme: json['useSystemTheme'] as bool? ?? true,
      primaryColor: json['primaryColor'] as String? ?? '#2E7D32',
      accentColor: json['accentColor'] as String? ?? '#4CAF50',
      enableAnimations: json['enableAnimations'] as bool? ?? true,
      enableHapticFeedback: json['enableHapticFeedback'] as bool? ?? true,
      fontSize: (json['fontSize'] as num?)?.toDouble() ?? 14.0,
      fontFamily: json['fontFamily'] as String? ?? 'Roboto',
    );
  }
} 