import 'dart:convert';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../utils/logger.dart';

// User roles for role-based access control
enum UserRole {
  admin,
  manager,
  operator,
  viewer,
}

// Authentication state
enum AuthState {
  initial,
  loading,
  authenticated,
  unauthenticated,
  error,
}

// User model with role information
class AuthUser {
  final String uid;
  final String email;
  final String? displayName;
  final String? photoURL;
  final UserRole role;
  final bool emailVerified;
  final DateTime createdAt;
  final DateTime lastLoginAt;
  final Map<String, dynamic> preferences;

  const AuthUser({
    required this.uid,
    required this.email,
    this.displayName,
    this.photoURL,
    required this.role,
    required this.emailVerified,
    required this.createdAt,
    required this.lastLoginAt,
    this.preferences = const {},
  });

  AuthUser copyWith({
    String? uid,
    String? email,
    String? displayName,
    String? photoURL,
    UserRole? role,
    bool? emailVerified,
    DateTime? createdAt,
    DateTime? lastLoginAt,
    Map<String, dynamic>? preferences,
  }) {
    return AuthUser(
      uid: uid ?? this.uid,
      email: email ?? this.email,
      displayName: displayName ?? this.displayName,
      photoURL: photoURL ?? this.photoURL,
      role: role ?? this.role,
      emailVerified: emailVerified ?? this.emailVerified,
      createdAt: createdAt ?? this.createdAt,
      lastLoginAt: lastLoginAt ?? this.lastLoginAt,
      preferences: preferences ?? this.preferences,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'uid': uid,
      'email': email,
      'displayName': displayName,
      'photoURL': photoURL,
      'role': role.index,
      'emailVerified': emailVerified,
      'createdAt': createdAt.toIso8601String(),
      'lastLoginAt': lastLoginAt.toIso8601String(),
      'preferences': preferences,
    };
  }

  factory AuthUser.fromJson(Map<String, dynamic> json) {
    return AuthUser(
      uid: json['uid'] as String,
      email: json['email'] as String,
      displayName: json['displayName'] as String?,
      photoURL: json['photoURL'] as String?,
      role: UserRole.values[json['role'] as int? ?? 3], // Default to viewer
      emailVerified: json['emailVerified'] as bool? ?? false,
      createdAt: DateTime.parse(json['createdAt'] as String),
      lastLoginAt: DateTime.parse(json['lastLoginAt'] as String),
      preferences: Map<String, dynamic>.from(json['preferences'] as Map? ?? {}),
    );
  }

  factory AuthUser.fromFirebaseUser(User user, {UserRole role = UserRole.viewer}) {
    return AuthUser(
      uid: user.uid,
      email: user.email ?? '',
      displayName: user.displayName,
      photoURL: user.photoURL,
      role: role,
      emailVerified: user.emailVerified,
      createdAt: user.metadata.creationTime ?? DateTime.now(),
      lastLoginAt: user.metadata.lastSignInTime ?? DateTime.now(),
    );
  }
}

// Authentication service
class AuthService {
  static const String _tokenKey = 'auth_token';
  static const String _userKey = 'auth_user';
  static const String _refreshTokenKey = 'refresh_token';
  static const String _autoLoginKey = 'auto_login';
  
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();
  
  AuthUser? _currentUser;
  AuthState _authState = AuthState.initial;
  String? _errorMessage;

  // Getters
  AuthUser? get currentUser => _currentUser;
  AuthState get authState => _authState;
  String? get errorMessage => _errorMessage;
  bool get isAuthenticated => _currentUser != null;
  bool get isAdmin => _currentUser?.role == UserRole.admin;
  bool get isManager => _currentUser?.role == UserRole.manager;
  bool get isOperator => _currentUser?.role == UserRole.operator;
  bool get isViewer => _currentUser?.role == UserRole.viewer;

