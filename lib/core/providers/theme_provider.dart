import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

// Theme Mode Enum
enum AppThemeMode {
  light,
  dark,
  system,
}

// Theme Settings Model
class ThemeSettings {
  final AppThemeMode themeMode;
  final bool useSystemTheme;
  final String primaryColor;
  final String accentColor;
  final bool enableAnimations;
  final bool enableHapticFeedback;
  final double fontSize;
  final String fontFamily;
  final bool highContrast;
  final bool reduceMotion;
  final bool boldText;

  const ThemeSettings({
    this.themeMode = AppThemeMode.system,
    this.useSystemTheme = true,
    this.primaryColor = '#6366F1',
    this.accentColor = '#06B6D4',
    this.enableAnimations = true,
    this.enableHapticFeedback = true,
    this.fontSize = 14.0,
    this.fontFamily = 'Inter',
    this.highContrast = false,
    this.reduceMotion = false,
    this.boldText = false,
  });

  ThemeSettings copyWith({
    AppThemeMode? themeMode,
    bool? useSystemTheme,
    String? primaryColor,
    String? accentColor,
    bool? enableAnimations,
    bool? enableHapticFeedback,
    double? fontSize,
    String? fontFamily,
    bool? highContrast,
    bool? reduceMotion,
    bool? boldText,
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
      highContrast: highContrast ?? this.highContrast,
      reduceMotion: reduceMotion ?? this.reduceMotion,
      boldText: boldText ?? this.boldText,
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
      'highContrast': highContrast,
      'reduceMotion': reduceMotion,
      'boldText': boldText,
    };
  }

  factory ThemeSettings.fromJson(Map<String, dynamic> json) {
    return ThemeSettings(
      themeMode: AppThemeMode.values[json['themeMode'] as int? ?? 2],
      useSystemTheme: json['useSystemTheme'] as bool? ?? true,
      primaryColor: json['primaryColor'] as String? ?? '#6366F1',
      accentColor: json['accentColor'] as String? ?? '#06B6D4',
      enableAnimations: json['enableAnimations'] as bool? ?? true,
      enableHapticFeedback: json['enableHapticFeedback'] as bool? ?? true,
      fontSize: (json['fontSize'] as num?)?.toDouble() ?? 14.0,
      fontFamily: json['fontFamily'] as String? ?? 'Inter',
      highContrast: json['highContrast'] as bool? ?? false,
      reduceMotion: json['reduceMotion'] as bool? ?? false,
      boldText: json['boldText'] as bool? ?? false,
    );
  }
}

// Theme Provider State
class ThemeState {
  final ThemeSettings settings;
  final ThemeMode currentThemeMode;
  final bool isLoading;
  final String? error;

  const ThemeState({
    required this.settings,
    required this.currentThemeMode,
    this.isLoading = false,
    this.error,
  });

  ThemeState copyWith({
    ThemeSettings? settings,
    ThemeMode? currentThemeMode,
    bool? isLoading,
    String? error,
  }) {
    return ThemeState(
      settings: settings ?? this.settings,
      currentThemeMode: currentThemeMode ?? this.currentThemeMode,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}

// Theme Notifier
class ThemeNotifier extends StateNotifier<ThemeState> {
  static const String _themeSettingsKey = 'theme_settings';
  
  ThemeNotifier() : super(const ThemeState(
    settings: ThemeSettings(),
    currentThemeMode: ThemeMode.system,
  )) {
    _loadThemeSettings();
  }

  // Load theme settings from SharedPreferences
  Future<void> _loadThemeSettings() async {
    try {
      state = state.copyWith(isLoading: true);
      
      final prefs = await SharedPreferences.getInstance();
      final settingsJson = prefs.getString(_themeSettingsKey);
      
      if (settingsJson != null) {
        final settingsMap = json.decode(settingsJson) as Map<String, dynamic>;
        final settings = ThemeSettings.fromJson(settingsMap);
        
        state = state.copyWith(
          settings: settings,
          currentThemeMode: _getCurrentThemeMode(settings),
          isLoading: false,
        );
      } else {
        // Use default settings
        state = state.copyWith(
          settings: const ThemeSettings(),
          currentThemeMode: ThemeMode.system,
          isLoading: false,
        );
      }
    } catch (e) {
      state = state.copyWith(
        error: 'Failed to load theme settings: $e',
        isLoading: false,
      );
    }
  }

  // Save theme settings to SharedPreferences
  Future<void> _saveThemeSettings() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final settingsJson = json.encode(state.settings.toJson());
      await prefs.setString(_themeSettingsKey, settingsJson);
    } catch (e) {
      state = state.copyWith(error: 'Failed to save theme settings: $e');
    }
  }

  // Get current theme mode based on settings
  ThemeMode _getCurrentThemeMode(ThemeSettings settings) {
    if (settings.useSystemTheme) {
      return ThemeMode.system;
    }
    
    switch (settings.themeMode) {
      case AppThemeMode.light:
        return ThemeMode.light;
      case AppThemeMode.dark:
        return ThemeMode.dark;
      case AppThemeMode.system:
        return ThemeMode.system;
    }
  }

