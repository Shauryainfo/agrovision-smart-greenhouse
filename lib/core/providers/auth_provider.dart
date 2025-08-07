import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/auth_service.dart';

// AuthServiceState enum - represents the high-level auth states
enum AuthServiceState {
  initial,
  authenticated,
  unauthenticated,
  error,
}

// AuthState class - holds all authentication state information
class AuthState {
  final AuthServiceState serviceState;
  final AuthUser? user;
  final String? error;
  final bool isLoading;
  final bool rememberMe;
  const AuthState({
    required this.serviceState,
    this.user,
    this.error,

    this.isLoading = false,
    this.rememberMe=false,
  });

  factory AuthState.loading() => const AuthState(
    serviceState: AuthServiceState.initial,
    isLoading: true,
  );

  factory AuthState.initial() => const AuthState(
    serviceState: AuthServiceState.initial,
  );
  factory AuthState.authenticated(AuthUser? user) {
    if (user == null) {
      return AuthState.error('User data is missing');
    }
    return AuthState(
      serviceState: AuthServiceState.authenticated,
      user: user,
    );
  }


  factory AuthState.unauthenticated() => const AuthState(
    serviceState: AuthServiceState.unauthenticated,
  );

  factory AuthState.error(String error) => AuthState(
    serviceState: AuthServiceState.error,
    error: error,
  );

  AuthState copyWith({
    AuthServiceState? serviceState,
    AuthUser? user,
    String? error,
    bool? isLoading,
    bool? rememberMe,
  }) {
    return AuthState(
      serviceState: serviceState ?? this.serviceState,
      user: user ?? this.user,
      error: error ?? this.error,
      isLoading: isLoading ?? this.isLoading,
      rememberMe: rememberMe ?? this.rememberMe,
    );
  }

  bool get isAuthenticated => serviceState == AuthServiceState.authenticated;
}

// AuthNotifier - manages authentication state and operations
class AuthNotifier extends StateNotifier<AuthState> {
  final AuthService _authService;

  AuthNotifier(this._authService) : super(AuthState.initial()) {
    _initialize();
  }