  // Initialize authentication service
  Future<void> initialize() async {
    try {
      _authState = AuthState.loading;
      
      // Check for auto-login
      final autoLogin = await _getAutoLoginPreference();
      if (autoLogin) {
        await _attemptAutoLogin();
      } else {
        _authState = AuthState.unauthenticated;
      }
    } catch (e) {
      Logger.error('Auth initialization failed: $e');
      _authState = AuthState.error;
      _errorMessage = 'Failed to initialize authentication';
    }
  }

  // Email/Password Sign In
  Future<AuthUser?> signInWithEmailAndPassword(String email, String password) async {
    try {
      _authState = AuthState.loading;
      _errorMessage = null;

      // Validate email format
      if (!_isValidEmail(email)) {
        throw AuthException('Invalid email format');
      }

      // Validate password strength
      if (!_isValidPassword(password)) {
        throw AuthException('Password must be at least 8 characters long');
      }

      final userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (userCredential.user != null) {
        final authUser = await _createAuthUser(userCredential.user!);
        await _saveUserSession(authUser);
        _currentUser = authUser;
        _authState = AuthState.authenticated;
        
        Logger.info('User signed in successfully: ${authUser.email}');
        return authUser;
      }
      
      return null;
    } on FirebaseAuthException catch (e) {
      _handleAuthException(e);
      return null;
    } catch (e) {
      Logger.error('Sign in error: $e');
      _authState = AuthState.error;
      _errorMessage = 'An unexpected error occurred';
      return null;
    }
  }

