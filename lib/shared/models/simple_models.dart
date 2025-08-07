// Simple model classes without code generation

// User model
class User {
  final String id;
  final String email;
  final String name;
  final String role;
  final String? avatar;
  final DateTime createdAt;
  final DateTime lastLoginAt;
  final bool isActive;
  final Map<String, dynamic>? preferences;

  const User({
    required this.id,
    required this.email,
    required this.name,
    required this.role,
    this.avatar,
    required this.createdAt,
    required this.lastLoginAt,
    required this.isActive,
    this.preferences,
  });

  User copyWith({
    String? id,
    String? email,
    String? name,
    String? role,
    String? avatar,
    DateTime? createdAt,
    DateTime? lastLoginAt,
    bool? isActive,
    Map<String, dynamic>? preferences,
  }) {
    return User(
      id: id ?? this.id,
      email: email ?? this.email,
      name: name ?? this.name,
      role: role ?? this.role,
      avatar: avatar ?? this.avatar,
      createdAt: createdAt ?? this.createdAt,
      lastLoginAt: lastLoginAt ?? this.lastLoginAt,
      isActive: isActive ?? this.isActive,
      preferences: preferences ?? this.preferences,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'name': name,
      'role': role,
      'avatar': avatar,
      'createdAt': createdAt.toIso8601String(),
      'lastLoginAt': lastLoginAt.toIso8601String(),
      'isActive': isActive,
      'preferences': preferences,
    };
  }

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as String,
      email: json['email'] as String,
      name: json['name'] as String,
      role: json['role'] as String,
      avatar: json['avatar'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      lastLoginAt: DateTime.parse(json['lastLoginAt'] as String),
      isActive: json['isActive'] as bool,
      preferences: json['preferences'] as Map<String, dynamic>?,
    );
  }
}

// Auth state model
class AuthState {
  final bool isLoading;
  final bool isAuthenticated;
  final User? user;
  final String? error;
  final String? token;

  const AuthState({
    this.isLoading = false,
    this.isAuthenticated = false,
    this.user,
    this.error,
    this.token,
  });

  AuthState copyWith({
    bool? isLoading,
    bool? isAuthenticated,
    User? user,
    String? error,
    String? token,
  }) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      user: user ?? this.user,
      error: error ?? this.error,
      token: token ?? this.token,
    );
  }
}

// Sensor model
class Sensor {
  final String id;
  final String name;
  final SensorType type;
  final double value;
  final String unit;
  final bool isActive;
  final DateTime lastReading;
  final String? location;

  const Sensor({
    required this.id,
    required this.name,
    required this.type,
    required this.value,
    required this.unit,
    required this.isActive,
    required this.lastReading,
    this.location,
  });

  Sensor copyWith({
    String? id,
    String? name,
    SensorType? type,
    double? value,
    String? unit,
    bool? isActive,
    DateTime? lastReading,
    String? location,
  }) {
    return Sensor(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      value: value ?? this.value,
      unit: unit ?? this.unit,
      isActive: isActive ?? this.isActive,
      lastReading: lastReading ?? this.lastReading,
      location: location ?? this.location,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'type': type.name,
      'value': value,
      'unit': unit,
      'isActive': isActive,
      'lastReading': lastReading.toIso8601String(),
      'location': location,
    };
  }

  factory Sensor.fromJson(Map<String, dynamic> json) {
    return Sensor(
      id: json['id'] as String,
      name: json['name'] as String,
      type: SensorType.values.firstWhere((e) => e.name == json['type']),
      value: (json['value'] as num).toDouble(),
      unit: json['unit'] as String,
      isActive: json['isActive'] as bool,
      lastReading: DateTime.parse(json['lastReading'] as String),
      location: json['location'] as String?,
    );
  }
}

// Greenhouse model
class Greenhouse {
  final String id;
  final String name;
  final String location;
  final GreenhouseStatus status;
  final double temperature;
  final double humidity;
  final double lightLevel;
  final double soilMoisture;
  final List<Sensor> sensors;
  final DateTime lastUpdated;
  final String? description;
  final Map<String, dynamic>? settings;

