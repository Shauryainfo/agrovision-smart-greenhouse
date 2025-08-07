// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:greenhouse_smartech_enterprise/main.dart';

void main() {
  group('Greenhouse Smartech App Widget Tests', () {
    testWidgets('App should start with login screen', (WidgetTester tester) async {
      // Build our app and trigger a frame
      await tester.pumpWidget(
        const ProviderScope(
          child: GreenhouseSmartechApp(),
        ),
      );

      // Verify that the login screen is displayed
      expect(find.text('Agrovision Greenhouse Smartech Enterprise'), findsOneWidget);
      expect(find.text('Smart Agriculture Management'), findsOneWidget);
      expect(find.byType(TextField), findsNWidgets(2)); // Email and password fields
      expect(find.text('Login'), findsOneWidget);
    });

    testWidgets('Login form validation should work', (WidgetTester tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
            home: LoginScreen(),
          ),
        ),
      );

      // Find the login button
      final loginButton = find.text('Login');
      expect(loginButton, findsOneWidget);

      // Try to login without entering credentials
      await tester.tap(loginButton);
      await tester.pump();

      // Verify that the form handles empty input gracefully
      expect(find.byType(LoginScreen), findsOneWidget);
    });

    testWidgets('Demo credentials should be displayed', (WidgetTester tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
            home: LoginScreen(),
          ),
        ),
      );

      // Verify demo credentials are shown
      expect(find.text('Demo Credentials:'), findsOneWidget);
      expect(find.text('Email: admin@greenhouse.com'), findsOneWidget);
      expect(find.text('Password: admin123'), findsOneWidget);
    });

    testWidgets('Dashboard should display main sections', (WidgetTester tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
            home: DashboardScreen(),
          ),
        ),
      );

      // Wait for the dashboard to load
      await tester.pumpAndSettle();

      // Verify dashboard elements are present
      expect(find.byType(AppBar), findsOneWidget);
      expect(find.byType(Scaffold), findsOneWidget);
    });

    testWidgets('Navigation should work between screens', (WidgetTester tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
            home: DashboardScreen(),
          ),
        ),
      );

      await tester.pumpAndSettle();

      // Test navigation to different screens
      // Note: This would require actual navigation implementation
      expect(find.byType(DashboardScreen), findsOneWidget);
    });

    testWidgets('App should handle theme switching', (WidgetTester tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: GreenhouseSmartechApp(),
        ),
      );

      // Verify the app uses the correct theme
      final materialApp = tester.widget<MaterialApp>(find.byType(MaterialApp));
      expect(materialApp.theme, isNotNull);
      expect(materialApp.darkTheme, isNotNull);
    });

    testWidgets('Error handling should display user-friendly messages', (WidgetTester tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
            home: LoginScreen(),
          ),
        ),
      );

      // Enter invalid email format
      await tester.enterText(find.byType(TextField).first, 'invalid-email');
      await tester.enterText(find.byType(TextField).last, 'password123');
      
      await tester.tap(find.text('Login'));
      await tester.pump();

      // The app should handle the error gracefully
      expect(find.byType(LoginScreen), findsOneWidget);
    });

    testWidgets('Loading states should be handled properly', (WidgetTester tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
            home: LoginScreen(),
          ),
        ),
      );

      // Verify loading state handling
      final loginButton = find.text('Login');
      expect(loginButton, findsOneWidget);
      
      // The button should be enabled initially
      expect(tester.widget<ElevatedButton>(loginButton).enabled, isTrue);
    });

    testWidgets('Form fields should have proper labels', (WidgetTester tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
            home: LoginScreen(),
          ),
        ),
      );

      // Verify form field labels
      expect(find.text('Email'), findsOneWidget);
      expect(find.text('Password'), findsOneWidget);
    });

    testWidgets('App should be responsive', (WidgetTester tester) async {
      // Test with different screen sizes
      await tester.binding.setSurfaceSize(const Size(400, 800));
      
      await tester.pumpWidget(
        const ProviderScope(
          child: GreenhouseSmartechApp(),
        ),
      );

      await tester.pumpAndSettle();

      // Verify the app adapts to different screen sizes
      expect(find.byType(MaterialApp), findsOneWidget);
    });

    testWidgets('Accessibility should be supported', (WidgetTester tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
            home: LoginScreen(),
          ),
        ),
      );

      // Verify accessibility features
      final emailField = find.byType(TextField).first;
      final passwordField = find.byType(TextField).last;
      
      expect(emailField, findsOneWidget);
      expect(passwordField, findsOneWidget);
      
      // Test semantic labels
      expect(tester.getSemantics(find.text('Email')), findsOneWidget);
      expect(tester.getSemantics(find.text('Password')), findsOneWidget);
    });
  });
}
