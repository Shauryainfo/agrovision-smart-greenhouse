import 'dart:convert';
import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../config/app_config.dart';
import '../utils/logger.dart';
import '../../shared/models/user_profile_model.dart';
import 'auth_service.dart';
import 'cache_service.dart';

class UserProfileService {
  static final UserProfileService _instance = UserProfileService._internal();
  factory UserProfileService() => _instance;
  UserProfileService._internal();

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final AuthService _authService = AuthService();

  // Get current user profile
  Future<UserProfile?> getCurrentUserProfile() async {
    try {
      final user = _auth.currentUser;
      if (user == null) return null;

      final doc = await _firestore.collection('users').doc(user.uid).get();
      if (!doc.exists) return null;

      return UserProfile.fromJson(doc.data()!);
    } catch (e) {
      Logger.error('Error fetching user profile: $e');
      return null;
    }
  }

  // Update user profile
  Future<bool> updateUserProfile(UserProfile updatedProfile) async {
    try {
      final user = _auth.currentUser;
      if (user == null) return false;

      await _firestore.collection('users').doc(user.uid).update({
        'name': updatedProfile.name,
        'phone': updatedProfile.phone,
        'bio': updatedProfile.bio,
        'location': updatedProfile.location,
        'timezone': updatedProfile.timezone,
        'language': updatedProfile.language,
        'preferences': updatedProfile.preferences,
        'privacySettings': updatedProfile.privacySettings,
        'updatedAt': FieldValue.serverTimestamp(),
      });

      // Update Firebase Auth display name
      if (updatedProfile.name != user.displayName) {
        await user.updateDisplayName(updatedProfile.name);
      }

      Logger.info('User profile updated successfully');
      return true;
    } catch (e) {
      Logger.error('Error updating user profile: $e');
      return false;
    }
  }

  // Upload avatar
  Future<String?> uploadAvatar(File imageFile) async {
    try {
      final user = _auth.currentUser;
      if (user == null) return null;

      final fileName = 'avatars/${user.uid}_${DateTime.now().millisecondsSinceEpoch}.jpg';
      final ref = _storage.ref().child(fileName);

      // Upload file
      final uploadTask = ref.putFile(imageFile);
      final snapshot = await uploadTask;
      final downloadUrl = await snapshot.ref.getDownloadURL();

      // Update user profile with new avatar URL
      await _firestore.collection('users').doc(user.uid).update({
        'avatar': downloadUrl,
        'updatedAt': FieldValue.serverTimestamp(),
      });

      // Update Firebase Auth photo URL
      await user.updatePhotoURL(downloadUrl);

      Logger.info('Avatar uploaded successfully');
      return downloadUrl;
    } catch (e) {
      Logger.error('Error uploading avatar: $e');
      return null;
    }
  }

  // Delete avatar
  Future<bool> deleteAvatar() async {
    try {
      final user = _auth.currentUser;
      if (user == null) return false;

      // Remove avatar URL from Firestore
      await _firestore.collection('users').doc(user.uid).update({
        'avatar': null,
        'updatedAt': FieldValue.serverTimestamp(),
      });

      // Remove photo URL from Firebase Auth
      await user.updatePhotoURL(null);

      Logger.info('Avatar deleted successfully');
      return true;
    } catch (e) {
      Logger.error('Error deleting avatar: $e');
      return false;
    }
  }

  // Change password
  Future<bool> changePassword(String currentPassword, String newPassword) async {
    try {
      final user = _auth.currentUser;
      if (user == null) return false;

      // Re-authenticate user
      final credential = EmailAuthProvider.credential(
        email: user.email!,
        password: currentPassword,
      );
      await user.reauthenticateWithCredential(credential);

      // Update password
      await user.updatePassword(newPassword);

      Logger.info('Password changed successfully');
      return true;
    } on FirebaseAuthException catch (e) {
      Logger.error('Password change error: ${e.code} - ${e.message}');
      return false;
    } catch (e) {
      Logger.error('Error changing password: $e');
      return false;
    }
  }

