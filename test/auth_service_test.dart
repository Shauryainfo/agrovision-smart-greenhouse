import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:greenhouse_smartech_enterprise/core/services/auth_service.dart';
import 'auth_service_test.mocks.dart';

@GenerateMocks([FirebaseAuth, FirebaseFirestore, SharedPreferences])
void main() {
  group('AuthService Tests', () {
    late MockFirebaseAuth mockAuth;
    late MockFirebaseFirestore mockFirestore;
    late MockSharedPreferences mockPrefs;
    late AuthService authService;

    setUp(() {
      mockAuth = MockFirebaseAuth();
      mockFirestore = MockFirebaseFirestore();
      mockPrefs = MockSharedPreferences();
      authService = AuthService();
    });

    group('Email Validation', () {
      test('should validate correct email format', () {
        expect(authService._isValidEmail('test@example.com'), isTrue);
        expect(authService._isValidEmail('user.name@domain.co.uk'), isTrue);
        expect(authService._isValidEmail('test+tag@example.com'), isTrue);
      });

      test('should reject invalid email format', () {
        expect(authService._isValidEmail('invalid-email'), isFalse);
        expect(authService._isValidEmail('@example.com'), isFalse);
        expect(authService._isValidEmail('test@'), isFalse);
        expect(authService._isValidEmail(''), isFalse);
        expect(authService._isValidEmail(null), isFalse);
      });
    });

    group('Login Tests', () {
      test('should return error for invalid email format', () async {
        final result = await authService.login('invalid-email', 'password123');
        
        expect(result.success, isFalse);
        expect(result.error, equals('Invalid email format'));
      });

      test('should return error for short password', () async {
        final result = await authService.login('test@example.com', '123');
        
        expect(result.success, isFalse);
        expect(result.error, equals('Password must be at least 6 characters'));
      });

      test('should return error for empty password', () async {
        final result = await authService.login('test@example.com', '');
        
        expect(result.success, isFalse);
        expect(result.error, equals('Password must be at least 6 characters'));
      });

      test('should handle Firebase auth exception', () async {
        when(mockAuth.signInWithEmailAndPassword(
          email: 'test@example.com',
          password: 'password123',
        )).thenThrow(
          FirebaseAuthException(code: 'user-not-found'),
        );

        final result = await authService.login('test@example.com', 'password123');
        
        expect(result.success, isFalse);
        expect(result.error, equals('No user found with this email address'));
      });

      test('should handle wrong password exception', () async {
        when(mockAuth.signInWithEmailAndPassword(
          email: 'test@example.com',
          password: 'wrongpassword',
        )).thenThrow(
          FirebaseAuthException(code: 'wrong-password'),
        );

        final result = await authService.login('test@example.com', 'wrongpassword');
        
        expect(result.success, isFalse);
        expect(result.error, equals('Incorrect password'));
      });
    });

    group('Registration Tests', () {
      test('should return error for invalid email format', () async {
        final result = await authService.register('invalid-email', 'password123', 'Test User');
        
        expect(result.success, isFalse);
        expect(result.error, equals('Invalid email format'));
      });

      test('should return error for short password', () async {
        final result = await authService.register('test@example.com', '123', 'Test User');
        
        expect(result.success, isFalse);
        expect(result.error, equals('Password must be at least 6 characters'));
      });

      test('should return error for empty name', () async {
        final result = await authService.register('test@example.com', 'password123', '');
        
        expect(result.success, isFalse);
        expect(result.error, equals('Name is required'));
      });

      test('should return error for whitespace-only name', () async {
        final result = await authService.register('test@example.com', 'password123', '   ');
        
        expect(result.success, isFalse);
        expect(result.error, equals('Name is required'));
      });

      test('should handle email already in use exception', () async {
        when(mockAuth.createUserWithEmailAndPassword(
          email: 'existing@example.com',
          password: 'password123',
        )).thenThrow(
          FirebaseAuthException(code: 'email-already-in-use'),
        );

        final result = await authService.register('existing@example.com', 'password123', 'Test User');
        
        expect(result.success, isFalse);
        expect(result.error, equals('An account with this email already exists'));
      });
    });

    group('Password Reset Tests', () {
      test('should return error for invalid email format', () async {
        final result = await authService.resetPassword('invalid-email');
        
        expect(result.success, isFalse);
        expect(result.error, equals('Invalid email format'));
      });

      test('should handle Firebase auth exception', () async {
        when(mockAuth.sendPasswordResetEmail(email: 'nonexistent@example.com'))
            .thenThrow(FirebaseAuthException(code: 'user-not-found'));

        final result = await authService.resetPassword('nonexistent@example.com');
        
        expect(result.success, isFalse);
        expect(result.error, equals('No user found with this email address'));
      });
    });

    group('Error Message Mapping', () {
      test('should map Firebase auth error codes to user-friendly messages', () {
        expect(authService._getAuthErrorMessage('user-not-found'), 
               equals('No user found with this email address'));
        expect(authService._getAuthErrorMessage('wrong-password'), 
               equals('Incorrect password'));
        expect(authService._getAuthErrorMessage('email-already-in-use'), 
               equals('An account with this email already exists'));
        expect(authService._getAuthErrorMessage('weak-password'), 
               equals('Password is too weak'));
        expect(authService._getAuthErrorMessage('invalid-email'), 
               equals('Invalid email address'));
        expect(authService._getAuthErrorMessage('user-disabled'), 
               equals('This account has been disabled'));
        expect(authService._getAuthErrorMessage('too-many-requests'), 
               equals('Too many failed attempts. Please try again later'));
        expect(authService._getAuthErrorMessage('operation-not-allowed'), 
               equals('This operation is not allowed'));
        expect(authService._getAuthErrorMessage('network-request-failed'), 
               equals('Network error. Please check your connection'));
        expect(authService._getAuthErrorMessage('unknown-error'), 
               equals('Authentication failed. Please try again'));
      });
    });

    group('AuthResult Tests', () {
      test('should create success result', () {
        final user = MockUser();
        final result = AuthResult.success(user);
        
        expect(result.success, isTrue);
        expect(result.user, equals(user));
        expect(result.error, isNull);
        expect(result.message, isNull);
      });

      test('should create success result with message', () {
        final result = AuthResult.success(null, message: 'Operation completed');
        
        expect(result.success, isTrue);
        expect(result.user, isNull);
        expect(result.error, isNull);
        expect(result.message, equals('Operation completed'));
      });

      test('should create error result', () {
        final result = AuthResult.error('Something went wrong');
        
        expect(result.success, isFalse);
        expect(result.user, isNull);
        expect(result.error, equals('Something went wrong'));
        expect(result.message, isNull);
      });
    });
  });
} 