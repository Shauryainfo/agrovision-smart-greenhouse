

// Enhanced User Profile Model
class UserProfile {
  final String id;
  final String name;
  final String email;
  final String? phone;
  final String? avatar;
  final String role;
  final DateTime createdAt;
  final DateTime? lastLogin;
  final bool emailVerified;
  final bool phoneVerified;
  final String? bio;
  final String? location;
  final String? timezone;
  final String? language;
  final Map<String, dynamic>? preferences;
  final Map<String, dynamic>? privacySettings;
  final List<String>? permissions;
  final String status; // active, inactive, suspended
  final DateTime? lastActivity;
  final int loginCount;
  final String? twoFactorMethod; // none, sms, email, authenticator
  final bool twoFactorEnabled;

  const UserProfile({
    required this.id,
    required this.name,
    required this.email,
    this.phone,
    this.avatar,
    required this.role,
    required this.createdAt,
    this.lastLogin,
    this.emailVerified = false,
    this.phoneVerified = false,
    this.bio,
    this.location,
    this.timezone,
    this.language = 'en',
    this.preferences,
    this.privacySettings,
    this.permissions,
    this.status = 'active',
    this.lastActivity,
    this.loginCount = 0,
    this.twoFactorMethod,
    this.twoFactorEnabled = false,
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
    bool? emailVerified,
    bool? phoneVerified,
    String? bio,
    String? location,
    String? timezone,
    String? language,
    Map<String, dynamic>? preferences,
    Map<String, dynamic>? privacySettings,
    List<String>? permissions,
    String? status,
    DateTime? lastActivity,
    int? loginCount,
    String? twoFactorMethod,
    bool? twoFactorEnabled,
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
      emailVerified: emailVerified ?? this.emailVerified,
      phoneVerified: phoneVerified ?? this.phoneVerified,
      bio: bio ?? this.bio,
      location: location ?? this.location,
      timezone: timezone ?? this.timezone,
      language: language ?? this.language,
      preferences: preferences ?? this.preferences,
      privacySettings: privacySettings ?? this.privacySettings,
      permissions: permissions ?? this.permissions,
      status: status ?? this.status,
      lastActivity: lastActivity ?? this.lastActivity,
      loginCount: loginCount ?? this.loginCount,
      twoFactorMethod: twoFactorMethod ?? this.twoFactorMethod,
      twoFactorEnabled: twoFactorEnabled ?? this.twoFactorEnabled,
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
      'emailVerified': emailVerified,
      'phoneVerified': phoneVerified,
      'bio': bio,
      'location': location,
      'timezone': timezone,
      'language': language,
      'preferences': preferences,
      'privacySettings': privacySettings,
      'permissions': permissions,
      'status': status,
      'lastActivity': lastActivity?.toIso8601String(),
      'loginCount': loginCount,
      'twoFactorMethod': twoFactorMethod,
      'twoFactorEnabled': twoFactorEnabled,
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
      emailVerified: json['emailVerified'] as bool? ?? false,
      phoneVerified: json['phoneVerified'] as bool? ?? false,
      bio: json['bio'] as String?,
      location: json['location'] as String?,
      timezone: json['timezone'] as String?,
      language: json['language'] as String? ?? 'en',
      preferences: json['preferences'] as Map<String, dynamic>?,
      privacySettings: json['privacySettings'] as Map<String, dynamic>?,
      permissions: (json['permissions'] as List<dynamic>?)?.cast<String>(),
      status: json['status'] as String? ?? 'active',
      lastActivity: json['lastActivity'] != null 
          ? DateTime.parse(json['lastActivity'] as String) 
          : null,
      loginCount: json['loginCount'] as int? ?? 0,
      twoFactorMethod: json['twoFactorMethod'] as String?,
      twoFactorEnabled: json['twoFactorEnabled'] as bool? ?? false,
    );
  }

  // Helper methods
  bool get isActive => status == 'active';
  bool get isAdmin => role == 'admin';
  bool get isModerator => role == 'moderator';
  bool get hasVerifiedEmail => emailVerified;
  bool get hasVerifiedPhone => phoneVerified;
  bool get hasTwoFactor => twoFactorEnabled;
  
  String get displayName => name.isNotEmpty ? name : email.split('@').first;
  String get initials => name.isNotEmpty 
      ? name.split(' ').take(2).map((n) => n.isNotEmpty ? n[0] : '').join('').toUpperCase()
      : email[0].toUpperCase();
}

// User Profile State
class UserProfileState {
  final bool isLoading;
  final UserProfile? profile;
  final String? error;
  final bool isUpdating;
  final String? updateError;

  const UserProfileState({
    this.isLoading = false,
    this.profile,
    this.error,
    this.isUpdating = false,
    this.updateError,
  });

  UserProfileState copyWith({
    bool? isLoading,
    UserProfile? profile,
    String? error,
    bool? isUpdating,
    String? updateError,
  }) {
    return UserProfileState(
      isLoading: isLoading ?? this.isLoading,
      profile: profile ?? this.profile,
      error: error ?? this.error,
      isUpdating: isUpdating ?? this.isUpdating,
      updateError: updateError ?? this.updateError,
    );
  }
}

// Privacy Settings Model
class PrivacySettings {
  final bool profileVisible;
  final bool emailVisible;
  final bool phoneVisible;
  final bool locationVisible;
  final bool activityVisible;
  final bool allowNotifications;
  final bool allowAnalytics;
  final bool allowMarketing;

  const PrivacySettings({
    this.profileVisible = true,
    this.emailVisible = false,
    this.phoneVisible = false,
    this.locationVisible = false,
    this.activityVisible = true,
    this.allowNotifications = true,
    this.allowAnalytics = true,
    this.allowMarketing = false,
  });

  PrivacySettings copyWith({
    bool? profileVisible,
    bool? emailVisible,
    bool? phoneVisible,
    bool? locationVisible,
    bool? activityVisible,
    bool? allowNotifications,
    bool? allowAnalytics,
    bool? allowMarketing,
  }) {
    return PrivacySettings(
      profileVisible: profileVisible ?? this.profileVisible,
      emailVisible: emailVisible ?? this.emailVisible,
      phoneVisible: phoneVisible ?? this.phoneVisible,
      locationVisible: locationVisible ?? this.locationVisible,
      activityVisible: activityVisible ?? this.activityVisible,
      allowNotifications: allowNotifications ?? this.allowNotifications,
      allowAnalytics: allowAnalytics ?? this.allowAnalytics,
      allowMarketing: allowMarketing ?? this.allowMarketing,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'profileVisible': profileVisible,
      'emailVisible': emailVisible,
      'phoneVisible': phoneVisible,
      'locationVisible': locationVisible,
      'activityVisible': activityVisible,
      'allowNotifications': allowNotifications,
      'allowAnalytics': allowAnalytics,
      'allowMarketing': allowMarketing,
    };
  }

  factory PrivacySettings.fromJson(Map<String, dynamic> json) {
    return PrivacySettings(
      profileVisible: json['profileVisible'] as bool? ?? true,
      emailVisible: json['emailVisible'] as bool? ?? false,
      phoneVisible: json['phoneVisible'] as bool? ?? false,
      locationVisible: json['locationVisible'] as bool? ?? false,
      activityVisible: json['activityVisible'] as bool? ?? true,
      allowNotifications: json['allowNotifications'] as bool? ?? true,
      allowAnalytics: json['allowAnalytics'] as bool? ?? true,
      allowMarketing: json['allowMarketing'] as bool? ?? false,
    );
  }
} 