  const Greenhouse({
    required this.id,
    required this.name,
    required this.location,
    required this.status,
    required this.temperature,
    required this.humidity,
    required this.lightLevel,
    required this.soilMoisture,
    required this.sensors,
    required this.lastUpdated,
    this.description,
    this.settings,
  });

  Greenhouse copyWith({
    String? id,
    String? name,
    String? location,
    GreenhouseStatus? status,
    double? temperature,
    double? humidity,
    double? lightLevel,
    double? soilMoisture,
    List<Sensor>? sensors,
    DateTime? lastUpdated,
    String? description,
    Map<String, dynamic>? settings,
  }) {
    return Greenhouse(
      id: id ?? this.id,
      name: name ?? this.name,
      location: location ?? this.location,
      status: status ?? this.status,
      temperature: temperature ?? this.temperature,
      humidity: humidity ?? this.humidity,
      lightLevel: lightLevel ?? this.lightLevel,
      soilMoisture: soilMoisture ?? this.soilMoisture,
      sensors: sensors ?? this.sensors,
      lastUpdated: lastUpdated ?? this.lastUpdated,
      description: description ?? this.description,
      settings: settings ?? this.settings,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'location': location,
      'status': status.name,
      'temperature': temperature,
      'humidity': humidity,
      'lightLevel': lightLevel,
      'soilMoisture': soilMoisture,
      'sensors': sensors.map((s) => s.toJson()).toList(),
      'lastUpdated': lastUpdated.toIso8601String(),
      'description': description,
      'settings': settings,
    };
  }

  factory Greenhouse.fromJson(Map<String, dynamic> json) {
    return Greenhouse(
      id: json['id'] as String,
      name: json['name'] as String,
      location: json['location'] as String,
      status: GreenhouseStatus.values.firstWhere((e) => e.name == json['status']),
      temperature: (json['temperature'] as num).toDouble(),
      humidity: (json['humidity'] as num).toDouble(),
      lightLevel: (json['lightLevel'] as num).toDouble(),
      soilMoisture: (json['soilMoisture'] as num).toDouble(),
      sensors: (json['sensors'] as List).map((s) => Sensor.fromJson(s)).toList(),
      lastUpdated: DateTime.parse(json['lastUpdated'] as String),
      description: json['description'] as String?,
      settings: json['settings'] as Map<String, dynamic>?,
    );
  }
}

// Greenhouse state model
class GreenhouseState {
  final List<Greenhouse> greenhouses;
  final bool isLoading;
  final String? error;
  final Greenhouse? selectedGreenhouse;

  const GreenhouseState({
    this.greenhouses = const [],
    this.isLoading = false,
    this.error,
    this.selectedGreenhouse,
  });

  GreenhouseState copyWith({
    List<Greenhouse>? greenhouses,
    bool? isLoading,
    String? error,
    Greenhouse? selectedGreenhouse,
  }) {
    return GreenhouseState(
      greenhouses: greenhouses ?? this.greenhouses,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      selectedGreenhouse: selectedGreenhouse ?? this.selectedGreenhouse,
    );
  }
}

// Theme state model
class ThemeState {
  final AppThemeMode themeMode;
  final bool isDarkMode;
  final String? primaryColor;
  final String? accentColor;

  const ThemeState({
    this.themeMode = AppThemeMode.system,
    this.isDarkMode = false,
    this.primaryColor,
    this.accentColor,
  });

  ThemeState copyWith({
    AppThemeMode? themeMode,
    bool? isDarkMode,
    String? primaryColor,
    String? accentColor,
  }) {
    return ThemeState(
      themeMode: themeMode ?? this.themeMode,
      isDarkMode: isDarkMode ?? this.isDarkMode,
      primaryColor: primaryColor ?? this.primaryColor,
      accentColor: accentColor ?? this.accentColor,
    );
  }
}

