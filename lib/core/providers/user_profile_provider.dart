import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/user_profile_service.dart';
import '../../shared/models/user_profile_model.dart';
import '../utils/logger.dart';

// User Profile Service Provider
final userProfileServiceProvider = Provider<UserProfileService>((ref) {
  return UserProfileService();
});

// User Profile State Notifier
class UserProfileNotifier extends StateNotifier<UserProfileState> {
  final UserProfileService _userProfileService;

  UserProfileNotifier(this._userProfileService) : super(const UserProfileState());

  // Load user profile
  Future<void> loadUserProfile() async {
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      final profile = await _userProfileService.getCurrentUserProfile();
      if (profile != null) {
        state = state.copyWith(
          isLoading: false,
          profile: profile,
        );
        Logger.info('User profile loaded successfully');
      } else {
        state = state.copyWith(
          isLoading: false,
          error: 'Failed to load user profile',
        );
      }
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Error loading user profile: $e',
      );
      Logger.error('Error loading user profile: $e');
    }
  }

  // Update user profile
  Future<bool> updateUserProfile(UserProfile updatedProfile) async {
    state = state.copyWith(isUpdating: true, updateError: null);
    
    try {
      final success = await _userProfileService.updateUserProfile(updatedProfile);
      if (success) {
        state = state.copyWith(
          isUpdating: false,
          profile: updatedProfile,
        );
        Logger.info('User profile updated successfully');
        return true;
      } else {
        state = state.copyWith(
          isUpdating: false,
          updateError: 'Failed to update user profile',
        );
        return false;
      }
    } catch (e) {
      state = state.copyWith(
        isUpdating: false,
        updateError: 'Error updating user profile: $e',
      );
      Logger.error('Error updating user profile: $e');
      return false;
    }
  }

  // Update specific profile fields
  Future<bool> updateProfileField(String field, dynamic value) async {
    if (state.profile == null) return false;
    
    final updatedProfile = state.profile!.copyWith(
      name: field == 'name' ? value : state.profile!.name,
      phone: field == 'phone' ? value : state.profile!.phone,
      bio: field == 'bio' ? value : state.profile!.bio,
      location: field == 'location' ? value : state.profile!.location,
      timezone: field == 'timezone' ? value : state.profile!.timezone,
      language: field == 'language' ? value : state.profile!.language,
    );
    
    return await updateUserProfile(updatedProfile);
  }

  // Upload avatar
  Future<String?> uploadAvatar(dynamic imageFile) async {
    try {
      final avatarUrl = await _userProfileService.uploadAvatar(imageFile);
      if (avatarUrl != null && state.profile != null) {
        final updatedProfile = state.profile!.copyWith(avatar: avatarUrl);
        state = state.copyWith(profile: updatedProfile);
        Logger.info('Avatar uploaded successfully');
      }
      return avatarUrl;
    } catch (e) {
      Logger.error('Error uploading avatar: $e');
      return null;
    }
  }

  // Delete avatar
  Future<bool> deleteAvatar() async {
    try {
      final success = await _userProfileService.deleteAvatar();
      if (success && state.profile != null) {
        final updatedProfile = state.profile!.copyWith(avatar: null);
        state = state.copyWith(profile: updatedProfile);
        Logger.info('Avatar deleted successfully');
      }
      return success;
    } catch (e) {
      Logger.error('Error deleting avatar: $e');
      return false;
    }
  }

  // Change password
  Future<bool> changePassword(String currentPassword, String newPassword) async {
    try {
      final success = await _userProfileService.changePassword(currentPassword, newPassword);
      if (success) {
        Logger.info('Password changed successfully');
      }
      return success;
    } catch (e) {
      Logger.error('Error changing password: $e');
      return false;
    }
  }

  // Update privacy settings
  Future<bool> updatePrivacySettings(PrivacySettings privacySettings) async {
    try {
      final success = await _userProfileService.updatePrivacySettings(privacySettings);
      if (success && state.profile != null) {
        final updatedProfile = state.profile!.copyWith(
          privacySettings: privacySettings.toJson(),
        );
        state = state.copyWith(profile: updatedProfile);
        Logger.info('Privacy settings updated successfully');
      }
      return success;
    } catch (e) {
      Logger.error('Error updating privacy settings: $e');
      return false;
    }
  }

  // Get privacy settings
  Future<PrivacySettings?> getPrivacySettings() async {
    try {
      return await _userProfileService.getPrivacySettings();
    } catch (e) {
      Logger.error('Error getting privacy settings: $e');
      return null;
    }
  }

  // Send email verification
  Future<bool> sendEmailVerification() async {
    try {
      final success = await _userProfileService.sendEmailVerification();
      if (success) {
        Logger.info('Email verification sent');
      }
      return success;
    } catch (e) {
      Logger.error('Error sending email verification: $e');
      return false;
    }
  }

  // Send phone verification
  Future<bool> sendPhoneVerification(String phoneNumber) async {
    try {
      final success = await _userProfileService.sendPhoneVerification(phoneNumber);
      if (success) {
        Logger.info('Phone verification sent');
      }
      return success;
    } catch (e) {
      Logger.error('Error sending phone verification: $e');
      return false;
    }
  }

  // Toggle two-factor authentication
  Future<bool> toggleTwoFactorAuth(bool enabled, String method) async {
    try {
      final success = await _userProfileService.toggleTwoFactorAuth(enabled, method);
      if (success && state.profile != null) {
        final updatedProfile = state.profile!.copyWith(
          twoFactorEnabled: enabled,
          twoFactorMethod: enabled ? method : null,
        );
        state = state.copyWith(profile: updatedProfile);
        Logger.info('Two-factor authentication ${enabled ? 'enabled' : 'disabled'}');
      }
      return success;
    } catch (e) {
      Logger.error('Error toggling two-factor auth: $e');
      return false;
    }
  }

  // Delete account
  Future<bool> deleteAccount(String password) async {
    try {
      final success = await _userProfileService.deleteAccount(password);
      if (success) {
        state = const UserProfileState();
        Logger.info('Account deleted successfully');
      }
      return success;
    } catch (e) {
      Logger.error('Error deleting account: $e');
      return false;
    }
  }

  // Get user activity
  Future<Map<String, dynamic>?> getUserActivity() async {
    try {
      return await _userProfileService.getUserActivity();
    } catch (e) {
      Logger.error('Error getting user activity: $e');
      return null;
    }
  }

  // Update user preferences
  Future<bool> updateUserPreferences(Map<String, dynamic> preferences) async {
    try {
      final success = await _userProfileService.updateUserPreferences(preferences);
      if (success && state.profile != null) {
        final updatedProfile = state.profile!.copyWith(preferences: preferences);
        state = state.copyWith(profile: updatedProfile);
        Logger.info('User preferences updated successfully');
      }
      return success;
    } catch (e) {
      Logger.error('Error updating user preferences: $e');
      return false;
    }
  }

  // Get user preferences
  Future<Map<String, dynamic>?> getUserPreferences() async {
    try {
      return await _userProfileService.getUserPreferences();
    } catch (e) {
      Logger.error('Error getting user preferences: $e');
      return null;
    }
  }

  // Export user data
  Future<Map<String, dynamic>?> exportUserData() async {
    try {
      return await _userProfileService.exportUserData();
    } catch (e) {
      Logger.error('Error exporting user data: $e');
      return null;
    }
  }

  // Clear errors
  void clearError() {
    state = state.copyWith(error: null, updateError: null);
  }

  // Refresh profile
  Future<void> refreshProfile() async {
    await loadUserProfile();
  }

  Future<bool> createUserProfile(UserProfile profile) async {
    try {
      final success = await _userProfileService.createUserProfile(profile);
      if (success) {
        state = state.copyWith(profile: profile);
        Logger.info('User profile created and state updated');
      }
      return success;
    } catch (e) {
      Logger.error('Error creating user profile: $e');
      return false;
    }
  }
}

