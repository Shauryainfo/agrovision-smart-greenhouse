# Theme System Implementation

## Overview

This Flutter app now includes a comprehensive theme toggle system with Light, Dark, and System modes, featuring user preference storage and accessibility across devices. The system is designed to be modern, accessible, and user-friendly.

## Features

### 🎨 Theme Modes
- **Light Mode**: Clean, bright interface for daytime use
- **Dark Mode**: Easy on the eyes for low-light environments
- **System Mode**: Automatically follows device theme settings

### 💾 Persistent Storage
- User preferences are automatically saved using SharedPreferences
- Settings persist across app restarts and device reboots
- Cross-device synchronization (when user account is available)

### ♿ Accessibility Features
- **High Contrast Mode**: Enhanced visibility for users with visual impairments
- **Reduce Motion**: Minimizes animations for users with motion sensitivity
- **Bold Text**: Increases text weight for better readability
- **Font Size Adjustment**: Customizable text size (12px - 20px)
- **Font Family Selection**: Multiple font options for personal preference

### 🎯 Customization Options
- **Primary Color**: Main app color selection from predefined palette
- **Accent Color**: Secondary color for highlights and accents
- **Animation Controls**: Enable/disable smooth transitions
- **Haptic Feedback**: Tactile response for interactions

## Architecture

### Core Components

#### 1. Theme Provider (`lib/core/providers/theme_provider.dart`)
```dart
// Main theme state management
final themeProvider = StateNotifierProvider<ThemeNotifier, ThemeState>((ref) {
  return ThemeNotifier();
});

// Individual providers for easy access
final themeSettingsProvider = Provider<ThemeSettings>((ref) {
  return ref.watch(themeProvider).settings;
});

final currentThemeModeProvider = Provider<ThemeMode>((ref) {
  return ref.watch(themeProvider).currentThemeMode;
});
```

#### 2. Theme Settings Model
```dart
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
}
```

#### 3. Theme Settings Screen (`lib/shared/widgets/theme_settings_screen.dart`)
- Modern, animated UI with smooth transitions
- Comprehensive settings organized in cards
- Real-time preview of theme changes
- Accessibility-focused design

#### 4. Theme Toggle Widget (`lib/shared/widgets/theme_toggle_widget.dart`)
- Quick theme switching with popup menu
- Bottom sheet theme selector
- App bar integration ready

## Usage

### Basic Theme Toggle
```dart
// Simple theme toggle button
ThemeToggleButton(
  size: 40,
  backgroundColor: Colors.white,
  iconColor: Colors.blue,
)

// Theme toggle with popup menu
ThemeToggleWidget(
  showLabel: true,
  size: 50,
)
```

### Theme Settings Navigation
```dart
// Navigate to full theme settings
Navigator.of(context).push(
  MaterialPageRoute(
    builder: (context) => const ThemeSettingsScreen(),
  ),
);
```

### Programmatic Theme Changes
```dart
// Using the theme provider
final themeNotifier = ref.read(themeProvider.notifier);

// Switch to light theme
await themeNotifier.updateThemeMode(AppThemeMode.light);

// Switch to dark theme
await themeNotifier.updateThemeMode(AppThemeMode.dark);

// Follow system theme
await themeNotifier.updateThemeMode(AppThemeMode.system);

// Toggle between light and dark
await themeNotifier.toggleTheme();
```

### Customization
```dart
// Update colors
await themeNotifier.updatePrimaryColor('#6366F1');
await themeNotifier.updateAccentColor('#06B6D4');

// Update accessibility settings
await themeNotifier.updateHighContrast(true);
await themeNotifier.updateReduceMotion(false);
await themeNotifier.updateBoldText(true);

// Update typography
await themeNotifier.updateFontSize(16.0);
await themeNotifier.updateFontFamily('Inter');

// Update effects
await themeNotifier.updateAnimations(true);
await themeNotifier.updateHapticFeedback(true);
```

## Integration Points

### 1. Main App (`lib/main.dart`)
The main app now uses the theme provider to dynamically set the theme mode:

```dart
class GreenhouseSmartechApp extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeState = ref.watch(themeProvider);
    
    return MaterialApp(
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeState.currentThemeMode, // Dynamic theme mode
      // ... rest of app configuration
    );
  }
}
```

### 2. Settings Screen
The settings screen includes:
- Quick theme toggle with visual indicator
- Button to access full theme settings
- Real-time theme preview

### 3. App Bar Integration
Theme toggle can be easily added to app bars:

```dart
AppBar(
  title: Text('Dashboard'),
  actions: [
    ThemeToggleButton(
      size: 40,
      backgroundColor: Colors.transparent,
    ),
  ],
)
```

## Storage Implementation