  // Update theme mode
  Future<void> updateThemeMode(AppThemeMode themeMode) async {
    final updatedSettings = state.settings.copyWith(
      themeMode: themeMode,
      useSystemTheme: themeMode == AppThemeMode.system,
    );
    
    state = state.copyWith(
      settings: updatedSettings,
      currentThemeMode: _getCurrentThemeMode(updatedSettings),
    );
    
    await _saveThemeSettings();
  }

  // Toggle between light and dark themes
  Future<void> toggleTheme() async {
    final currentMode = state.settings.themeMode;
    final newMode = currentMode == AppThemeMode.light 
        ? AppThemeMode.dark 
        : AppThemeMode.light;
    
    await updateThemeMode(newMode);
  }

  // Update system theme preference
  Future<void> updateUseSystemTheme(bool useSystemTheme) async {
    final updatedSettings = state.settings.copyWith(
      useSystemTheme: useSystemTheme,
    );
    
    state = state.copyWith(
      settings: updatedSettings,
      currentThemeMode: _getCurrentThemeMode(updatedSettings),
    );
    
    await _saveThemeSettings();
  }

  // Update primary color
  Future<void> updatePrimaryColor(String color) async {
    final updatedSettings = state.settings.copyWith(primaryColor: color);
    state = state.copyWith(settings: updatedSettings);
    await _saveThemeSettings();
  }

  // Update accent color
  Future<void> updateAccentColor(String color) async {
    final updatedSettings = state.settings.copyWith(accentColor: color);
    state = state.copyWith(settings: updatedSettings);
    await _saveThemeSettings();
  }

  // Update animations
  Future<void> updateAnimations(bool enable) async {
    final updatedSettings = state.settings.copyWith(enableAnimations: enable);
    state = state.copyWith(settings: updatedSettings);
    await _saveThemeSettings();
  }

  // Update haptic feedback
  Future<void> updateHapticFeedback(bool enable) async {
    final updatedSettings = state.settings.copyWith(enableHapticFeedback: enable);
    state = state.copyWith(settings: updatedSettings);
    await _saveThemeSettings();
  }

  // Update font size
  Future<void> updateFontSize(double size) async {
    final updatedSettings = state.settings.copyWith(fontSize: size);
    state = state.copyWith(settings: updatedSettings);
    await _saveThemeSettings();
  }

  // Update font family
  Future<void> updateFontFamily(String fontFamily) async {
    final updatedSettings = state.settings.copyWith(fontFamily: fontFamily);
    state = state.copyWith(settings: updatedSettings);
    await _saveThemeSettings();
  }

  // Update high contrast
  Future<void> updateHighContrast(bool enable) async {
    final updatedSettings = state.settings.copyWith(highContrast: enable);
    state = state.copyWith(settings: updatedSettings);
    await _saveThemeSettings();
  }

  // Update reduce motion
  Future<void> updateReduceMotion(bool enable) async {
    final updatedSettings = state.settings.copyWith(reduceMotion: enable);
    state = state.copyWith(settings: updatedSettings);
    await _saveThemeSettings();
  }

  // Update bold text
  Future<void> updateBoldText(bool enable) async {
    final updatedSettings = state.settings.copyWith(boldText: enable);
    state = state.copyWith(settings: updatedSettings);
    await _saveThemeSettings();
  }

  // Reset to default settings
  Future<void> resetToDefaults() async {
    state = state.copyWith(
      settings: const ThemeSettings(),
      currentThemeMode: ThemeMode.system,
    );
    await _saveThemeSettings();
  }

  // Clear error
  void clearError() {
    state = state.copyWith(error: null);
  }

  // Get theme mode display name
  String getThemeModeDisplayName(AppThemeMode mode) {
    switch (mode) {
      case AppThemeMode.light:
        return 'Light';
      case AppThemeMode.dark:
        return 'Dark';
      case AppThemeMode.system:
        return 'System';
    }
  }

  // Get theme mode description
  String getThemeModeDescription(AppThemeMode mode) {
    switch (mode) {
      case AppThemeMode.light:
        return 'Use light theme regardless of system settings';
      case AppThemeMode.dark:
        return 'Use dark theme regardless of system settings';
      case AppThemeMode.system:
        return 'Follow your device theme settings';
    }
  }

  // Get theme mode icon
  IconData getThemeModeIcon(AppThemeMode mode) {
    switch (mode) {
      case AppThemeMode.light:
        return Icons.light_mode;
      case AppThemeMode.dark:
        return Icons.dark_mode;
      case AppThemeMode.system:
        return Icons.brightness_auto;
    }
  }
}

// Providers
final themeProvider = StateNotifierProvider<ThemeNotifier, ThemeState>((ref) {
  return ThemeNotifier();
});

final themeSettingsProvider = Provider<ThemeSettings>((ref) {
  return ref.watch(themeProvider).settings;
});

final currentThemeModeProvider = Provider<ThemeMode>((ref) {
  return ref.watch(themeProvider).currentThemeMode;
});

final themeLoadingProvider = Provider<bool>((ref) {
  return ref.watch(themeProvider).isLoading;
});

final themeErrorProvider = Provider<String?>((ref) {
  return ref.watch(themeProvider).error;
}); 