// Notification model
class AppNotification {
  final String id;
  final String title;
  final String message;
  final NotificationType type;
  final DateTime timestamp;
  final bool isRead;
  final Map<String, dynamic>? data;

  const AppNotification({
    required this.id,
    required this.title,
    required this.message,
    required this.type,
    required this.timestamp,
    this.isRead = false,
    this.data,
  });

  AppNotification copyWith({
    String? id,
    String? title,
    String? message,
    NotificationType? type,
    DateTime? timestamp,
    bool? isRead,
    Map<String, dynamic>? data,
  }) {
    return AppNotification(
      id: id ?? this.id,
      title: title ?? this.title,
      message: message ?? this.message,
      type: type ?? this.type,
      timestamp: timestamp ?? this.timestamp,
      isRead: isRead ?? this.isRead,
      data: data ?? this.data,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'message': message,
      'type': type.name,
      'timestamp': timestamp.toIso8601String(),
      'isRead': isRead,
      'data': data,
    };
  }

  factory AppNotification.fromJson(Map<String, dynamic> json) {
    return AppNotification(
      id: json['id'] as String,
      title: json['title'] as String,
      message: json['message'] as String,
      type: NotificationType.values.firstWhere((e) => e.name == json['type']),
      timestamp: DateTime.parse(json['timestamp'] as String),
      isRead: json['isRead'] as bool? ?? false,
      data: json['data'] as Map<String, dynamic>?,
    );
  }
}

// Notification state model
class NotificationState {
  final List<AppNotification> notifications;
  final int unreadCount;
  final bool pushNotificationsEnabled;
  final bool emailNotificationsEnabled;

  const NotificationState({
    this.notifications = const [],
    this.unreadCount = 0,
    this.pushNotificationsEnabled = true,
    this.emailNotificationsEnabled = true,
  });

  NotificationState copyWith({
    List<AppNotification>? notifications,
    int? unreadCount,
    bool? pushNotificationsEnabled,
    bool? emailNotificationsEnabled,
  }) {
    return NotificationState(
      notifications: notifications ?? this.notifications,
      unreadCount: unreadCount ?? this.unreadCount,
      pushNotificationsEnabled: pushNotificationsEnabled ?? this.pushNotificationsEnabled,
      emailNotificationsEnabled: emailNotificationsEnabled ?? this.emailNotificationsEnabled,
    );
  }
}

// App state model
class AppState {
  final bool isInitialized;
  final bool isLoading;
  final String? error;
  final AuthState authState;
  final GreenhouseState greenhouseState;
  final ThemeState themeState;
  final NotificationState notificationState;

  const AppState({
    this.isInitialized = false,
    this.isLoading = false,
    this.error,
    required this.authState,
    required this.greenhouseState,
    required this.themeState,
    required this.notificationState,
  });

  AppState copyWith({
    bool? isInitialized,
    bool? isLoading,
    String? error,
    AuthState? authState,
    GreenhouseState? greenhouseState,
    ThemeState? themeState,
    NotificationState? notificationState,
  }) {
    return AppState(
      isInitialized: isInitialized ?? this.isInitialized,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      authState: authState ?? this.authState,
      greenhouseState: greenhouseState ?? this.greenhouseState,
      themeState: themeState ?? this.themeState,
      notificationState: notificationState ?? this.notificationState,
    );
  }

  factory AppState.initial() {
    return const AppState(
      authState: AuthState(),
      greenhouseState: GreenhouseState(),
      themeState: ThemeState(),
      notificationState: NotificationState(),
    );
  }
}

// Enums
enum GreenhouseStatus {
  active,
  maintenance,
  offline,
  error,
}

enum SensorType {
  temperature,
  humidity,
  light,
  soilMoisture,
  ph,
  co2,
}

enum NotificationType {
  info,
  warning,
  error,
  success,
  alert,
}

enum AppThemeMode {
  light,
  dark,
  system,
} 