  // Update privacy settings
  Future<bool> updatePrivacySettings(PrivacySettings privacySettings) async {
    try {
      final user = _auth.currentUser;
      if (user == null) return false;

      await _firestore.collection('users').doc(user.uid).update({
        'privacySettings': privacySettings.toJson(),
        'updatedAt': FieldValue.serverTimestamp(),
      });

      Logger.info('Privacy settings updated successfully');
      return true;
    } catch (e) {
      Logger.error('Error updating privacy settings: $e');
      return false;
    }
  }

  // Get privacy settings
  Future<PrivacySettings?> getPrivacySettings() async {
    try {
      final user = _auth.currentUser;
      if (user == null) return null;

      final doc = await _firestore.collection('users').doc(user.uid).get();
      if (!doc.exists) return null;

      final data = doc.data()!;
      final privacyData = data['privacySettings'] as Map<String, dynamic>?;
      
      if (privacyData != null) {
        return PrivacySettings.fromJson(privacyData);
      }

      return const PrivacySettings();
    } catch (e) {
      Logger.error('Error fetching privacy settings: $e');
      return null;
    }
  }

  // Verify email
  Future<bool> sendEmailVerification() async {
    try {
      final user = _auth.currentUser;
      if (user == null) return false;

      await user.sendEmailVerification();
      Logger.info('Email verification sent');
      return true;
    } catch (e) {
      Logger.error('Error sending email verification: $e');
      return false;
    }
  }

  // Verify phone number
  Future<bool> sendPhoneVerification(String phoneNumber) async {
    try {
      final user = _auth.currentUser;
      if (user == null) return false;

      // This would typically involve SMS verification
      // For now, we'll just update the phone number
      await _firestore.collection('users').doc(user.uid).update({
        'phone': phoneNumber,
        'phoneVerified': false,
        'updatedAt': FieldValue.serverTimestamp(),
      });

      Logger.info('Phone verification initiated');
      return true;
    } catch (e) {
      Logger.error('Error sending phone verification: $e');
      return false;
    }
  }

  // Enable/disable two-factor authentication
  Future<bool> toggleTwoFactorAuth(bool enabled, String method) async {
    try {
      final user = _auth.currentUser;
      if (user == null) return false;

      await _firestore.collection('users').doc(user.uid).update({
        'twoFactorEnabled': enabled,
        'twoFactorMethod': enabled ? method : null,
        'updatedAt': FieldValue.serverTimestamp(),
      });

      Logger.info('Two-factor authentication ${enabled ? 'enabled' : 'disabled'}');
      return true;
    } catch (e) {
      Logger.error('Error toggling two-factor auth: $e');
      return false;
    }
  }

  // Delete account
  Future<bool> deleteAccount(String password) async {
    try {
      final user = _auth.currentUser;
      if (user == null) return false;

      // Re-authenticate user
      final credential = EmailAuthProvider.credential(
        email: user.email!,
        password: password,
      );
      await user.reauthenticateWithCredential(credential);

      // Delete user document from Firestore
      await _firestore.collection('users').doc(user.uid).delete();

      // Delete user from Firebase Auth
      await user.delete();

      Logger.info('Account deleted successfully');
      return true;
    } on FirebaseAuthException catch (e) {
      Logger.error('Account deletion error: ${e.code} - ${e.message}');
      return false;
    } catch (e) {
      Logger.error('Error deleting account: $e');
      return false;
    }
  }

  // Get user activity
  Future<Map<String, dynamic>?> getUserActivity() async {
    try {
      final user = _auth.currentUser;
      if (user == null) return null;

      final doc = await _firestore.collection('users').doc(user.uid).get();
      if (!doc.exists) return null;

      final data = doc.data()!;
      return {
        'lastLogin': data['lastLogin'],
        'lastActivity': data['lastActivity'],
        'loginCount': data['loginCount'] ?? 0,
        'createdAt': data['createdAt'],
      };
    } catch (e) {
      Logger.error('Error fetching user activity: $e');
      return null;
    }
  }

