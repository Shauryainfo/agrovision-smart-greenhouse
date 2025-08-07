import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../shared/models/app_state.dart';
import '../../shared/models/user_model.dart';
import '../../shared/models/greenhouse_model.dart';
import '../services/storage_service.dart';

part 'app_provider.g.dart';

// Main app state provider
@riverpod
class AppStateNotifier extends _$AppStateNotifier {
  @override
  AppState build() {
    return AppState.initial();
  }

  // Initialize the app
  Future<void> initialize() async {
    state = state.copyWith(isLoading: true);
    
    try {
      // Load saved theme preferences
      final themeMode = await _loadThemeMode();
      final isDarkMode = await _loadDarkMode();
      
      // Load saved auth state
      final token = await _loadAuthToken();
      final user = await _loadUser();
      
      state = state.copyWith(
        isInitialized: true,
        isLoading: false,
        themeState: state.themeState.copyWith(
          themeMode: themeMode,
          isDarkMode: isDarkMode,
        ),
        authState: state.authState.copyWith(
          token: token,
          user: user,
          isAuthenticated: token != null && user != null,
        ),
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  // Set error
  void setError(String? error) {
    state = state.copyWith(error: error);
  }

  // Clear error
  void clearError() {
    state = state.copyWith(error: null);
  }

  // Private methods for loading saved state
  Future<ThemeMode> _loadThemeMode() async {
    // TODO: Implement loading from storage
    return ThemeMode.system;
  }

  Future<bool> _loadDarkMode() async {
    // TODO: Implement loading from storage
    return false;
  }

  Future<String?> _loadAuthToken() async {
    // TODO: Implement loading from secure storage
    return null;
  }

  Future<User?> _loadUser() async {
    // TODO: Implement loading from storage
    return null;
  }
}

// Auth state provider
@riverpod
class AuthNotifier extends _$AuthNotifier {
  @override
  AuthState build() {
    return const AuthState();
  }

  // Login
  Future<void> login(String email, String password) async {
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));
      
      // Demo login logic
      if (email == 'admin@greenhouse.com' && password == 'admin123') {
        final user = User(
          id: '1',
          email: email,
          name: 'Admin User',
          role: 'admin',
          createdAt: DateTime.now(),
          lastLoginAt: DateTime.now(),
          isActive: true,
        );
        
        const token = 'demo_token_123';
        
        // Save to storage
        await _saveAuthData(user, token);
        
        state = state.copyWith(
          isLoading: false,
          isAuthenticated: true,
          user: user,
          token: token,
        );
      } else {
        throw Exception('Invalid credentials');
      }
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  // Logout
  Future<void> logout() async {
    state = state.copyWith(isLoading: true);
    
    try {
      // Clear stored data
      await _clearAuthData();
      
      state = const AuthState();
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  // Update user profile
  void updateUser(User user) {
    state = state.copyWith(user: user);
  }

  // Private methods
  Future<void> _saveAuthData(User user, String token) async {
    // TODO: Implement secure storage
  }

  Future<void> _clearAuthData() async {
    // TODO: Implement clearing secure storage
  }
}

// Greenhouse state provider
@riverpod
class GreenhouseNotifier extends _$GreenhouseNotifier {
  @override
  GreenhouseState build() {
    return const GreenhouseState();
  }

  // Load greenhouses
  Future<void> loadGreenhouses() async {
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));
      
      final greenhouses = _generateMockGreenhouses();
      
      state = state.copyWith(
        isLoading: false,
        greenhouses: greenhouses,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  // Select greenhouse
  void selectGreenhouse(Greenhouse greenhouse) {
    state = state.copyWith(selectedGreenhouse: greenhouse);
  }

  // Update greenhouse
  void updateGreenhouse(Greenhouse greenhouse) {
    final index = state.greenhouses.indexWhere((g) => g.id == greenhouse.id);
    if (index != -1) {
      final updatedGreenhouses = List<Greenhouse>.from(state.greenhouses);
      updatedGreenhouses[index] = greenhouse;
      state = state.copyWith(greenhouses: updatedGreenhouses);
    }
  }

  // Add greenhouse
  void addGreenhouse(Greenhouse greenhouse) {
    state = state.copyWith(
      greenhouses: [...state.greenhouses, greenhouse],
    );
  }

  // Remove greenhouse
  void removeGreenhouse(String id) {
    state = state.copyWith(
      greenhouses: state.greenhouses.where((g) => g.id != id).toList(),
    );
  }

  // Generate mock data
  List<Greenhouse> _generateMockGreenhouses() {
    return [
      Greenhouse(
        id: '1',
        name: 'Greenhouse A',
        location: 'North Field',
        status: GreenhouseStatus.active,
        temperature: 24.5,
        humidity: 65.0,
        lightLevel: 850.0,
        soilMoisture: 45.0,
        sensors: _generateMockSensors('1'),
        lastUpdated: DateTime.now(),
        description: 'Main production greenhouse',
      ),
      Greenhouse(
        id: '2',
        name: 'Greenhouse B',
        location: 'South Field',
        status: GreenhouseStatus.active,
        temperature: 22.8,
        humidity: 70.0,
        lightLevel: 720.0,
        soilMoisture: 52.0,
        sensors: _generateMockSensors('2'),
        lastUpdated: DateTime.now().subtract(const Duration(minutes: 5)),
        description: 'Research and development greenhouse',
      ),
      Greenhouse(
        id: '3',
        name: 'Greenhouse C',
        location: 'East Field',
        status: GreenhouseStatus.maintenance,
        temperature: 18.2,
        humidity: 55.0,
        lightLevel: 0.0,
        soilMoisture: 38.0,
        sensors: _generateMockSensors('3'),
        lastUpdated: DateTime.now().subtract(const Duration(hours: 2)),
        description: 'Under maintenance',
      ),
    ];
  }

  List<Sensor> _generateMockSensors(String greenhouseId) {
    return [
      Sensor(
        id: '${greenhouseId}_temp_1',
        name: 'Temperature Sensor 1',
        type: SensorType.temperature,
        value: 24.5,
        unit: '°C',
        isActive: true,
        lastReading: DateTime.now(),
        location: 'Zone A',
      ),
      Sensor(
        id: '${greenhouseId}_humidity_1',
        name: 'Humidity Sensor 1',
        type: SensorType.humidity,
        value: 65.0,
        unit: '%',
        isActive: true,
        lastReading: DateTime.now(),
        location: 'Zone A',
      ),
      Sensor(
        id: '${greenhouseId}_light_1',
        name: 'Light Sensor 1',
        type: SensorType.light,
        value: 850.0,
        unit: 'lux',
        isActive: true,
        lastReading: DateTime.now(),
        location: 'Zone A',
      ),
      Sensor(
        id: '${greenhouseId}_soil_1',
        name: 'Soil Moisture Sensor 1',
        type: SensorType.soilMoisture,
        value: 45.0,
        unit: '%',
        isActive: true,
        lastReading: DateTime.now(),
        location: 'Zone A',
      ),
    ];
  }
}

// Theme state provider
@riverpod
class ThemeNotifier extends _$ThemeNotifier {
  @override
  ThemeState build() {
    return const ThemeState();
  }

  // Set theme mode
  void setThemeMode(ThemeMode mode) {
    state = state.copyWith(
      themeMode: mode,
      isDarkMode: mode == ThemeMode.dark || 
                 (mode == ThemeMode.system && _isSystemDarkMode()),
    );
  }

  // Toggle dark mode
  void toggleDarkMode() {
    final newMode = state.isDarkMode ? ThemeMode.light : ThemeMode.dark;
    setThemeMode(newMode);
  }

  // Set primary color
  void setPrimaryColor(String color) {
    state = state.copyWith(primaryColor: color);
  }

  // Set accent color
  void setAccentColor(String color) {
    state = state.copyWith(accentColor: color);
  }

  // Check if system is in dark mode
  bool _isSystemDarkMode() {
    // TODO: Implement system theme detection
    return false;
  }
}

// Notification state provider
@riverpod
class NotificationNotifier extends _$NotificationNotifier {
  @override
  NotificationState build() {
    return const NotificationState();
  }

  // Add notification
  void addNotification(AppNotification notification) {
    state = state.copyWith(
      notifications: [notification, ...state.notifications],
      unreadCount: state.unreadCount + 1,
    );
  }

  // Mark notification as read
  void markAsRead(String notificationId) {
    final updatedNotifications = state.notifications.map((notification) {
      if (notification.id == notificationId && !notification.isRead) {
        return notification.copyWith(isRead: true);
      }
      return notification;
    }).toList();

    final unreadCount = updatedNotifications.where((n) => !n.isRead).length;

    state = state.copyWith(
      notifications: updatedNotifications,
      unreadCount: unreadCount,
    );
  }

  // Mark all as read
  void markAllAsRead() {
    final updatedNotifications = state.notifications.map(
      (notification) => notification.copyWith(isRead: true),
    ).toList();

    state = state.copyWith(
      notifications: updatedNotifications,
      unreadCount: 0,
    );
  }

  // Remove notification
  void removeNotification(String notificationId) {
    final notification = state.notifications.firstWhere(
      (n) => n.id == notificationId,
      orElse: () => throw Exception('Notification not found'),
    );

    state = state.copyWith(
      notifications: state.notifications.where((n) => n.id != notificationId).toList(),
      unreadCount: state.unreadCount - (notification.isRead ? 0 : 1),
    );
  }

  // Toggle push notifications
  void togglePushNotifications() {
    state = state.copyWith(
      pushNotificationsEnabled: !state.pushNotificationsEnabled,
    );
  }

  // Toggle email notifications
  void toggleEmailNotifications() {
    state = state.copyWith(
      emailNotificationsEnabled: !state.emailNotificationsEnabled,
    );
  }

  // Clear all notifications
  void clearAllNotifications() {
    state = state.copyWith(
      notifications: [],
      unreadCount: 0,
    );
  }
}
/*
// Provider for accessing the main app state
final appStateProvider = StateNotifierProvider<AppStateNotifier, AppState>((ref) {
  return AppStateNotifier();
});

// Provider for accessing auth state
final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier();
});

// Provider for accessing greenhouse state
final greenhouseProvider = StateNotifierProvider<GreenhouseNotifier, GreenhouseState>((ref) {
  return GreenhouseNotifier();
});

// Provider for accessing theme state
final themeProvider = StateNotifierProvider<ThemeNotifier, ThemeState>((ref) {
  return ThemeNotifier();
});

// Provider for accessing notification state
final notificationProvider = StateNotifierProvider<NotificationNotifier, NotificationState>((ref) {
  return NotificationNotifier();
}); */