  Future<void> _initialize() async {
    try {
      state = state.copyWith(isLoading: true);
      await _authService.initialize();

      if (_authService.isAuthenticated && _authService.currentUser != null) {
        state = AuthState.authenticated(_authService.currentUser!);
      } else {
        state = AuthState.unauthenticated();
      }
    } catch (e) {
      state = AuthState.error('Failed to initialize authentication');
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  // Email/password authentication
  Future<AuthUser?> signInWithEmailAndPassword(String email, String password) async {
    try {
      state = state.copyWith(isLoading: true, error: null);
      final user = await _authService.signInWithEmailAndPassword(email, password);
      state = AuthState.authenticated(user);
      return user;
    } on FirebaseAuthException catch (e) {
      state = AuthState.error(e.message ?? 'Authentication failed');
      return null;
    } catch (e) {
      state = AuthState.error('Login failed. Please try again.');
      return null;
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  // Google authentication
  Future<AuthUser?> signInWithGoogle() async {
    try {
      state = state.copyWith(isLoading: true, error: null);
      final user = await _authService.signInWithGoogle();
      state = AuthState.authenticated(user);
      return user;
    } on FirebaseAuthException catch (e) {
      state = AuthState.error(e.message ?? 'Google sign-in failed');
      return null;
    } catch (e) {
      state = AuthState.error('Google sign-in failed. Please try again.');
      return null;
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  // User registration
  Future<AuthUser?> signUpWithEmailAndPassword(
      String email,
      String password,
      String displayName,
      ) async {
    try {
      state = state.copyWith(isLoading: true, error: null);

      // Call auth service
      final user = await _authService.signUpWithEmailAndPassword(
        email,
        password,
        displayName,
      );

      if (user != null) {
        // Update state with authenticated user
        state = AuthState.authenticated(user);
        return user;
      } else {
        state = AuthState.error('Registration failed. No user returned.');
        return null;
      }
    } on FirebaseAuthException catch (e) {
      final errorMessage = _getSignUpErrorMessage(e);
      state = AuthState.error(errorMessage);
      return null;
    } catch (e) {
      state = AuthState.error('Registration failed. Please try again.');
      return null;
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

// Helper method for Firebase error messages
  String _getSignUpErrorMessage(FirebaseAuthException e) {
    switch (e.code) {
      case 'email-already-in-use':
        return 'This email is already registered.';
      case 'invalid-email':
        return 'Please enter a valid email address.';
      case 'weak-password':
        return 'Password should be at least 8 characters.';
      case 'operation-not-allowed':
        return 'Email/password accounts are not enabled.';
      default:
        return 'Registration failed: ${e.message}';
    }
  }

  
  void forceUnauthenticated() {
    state = AuthState.unauthenticated(); // Reset to unauthenticated state
    _authService.clearError(); // Clear any auth service errors
  }

  // Sign out
  Future<void> signOut() async {
    try {
      state = state.copyWith(isLoading: true);
      await _authService.signOut();
      state = AuthState.unauthenticated();
    } catch (e) {
      state = AuthState.error('Failed to sign out. Please try again.');
      rethrow;
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  // Password reset
  Future<bool> sendPasswordResetEmail(String email) async {
    try {
      state = state.copyWith(isLoading: true);
      final result = await _authService.sendPasswordResetEmail(email);
      return result;
    } catch (e) {
      state = AuthState.error(e.toString());
      return false;
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  // User profile updates
  Future<AuthUser?> updateUserProfile({
    String? displayName,
    String? photoURL,
    Map<String, dynamic>? preferences,
  }) async {
    try {
      state = state.copyWith(isLoading: true);
      final user = await _authService.updateUserProfile(
        displayName: displayName,
        photoURL: photoURL,
        preferences: preferences,
      );
      state = AuthState.authenticated(user);
      return user;
    } catch (e) {
      state = AuthState.error(e.toString());
      return null;
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  // Account management
  Future<bool> changePassword(String currentPassword, String newPassword) async {
    try {
      state = state.copyWith(isLoading: true);
      final result = await _authService.changePassword(currentPassword, newPassword);
      return result;
    } catch (e) {
      state = AuthState.error(e.toString());
      return false;
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  Future<bool> setAutoLogin(bool rememberMe) async {
    try {
      state = state.copyWith(isLoading: true);
      final success = await _authService.setRememberMe(rememberMe);
      state = state.copyWith(
        rememberMe: rememberMe,
        isLoading: false,
      );
      return success;
    } catch (e) {
      state = state.copyWith(isLoading: false);
      rethrow; // or return false depending on your error handling strategy
    }
  }
  Future<bool> deleteAccount(String password) async {
    try {
      state = state.copyWith(isLoading: true);
      final result = await _authService.deleteAccount(password);
      if (result) {
        state = AuthState.unauthenticated();
      }
      return result;
    } catch (e) {
      state = AuthState.error(e.toString());
      return false;
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  // Helper methods
  void clearError() {
    state = state.copyWith(error: null);
  }

  AuthUser? get currentUser => state.user;
  String? get errorMessage => state.error;
  bool get isAuthenticated => state.isAuthenticated;
  bool get isAdmin => _authService.isAdmin;
  bool get isManager => _authService.isManager;
  bool get isOperator => _authService.isOperator;
  bool get isViewer => _authService.isViewer;

  bool hasPermission(UserRole requiredRole) {
    return _authService.hasPermission(requiredRole);
  }
}

// Provider definitions
final authServiceProvider = Provider<AuthService>((ref) {
  return AuthService();
});

final authNotifierProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  final authService = ref.watch(authServiceProvider);
  return AuthNotifier(authService);
});

// Derived providers
final currentUserProvider = Provider<AuthUser?>((ref) {
  return ref.watch(authNotifierProvider).user;
});

final authErrorProvider = Provider<String?>((ref) {
  return ref.watch(authNotifierProvider).error;
});

final authLoadingProvider = Provider<bool>((ref) {
  return ref.watch(authNotifierProvider).isLoading;
});

final isAuthenticatedProvider = Provider<bool>((ref) {
  return ref.watch(authNotifierProvider).isAuthenticated;
});

final userRoleProvider = Provider<UserRole?>((ref) {
  return ref.watch(currentUserProvider)?.role;
});

// Role-based providers
final isAdminProvider = Provider<bool>((ref) {
  return ref.watch(authNotifierProvider.notifier).isAdmin;
});

final isManagerProvider = Provider<bool>((ref) {
  return ref.watch(authNotifierProvider.notifier).isManager;
});

final isOperatorProvider = Provider<bool>((ref) {
  return ref.watch(authNotifierProvider.notifier).isOperator;
});

final isViewerProvider = Provider<bool>((ref) {
  return ref.watch(authNotifierProvider.notifier).isViewer;
});

// Permission provider
final hasPermissionProvider = Provider.family<bool, UserRole>((ref, requiredRole) {
  return ref.watch(authNotifierProvider.notifier).hasPermission(requiredRole);
});