  // Google Sign In
  Future<AuthUser?> signInWithGoogle() async {
    try {
      _authState = AuthState.loading;
      _errorMessage = null;

      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) {
        _authState = AuthState.unauthenticated;
        return null;
      }

      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final userCredential = await _auth.signInWithCredential(credential);
      
      if (userCredential.user != null) {
        final authUser = await _createAuthUser(userCredential.user!);
        await _saveUserSession(authUser);
        _currentUser = authUser;
        _authState = AuthState.authenticated;
        
        Logger.info('User signed in with Google: ${authUser.email}');
        return authUser;
      }
      
      return null;
    } on FirebaseAuthException catch (e) {
      _handleAuthException(e);
      return null;
    } catch (e) {
      Logger.error('Google sign in error: $e');
      _authState = AuthState.error;
      _errorMessage = 'Failed to sign in with Google';
      return null;
    }
  }

  // Email/Password Sign Up
  Future<AuthUser?> signUpWithEmailAndPassword(
    String email, 
    String password, 
    String displayName,
  ) async {
    try {
      _authState = AuthState.loading;
      _errorMessage = null;

      // Validate email format
      if (!_isValidEmail(email)) {
        throw AuthException('Invalid email format');
      }

      // Validate password strength
      if (!_isValidPassword(password)) {
        throw AuthException('Password must be at least 8 characters long');
      }

      // Validate display name
      if (displayName.trim().isEmpty) {
        throw AuthException('Display name is required');
      }

      final userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (userCredential.user != null) {
        // Update display name
        await userCredential.user!.updateDisplayName(displayName);
        
        // Send email verification
        await userCredential.user!.sendEmailVerification();
        
        final authUser = await _createAuthUser(userCredential.user!);
        await _saveUserSession(authUser);
        _currentUser = authUser;
        _authState = AuthState.authenticated;
        
        Logger.info('User signed up successfully: ${authUser.email}');
        return authUser;
      }
      
      return null;
    } on FirebaseAuthException catch (e) {
      _handleAuthException(e);
      return null;
    } catch (e) {
      Logger.error('Sign up error: $e');
      _authState = AuthState.error;
      _errorMessage = 'An unexpected error occurred';
      return null;
    }
  }

  // Sign Out
  // Sign Out
  Future<void> signOut() async {
    try {
      _authState = AuthState.loading;
      _errorMessage = null;

      // Sign out from Firebase
      await _auth.signOut();

      // Sign out from Google (if previously signed in with Google)
      if (await _googleSignIn.isSignedIn()) {
        await _googleSignIn.signOut();
        await _googleSignIn.disconnect();
      }

      // Clear secure storage
      await _clearUserSession();

      // Clear auto-login preference
      await setAutoLogin(false);

      // Reset state
      _currentUser = null;
      _authState = AuthState.unauthenticated;

      Logger.info('User signed out successfully');
    } catch (e, stackTrace) {
      Logger.error('Sign out error: $e', error: e, stackTrace: stackTrace);
      _authState = AuthState.error;
      _errorMessage = 'Failed to sign out. Please try again.';
      rethrow; // Important to rethrow to let callers handle the error
    }
  }


  Future<bool> setRememberMe(bool rememberMe) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return await prefs.setBool('rememberMe', rememberMe);
    } catch (e) {
      Logger.error('Failed to set rememberMe preference', error: e);
      return false;
    }
  }

  // Forgot Password
  Future<bool> sendPasswordResetEmail(String email) async {
    try {
      _errorMessage = null;

      if (!_isValidEmail(email)) {
        throw AuthException('Invalid email format');
      }

      await _auth.sendPasswordResetEmail(email: email);
      
      Logger.info('Password reset email sent to: $email');
      return true;
    } on FirebaseAuthException catch (e) {
      _handleAuthException(e);
      return false;
    } catch (e) {
      Logger.error('Password reset error: $e');
      _errorMessage = 'Failed to send password reset email';
      return false;
    }
  }

  // Update User Profile
  Future<AuthUser?> updateUserProfile({
    String? displayName,
    String? photoURL,
    Map<String, dynamic>? preferences,
  }) async {
    try {
      if (_currentUser == null) return null;

      final user = _auth.currentUser;
      if (user == null) return null;

      // Update Firebase user profile
      if (displayName != null) {
        await user.updateDisplayName(displayName);
      }
      if (photoURL != null) {
        await user.updatePhotoURL(photoURL);
      }

      // Update local user
      final updatedUser = _currentUser!.copyWith(
        displayName: displayName ?? _currentUser!.displayName,
        photoURL: photoURL ?? _currentUser!.photoURL,
        preferences: preferences ?? _currentUser!.preferences,
      );

      await _saveUserSession(updatedUser);
      _currentUser = updatedUser;
      
      Logger.info('User profile updated successfully');
      return updatedUser;
    } catch (e) {
      Logger.error('Profile update error: $e');
      _errorMessage = 'Failed to update profile';
      return null;
    }
  }

  // Change Password
  Future<bool> changePassword(String currentPassword, String newPassword) async {
    try {
      _errorMessage = null;

      if (!_isValidPassword(newPassword)) {
        throw AuthException('New password must be at least 8 characters long');
      }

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
      _handleAuthException(e);
      return false;
    } catch (e) {
      Logger.error('Password change error: $e');
      _errorMessage = 'Failed to change password';
      return false;
    }
  }

  // Delete Account
  Future<bool> deleteAccount(String password) async {
    try {
      _errorMessage = null;

      final user = _auth.currentUser;
      if (user == null) return false;

      // Re-authenticate user
      final credential = EmailAuthProvider.credential(
        email: user.email!,
        password: password,
      );
      await user.reauthenticateWithCredential(credential);

      // Delete user
      await user.delete();
      
      // Clear session
      await _clearUserSession();
      _currentUser = null;
      _authState = AuthState.unauthenticated;
      
      Logger.info('Account deleted successfully');
      return true;
    } on FirebaseAuthException catch (e) {
      _handleAuthException(e);
      return false;
    } catch (e) {
      Logger.error('Account deletion error: $e');
      _errorMessage = 'Failed to delete account';
      return false;
    }
  }

  // Set Auto Login Preference
  Future<void> setAutoLogin(bool enabled) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_autoLoginKey, enabled);
    } catch (e) {
      Logger.error('Failed to set auto login preference: $e');
    }
  }

  // Check if user has permission
  bool hasPermission(UserRole requiredRole) {
    if (_currentUser == null) return false;
    
    switch (requiredRole) {
      case UserRole.admin:
        return _currentUser!.role == UserRole.admin;
      case UserRole.manager:
        return _currentUser!.role == UserRole.admin || 
               _currentUser!.role == UserRole.manager;
      case UserRole.operator:
        return _currentUser!.role == UserRole.admin || 
               _currentUser!.role == UserRole.manager ||
               _currentUser!.role == UserRole.operator;
      case UserRole.viewer:
        return true; // All authenticated users can view
    }
  }

  // Private methods

  Future<void> _attemptAutoLogin() async {
    try {
      final user = _auth.currentUser;
      if (user != null) {
        final authUser = await _createAuthUser(user);
        _currentUser = authUser;
        _authState = AuthState.authenticated;
        Logger.info('Auto login successful: ${authUser.email}');
      } else {
        _authState = AuthState.unauthenticated;
      }
    } catch (e) {
      Logger.error('Auto login failed: $e');
      _authState = AuthState.unauthenticated;
    }
  }

  Future<AuthUser> _createAuthUser(User firebaseUser) async {
    // In a real app, you would fetch user role from your backend
    // For now, we'll assign roles based on email domain or other criteria
    UserRole role = _determineUserRole(firebaseUser.email ?? '');
    
    return AuthUser.fromFirebaseUser(firebaseUser, role: role);
  }

  UserRole _determineUserRole(String email) {
    // Simple role assignment logic - customize based on your needs
    if (email.contains('admin') || email.contains('@company.com')) {
      return UserRole.admin;
    } else if (email.contains('manager')) {
      return UserRole.manager;
    } else if (email.contains('operator')) {
      return UserRole.operator;
    } else {
      return UserRole.viewer;
    }
  }

  Future<void> _saveUserSession(AuthUser user) async {
    try {
      final userJson = json.encode(user.toJson());
      await _secureStorage.write(key: _userKey, value: userJson);
      
      // Save auto login preference
      await setAutoLogin(true);
    } catch (e) {
      Logger.error('Failed to save user session: $e');
    }
  }

  Future<void> _clearUserSession() async {
    try {
      await _secureStorage.delete(key: _userKey);
      await _secureStorage.delete(key: _tokenKey);
      await _secureStorage.delete(key: _refreshTokenKey);
    } catch (e) {
      Logger.error('Failed to clear user session: $e');
    }
  }

  Future<bool> _getAutoLoginPreference() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getBool(_autoLoginKey) ?? false;
    } catch (e) {
      Logger.error('Failed to get auto login preference: $e');
      return false;
    }
  }

  void _handleAuthException(FirebaseAuthException e) {
    _authState = AuthState.error;
    
    switch (e.code) {
      case 'user-not-found':
        _errorMessage = 'No user found with this email address';
        break;
      case 'wrong-password':
        _errorMessage = 'Incorrect password';
        break;
      case 'email-already-in-use':
        _errorMessage = 'An account with this email already exists';
        break;
      case 'weak-password':
        _errorMessage = 'Password is too weak';
        break;
      case 'invalid-email':
        _errorMessage = 'Invalid email address';
        break;
      case 'user-disabled':
        _errorMessage = 'This account has been disabled';
        break;
      case 'too-many-requests':
        _errorMessage = 'Too many failed attempts. Please try again later';
        break;
      case 'network-request-failed':
        _errorMessage = 'Network error. Please check your connection';
        break;
      default:
        _errorMessage = 'Authentication failed: ${e.message}';
    }
    
    Logger.error('Auth exception: ${e.code} - ${e.message}');
  }

  bool _isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }

  bool _isValidPassword(String password) {
    return password.length >= 8;
  }

  // Clear error message
  void clearError() {
    _errorMessage = null;
  }
}

// Custom Auth Exception
class AuthException implements Exception {
  final String message;
  AuthException(this.message);
  
  @override
  String toString() => message;
} 