// User Profile Provider
final userProfileProvider = StateNotifierProvider<UserProfileNotifier, UserProfileState>((ref) {
  final userProfileService = ref.watch(userProfileServiceProvider);
  return UserProfileNotifier(userProfileService);
});

// Individual providers for easier access
final currentUserProfileProvider = Provider<UserProfile?>((ref) {
  return ref.watch(userProfileProvider).profile;
});

final userProfileLoadingProvider = Provider<bool>((ref) {
  return ref.watch(userProfileProvider).isLoading;
});

final userProfileUpdatingProvider = Provider<bool>((ref) {
  return ref.watch(userProfileProvider).isUpdating;
});

final userProfileErrorProvider = Provider<String?>((ref) {
  return ref.watch(userProfileProvider).error;
});

final userProfileUpdateErrorProvider = Provider<String?>((ref) {
  return ref.watch(userProfileProvider).updateError;
});

// Privacy Settings Provider
final privacySettingsProvider = FutureProvider<PrivacySettings?>((ref) async {
  final userProfileService = ref.watch(userProfileServiceProvider);
  return await userProfileService.getPrivacySettings();
});

// User Activity Provider
final userActivityProvider = FutureProvider<Map<String, dynamic>?>((ref) async {
  final userProfileService = ref.watch(userProfileServiceProvider);
  return await userProfileService.getUserActivity();
});

// User Preferences Provider
final userPreferencesProvider = FutureProvider<Map<String, dynamic>?>((ref) async {
  final userProfileService = ref.watch(userProfileServiceProvider);
  return await userProfileService.getUserPreferences();
}); 