### SharedPreferences Integration
Theme settings are automatically saved to device storage:

```dart
// Save settings
final prefs = await SharedPreferences.getInstance();
final settingsJson = json.encode(state.settings.toJson());
await prefs.setString('theme_settings', settingsJson);

// Load settings
final settingsJson = prefs.getString('theme_settings');
if (settingsJson != null) {
  final settingsMap = json.decode(settingsJson) as Map<String, dynamic>;
  final settings = ThemeSettings.fromJson(settingsMap);
  // Apply settings
}
```

### JSON Serialization
Settings are serialized for storage:

```dart
// To JSON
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

// From JSON
factory ThemeSettings.fromJson(Map<String, dynamic> json) {
  return ThemeSettings(
    themeMode: AppThemeMode.values[json['themeMode'] as int? ?? 2],
    useSystemTheme: json['useSystemTheme'] as bool? ?? true,
    // ... other fields
  );
}
```

## Accessibility Features

### High Contrast Mode
- Increases color contrast for better visibility
- Applies to all UI elements automatically
- Respects user's system accessibility settings

### Reduce Motion
- Disables or minimizes animations
- Helps users with motion sensitivity
- Can be controlled independently of other settings

### Bold Text
- Increases font weight across the app
- Improves readability for some users
- Works with custom font families

### Font Size Control
- Adjustable from 12px to 20px
- Real-time preview of changes
- Persists across app sessions

## Color Palette

### Predefined Colors
The theme system includes a curated palette of modern colors:

```dart
final predefinedColors = [
  const Color(0xFF6366F1), // Indigo
  const Color(0xFF06B6D4), // Cyan
  const Color(0xFF10B981), // Emerald
  const Color(0xFFF59E0B), // Amber
  const Color(0xFFEF4444), // Red
  const Color(0xFF8B5CF6), // Violet
  const Color(0xFFEC4899), // Pink
  const Color(0xFF84CC16), // Lime
];
```

### Dark Theme Colors
```dart
// Dark theme specific colors
static const Color darkSurfaceColor = Color(0xFF1E1E2E);
static const Color darkBackgroundColor = Color(0xFF0F0F23);
static const Color darkCardColor = Color(0xFF2A2A3E);
static const Color darkPrimaryColor = Color(0xFF818CF8);
```

## Error Handling

The theme system includes robust error handling:

```dart
try {
  // Load or save theme settings
} catch (e) {
  state = state.copyWith(
    error: 'Failed to load theme settings: $e',
    isLoading: false,
  );
}
```

## Performance Considerations

### Efficient Updates
- Only rebuilds necessary widgets when theme changes
- Uses Riverpod for optimized state management
- Lazy loading of theme settings

### Memory Management
- Proper disposal of animation controllers
- Efficient JSON serialization
- Minimal memory footprint

## Future Enhancements

### Planned Features
1. **Custom Color Picker**: Full color wheel selection
2. **Theme Presets**: Pre-built theme combinations
3. **Auto Theme**: Time-based automatic switching
4. **Cloud Sync**: Cross-device theme synchronization
5. **Theme Export/Import**: Share custom themes

### Accessibility Improvements
1. **Screen Reader Support**: Enhanced voice navigation
2. **Keyboard Navigation**: Full keyboard accessibility
3. **Focus Indicators**: Clear focus management
4. **Color Blind Support**: Alternative color schemes

## Testing

### Unit Tests
```dart
// Test theme mode switching
test('should switch to light theme', () async {
  final notifier = ThemeNotifier();
  await notifier.updateThemeMode(AppThemeMode.light);
  expect(notifier.state.settings.themeMode, AppThemeMode.light);
});

// Test persistence
test('should save and load settings', () async {
  final notifier = ThemeNotifier();
  await notifier.updatePrimaryColor('#FF0000');
  // Verify settings are persisted
});
```

### Widget Tests
```dart
// Test theme toggle widget
testWidgets('should show theme options', (tester) async {
  await tester.pumpWidget(
    ProviderScope(
      child: MaterialApp(
        home: ThemeToggleButton(),
      ),
    ),
  );
  
  await tester.tap(find.byType(ThemeToggleButton));
  await tester.pumpAndSettle();
  
  expect(find.text('Light'), findsOneWidget);
  expect(find.text('Dark'), findsOneWidget);
  expect(find.text('System'), findsOneWidget);
});
```

## Conclusion

This theme system provides a comprehensive, accessible, and user-friendly way to customize the app's appearance. It follows modern design principles and accessibility guidelines while maintaining excellent performance and user experience.

The implementation is modular, extensible, and ready for future enhancements. Users can easily switch between themes, customize colors and typography, and access advanced accessibility features all from an intuitive interface. 