  // Update user preferences
  Future<bool> updateUserPreferences(Map<String, dynamic> preferences) async {
    try {
      final user = _auth.currentUser;
      if (user == null) return false;

      await _firestore.collection('users').doc(user.uid).update({
        'preferences': preferences,
        'updatedAt': FieldValue.serverTimestamp(),
      });

      Logger.info('User preferences updated successfully');
      return true;
    } catch (e) {
      Logger.error('Error updating user preferences: $e');
      return false;
    }
  }

  // Get user preferences
  Future<Map<String, dynamic>?> getUserPreferences() async {
    try {
      final user = _auth.currentUser;
      if (user == null) return null;

      final doc = await _firestore.collection('users').doc(user.uid).get();
      if (!doc.exists) return null;

      return doc.data()!['preferences'] as Map<String, dynamic>?;
    } catch (e) {
      Logger.error('Error fetching user preferences: $e');
      return null;
    }
  }

  // Export user data
  Future<Map<String, dynamic>?> exportUserData() async {
    try {
      final user = _auth.currentUser;
      if (user == null) return null;

      final doc = await _firestore.collection('users').doc(user.uid).get();
      if (!doc.exists) return null;

      final data = doc.data()!;
      
      // Remove sensitive information
      data.remove('password');
      data.remove('refreshToken');
      
      return data;
    } catch (e) {
      Logger.error('Error exporting user data: $e');
      return null;
    }
  }

  // Check if user exists
  Future<bool> userExists(String email) async {
    try {
      final query = await _firestore
          .collection('users')
          .where('email', isEqualTo: email)
          .limit(1)
          .get();
      
      return query.docs.isNotEmpty;
    } catch (e) {
      Logger.error('Error checking if user exists: $e');
      return false;
    }
  }

  // Get user by ID (for admin purposes)
  Future<UserProfile?> getUserById(String userId) async {
    try {
      final doc = await _firestore.collection('users').doc(userId).get();
      if (!doc.exists) return null;

      return UserProfile.fromJson(doc.data()!);
    } catch (e) {
      Logger.error('Error fetching user by ID: $e');
      return null;
    }
  }

  // Search users (for admin purposes)
  Future<List<UserProfile>> searchUsers(String query) async {
    try {
      final querySnapshot = await _firestore
          .collection('users')
          .where('name', isGreaterThanOrEqualTo: query)
          .where('name', isLessThan: query + '\uf8ff')
          .limit(10)
          .get();

      return querySnapshot.docs
          .map((doc) => UserProfile.fromJson(doc.data()))
          .toList();
    } catch (e) {
      Logger.error('Error searching users: $e');
      return [];
    }
  }

  Future<bool> createUserProfile(UserProfile profile) async {
    try {
      await _firestore.collection('users').doc(profile.id).set(profile.toJson());
      Logger.info('User profile created successfully');
      return true;
    } catch (e) {
      Logger.error('Error creating user profile: $e');
      return false;
    }
  }


  final CacheService _cache = CacheService();

  Future<void> saveUserProfile(UserProfile profile) async {
    try {
      // Save to cache
      await _cache.setData(
        'current_user',
        profile.toJson(),
        expiration: Duration(days: 30),
      );

      // Save to preferences
      await _cache.setPreference('user_id', profile.id);
      await _cache.setPreference('user_email', profile.email);

      Logger.info('User profile saved successfully');
    } catch (e) {
      Logger.error('Failed to save user profile', error: e);
      rethrow;
    }
  }

  Future<UserProfile?> getCurrentUser() async {
    try {
      final userData = await _cache.getData<Map<String, dynamic>>('current_user');
      if (userData != null) {
        return UserProfile.fromJson(userData);
      }
      return null;
    } catch (e) {
      Logger.error('Failed to get user profile', error: e);
      return null;
    }
  }

  Future<void> clearUserData() async {
    try {
      await _cache.removeData('current_user');
      await _cache.removePreference('user_id');
      await _cache.removePreference('user_email');
      Logger.info('User data cleared');
    } catch (e) {
      Logger.error('Failed to clear user data', error: e);
    }
  }
} 