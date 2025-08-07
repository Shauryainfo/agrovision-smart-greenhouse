import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../../shared/models/settings_model.dart';
import '../utils/logger.dart';

// Settings State
class SettingsState {
  final UserProfile? userProfile;
  final AppPreferences appPreferences;
  final NotificationSettings notificationSettings;
  final ThemeSettings themeSettings;
  final bool isLoading;
  final String? error;

  const SettingsState({
    this.userProfile,
    required this.appPreferences,
    required this.notificationSettings,
    required this.themeSettings,
    this.isLoading = false,
    this.error,
  });

  SettingsState copyWith({
    UserProfile? userProfile,
    AppPreferences? appPreferences,
    NotificationSettings? notificationSettings,
    ThemeSettings? themeSettings,
    bool? isLoading,
    String? error,
  }) {
    return SettingsState(
      userProfile: userProfile ?? this.userProfile,
      appPreferences: appPreferences ?? this.appPreferences,
      notificationSettings: notificationSettings ?? this.notificationSettings,
      themeSettings: themeSettings ?? this.themeSettings,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}

// Settings Notifier
class SettingsNotifier extends StateNotifier<SettingsState> {
  static const String _userProfileKey = 'user_profile';
  static const String _appPreferencesKey = 'app_preferences';
  static const String _notificationSettingsKey = 'notification_settings';
  static const String _themeSettingsKey = 'theme_settings';

  SettingsNotifier() : super(SettingsState(
    appPreferences: const AppPreferences(),
    notificationSettings: const NotificationSettings(),
    themeSettings: const ThemeSettings(),
  )) {
    _loadSettings();
  }

  // Load all settings from storage
  Future<void> _loadSettings() async {
    try {
      state = state.copyWith(isLoading: true, error: null);
      
      final prefs = await SharedPreferences.getInstance();
      
      // Load user profile
      final userProfileJson = prefs.getString(_userProfileKey);
      UserProfile? userProfile;
      if (userProfileJson != null) {
        try {
          userProfile = UserProfile.fromJson(jsonDecode(userProfileJson));
        } catch (e) {
          Logger.error('Failed to parse user profile: $e');
        }
      }

      // Load app preferences
      final appPreferencesJson = prefs.getString(_appPreferencesKey);
      AppPreferences appPreferences = const AppPreferences();
      if (appPreferencesJson != null) {
        try {
          appPreferences = AppPreferences.fromJson(jsonDecode(appPreferencesJson));
        } catch (e) {
          Logger.error('Failed to parse app preferences: $e');
        }
      }

      // Load notification settings
      final notificationSettingsJson = prefs.getString(_notificationSettingsKey);
      NotificationSettings notificationSettings = const NotificationSettings();
      if (notificationSettingsJson != null) {
        try {
          notificationSettings = NotificationSettings.fromJson(jsonDecode(notificationSettingsJson));
        } catch (e) {
          Logger.error('Failed to parse notification settings: $e');
        }
      }

      // Load theme settings
      final themeSettingsJson = prefs.getString(_themeSettingsKey);
      ThemeSettings themeSettings = const ThemeSettings();
      if (themeSettingsJson != null) {
        try {
          themeSettings = ThemeSettings.fromJson(jsonDecode(themeSettingsJson));
        } catch (e) {
          Logger.error('Failed to parse theme settings: $e');
        }
      }

      state = state.copyWith(
        userProfile: userProfile,
        appPreferences: appPreferences,
        notificationSettings: notificationSettings,
        themeSettings: themeSettings,
        isLoading: false,
      );
      
      Logger.info('Settings loaded successfully');
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Failed to load settings: $e',
      );
      Logger.error('Failed to load settings: $e');
    }
  }

  // Save all settings to storage
  Future<void> _saveSettings() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      
      // Save user profile
      if (state.userProfile != null) {
        await prefs.setString(_userProfileKey, jsonEncode(state.userProfile!.toJson()));
      }

      // Save app preferences
      await prefs.setString(_appPreferencesKey, jsonEncode(state.appPreferences.toJson()));

      // Save notification settings
      await prefs.setString(_notificationSettingsKey, jsonEncode(state.notificationSettings.toJson()));

      // Save theme settings
      await prefs.setString(_themeSettingsKey, jsonEncode(state.themeSettings.toJson()));

      Logger.info('Settings saved successfully');
    } catch (e) {
      Logger.error('Failed to save settings: $e');
      state = state.copyWith(error: 'Failed to save settings: $e');
    }
  }

  // User Profile Methods
  Future<void> updateUserProfile(UserProfile userProfile) async {
    state = state.copyWith(userProfile: userProfile);
    await _saveSettings();
  }

  Future<void> updateUserProfileField({
    String? name,
    String? email,
    String? phone,
    String? avatar,
  }) async {
    if (state.userProfile != null) {
      final updatedProfile = state.userProfile!.copyWith(
        name: name,
        email: email,
        phone: phone,
        avatar: avatar,
      );
      await updateUserProfile(updatedProfile);
    }
  }

  // App Preferences Methods
  Future<void> updateAppPreferences(AppPreferences appPreferences) async {
    state = state.copyWith(appPreferences: appPreferences);
    await _saveSettings();
  }

  Future<void> updateLanguage(String language) async {
    final updatedPreferences = state.appPreferences.copyWith(language: language);
    await updateAppPreferences(updatedPreferences);
  }

  Future<void> updateDefaultLocation(String defaultLocation) async {
    final updatedPreferences = state.appPreferences.copyWith(defaultLocation: defaultLocation);
    await updateAppPreferences(updatedPreferences);
  }

  Future<void> updateAutoRefresh(bool enabled, int interval) async {
    final updatedPreferences = state.appPreferences.copyWith(
      autoRefreshEnabled: enabled,
      refreshInterval: interval,
    );
    await updateAppPreferences(updatedPreferences);
  }

  Future<void> updateTemperatureUnit(String unit) async {
    final updatedPreferences = state.appPreferences.copyWith(temperatureUnit: unit);
    await updateAppPreferences(updatedPreferences);
  }

  Future<void> updateDistanceUnit(String unit) async {
    final updatedPreferences = state.appPreferences.copyWith(distanceUnit: unit);
    await updateAppPreferences(updatedPreferences);
  }

  // Notification Settings Methods
  Future<void> updateNotificationSettings(NotificationSettings notificationSettings) async {
    state = state.copyWith(notificationSettings: notificationSettings);
    await _saveSettings();
  }

  Future<void> updatePushNotifications(bool enabled) async {
    final updatedSettings = state.notificationSettings.copyWith(
      pushNotificationsEnabled: enabled,
    );
    await updateNotificationSettings(updatedSettings);
  }

  Future<void> updateEmailNotifications(bool enabled) async {
    final updatedSettings = state.notificationSettings.copyWith(
      emailNotificationsEnabled: enabled,
    );
    await updateNotificationSettings(updatedSettings);
  }

  Future<void> updateSmsNotifications(bool enabled) async {
    final updatedSettings = state.notificationSettings.copyWith(
      smsNotificationsEnabled: enabled,
    );
    await updateNotificationSettings(updatedSettings);
  }

  Future<void> updateWeatherAlerts(bool enabled) async {
    final updatedSettings = state.notificationSettings.copyWith(
      weatherAlerts: enabled,
    );
    await updateNotificationSettings(updatedSettings);
  }

  Future<void> updateSystemAlerts(bool enabled) async {
    final updatedSettings = state.notificationSettings.copyWith(
      systemAlerts: enabled,
    );
    await updateNotificationSettings(updatedSettings);
  }

  Future<void> updateGreenhouseAlerts(bool enabled) async {
    final updatedSettings = state.notificationSettings.copyWith(
      greenhouseAlerts: enabled,
    );
    await updateNotificationSettings(updatedSettings);
  }

  Future<void> updateQuietHours(bool enabled, TimeOfDay start, TimeOfDay end) async {
    final updatedSettings = state.notificationSettings.copyWith(
      quietHoursEnabled: enabled,
      quietHoursStart: start,
      quietHoursEnd: end,
    );
    await updateNotificationSettings(updatedSettings);
  }

  // Theme Settings Methods
  Future<void> updateThemeSettings(ThemeSettings themeSettings) async {
    state = state.copyWith(themeSettings: themeSettings);
    await _saveSettings();
  }

  Future<void> updateThemeMode(ThemeMode themeMode) async {
    final updatedSettings = state.themeSettings.copyWith(themeMode: themeMode);
    await updateThemeSettings(updatedSettings);
  }

  Future<void> updateUseSystemTheme(bool useSystemTheme) async {
    final updatedSettings = state.themeSettings.copyWith(useSystemTheme: useSystemTheme);
    await updateThemeSettings(updatedSettings);
  }

  Future<void> updatePrimaryColor(String primaryColor) async {
    final updatedSettings = state.themeSettings.copyWith(primaryColor: primaryColor);
    await updateThemeSettings(updatedSettings);
  }

  Future<void> updateAccentColor(String accentColor) async {
    final updatedSettings = state.themeSettings.copyWith(accentColor: accentColor);
    await updateThemeSettings(updatedSettings);
  }

  Future<void> updateAnimations(bool enabled) async {
    final updatedSettings = state.themeSettings.copyWith(enableAnimations: enabled);
    await updateThemeSettings(updatedSettings);
  }

  Future<void> updateHapticFeedback(bool enabled) async {
    final updatedSettings = state.themeSettings.copyWith(enableHapticFeedback: enabled);
    await updateThemeSettings(updatedSettings);
  }

  Future<void> updateFontSize(double fontSize) async {
    final updatedSettings = state.themeSettings.copyWith(fontSize: fontSize);
    await updateThemeSettings(updatedSettings);
  }

  Future<void> updateFontFamily(String fontFamily) async {
    final updatedSettings = state.themeSettings.copyWith(fontFamily: fontFamily);
    await updateThemeSettings(updatedSettings);
  }

  // Utility Methods
  Future<void> resetToDefaults() async {
    state = state.copyWith(
      appPreferences: const AppPreferences(),
      notificationSettings: const NotificationSettings(),
      themeSettings: const ThemeSettings(),
    );
    await _saveSettings();
  }

  Future<void> clearAllSettings() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_userProfileKey);
      await prefs.remove(_appPreferencesKey);
      await prefs.remove(_notificationSettingsKey);
      await prefs.remove(_themeSettingsKey);
      
      state = state.copyWith(
        userProfile: null,
        appPreferences: const AppPreferences(),
        notificationSettings: const NotificationSettings(),
        themeSettings: const ThemeSettings(),
      );
      
      Logger.info('All settings cleared');
    } catch (e) {
      Logger.error('Failed to clear settings: $e');
    }
  }

  void clearError() {
    state = state.copyWith(error: null);
  }
}

// Providers
final settingsProvider = StateNotifierProvider<SettingsNotifier, SettingsState>((ref) {
  return SettingsNotifier();
});

// Individual providers for easier access
final userProfileProvider = Provider<UserProfile?>((ref) {
  return ref.watch(settingsProvider).userProfile;
});

final appPreferencesProvider = Provider<AppPreferences>((ref) {
  return ref.watch(settingsProvider).appPreferences;
});

final notificationSettingsProvider = Provider<NotificationSettings>((ref) {
  return ref.watch(settingsProvider).notificationSettings;
});

final themeSettingsProvider = Provider<ThemeSettings>((ref) {
  return ref.watch(settingsProvider).themeSettings;
});

final settingsLoadingProvider = Provider<bool>((ref) {
  return ref.watch(settingsProvider).isLoading;
});

final settingsErrorProvider = Provider<String?>((ref) {
  return ref.watch(settingsProvider).error;
}); 