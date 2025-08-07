import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'shared/widgets/login_screen.dart';
import 'dart:async';
import 'core/services/user_profile_service.dart';
import 'core/config/app_config.dart';
import 'core/utils/logger.dart';
import 'core/providers/simple_app_provider.dart' as simple;
import 'core/providers/weather_provider.dart';
import 'core/providers/settings_provider.dart';
import 'core/providers/greenhouse_provider.dart' as gh;
import 'core/providers/analytics_provider.dart';
import 'core/providers/historical_analytics_provider.dart';
import 'core/services/historical_data_service.dart';
import 'core/providers/ai_assistant_provider.dart';
import 'core/providers/dashboard_provider.dart';
import 'core/providers/theme_provider.dart';
import 'core/providers/auth_provider.dart';
//import 'core/services/auth_service.dart';
import 'shared/models/greenhouse_model.dart';
import 'shared/models/analytics_model.dart';
import 'shared/models/ai_assistant_model.dart';
import 'shared/models/user_profile_model.dart';
import 'shared/widgets/greenhouse_card.dart';
import 'shared/widgets/greenhouse_details_screen.dart';
import 'shared/widgets/edit_profile_screen.dart';
import 'shared/widgets/change_password_screen.dart';
import 'shared/widgets/privacy_settings_screen.dart';
import 'shared/widgets/delete_account_screen.dart';
import 'shared/widgets/greenhouses_screen.dart';
import 'shared/widgets/analytics_chart.dart';
import 'shared/widgets/ai_assistant_widgets.dart';
import 'shared/widgets/theme_settings_screen.dart';
import 'shared/widgets/login_screen.dart';
import 'core/theme/app_theme.dart';
import 'firebase_options.dart';
import 'core/services/cache_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    // Initialize Firebase
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );

    // Initialize Logger
    Logger.init();

    // System Configuration
    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);

    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarColor: Colors.white,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
    );

    Logger.info('App initialization completed');

    runApp(
      ProviderScope(
        child: const GreenhouseSmartechApp(),
      ),
    );
  } catch (e, stackTrace) {
    Logger.error('App initialization failed', error: e, stackTrace: stackTrace);
    runApp(
      const MaterialApp(
        home: Scaffold(
          body: Center(
            child: Text('Initialization error. Please restart app.'),
          ),
        ),
      ),
    );
  }
}
class GreenhouseSmartechApp extends ConsumerWidget {
  const GreenhouseSmartechApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeState = ref.watch(themeProvider);
    final authState = ref.watch(authNotifierProvider);
    
    return MaterialApp(
      title: AppConfig.appName,
      debugShowCheckedModeBanner: AppConfig.enableDebugMode,
      
      // Theme configuration - Dynamic based on user preferences
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeState.currentThemeMode,
      
      // Home screen - Show login or dashboard based on auth state
      home: _buildHomeScreen(authState),
      
      // Routes
      routes: {
        '/login': (context) => const LoginScreen(),
        '/dashboard': (context) => const DashboardScreen(),
        '/greenhouses': (context) => const GreenhousesScreen(),
        '/analytics': (context) => const AnalyticsScreen(),
        '/ai-assistant': (context) => const AIAssistantScreen(),
        '/alerts': (context) => const AlertsScreen(),
        '/users': (context) => const UsersScreen(),
        '/settings': (context) => const SettingsScreen(),
      },
    );
  }

  // Build home screen based on authentication state
  Widget _buildHomeScreen(AuthState authState) {
    if (authState.isLoading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    switch (authState.serviceState) {
      case AuthServiceState.initial:
        return const Scaffold(
          body: Center(
            child: CircularProgressIndicator(),
          ),
        );
      case AuthServiceState.authenticated:
        return const DashboardScreen();
      case AuthServiceState.unauthenticated:
      case AuthServiceState.error:
        return const LoginScreen();
      default:
        return const LoginScreen();
    }
  }
}

  class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
  }

  class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _showRegistration = false;
  final _nameController = TextEditingController(); // For registration
  final _confirmPasswordController = TextEditingController(); // For registration
  bool _isLoading = false;
  @override
  void initState() {
    super.initState();
    // Clear any existing auth errors when screen loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(authNotifierProvider.notifier).clearError();
    });
  }

  Widget _buildHomeScreen(AuthState authState) {
    if (authState.isLoading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    switch (authState.serviceState) {
      case AuthServiceState.initial:
        return const Scaffold(
          body: Center(
            child: CircularProgressIndicator(),
          ),
        );
      case AuthServiceState.authenticated:
        return const DashboardScreen();
      case AuthServiceState.unauthenticated:
      case AuthServiceState.error:
        return const LoginScreen();
      default:
        return const LoginScreen();
    }
  }

  @override
  Widget build(BuildContext context) {
  final authState = ref.watch(authNotifierProvider);
  return Scaffold(
  resizeToAvoidBottomInset: true,
  body: SafeArea(
  child: SingleChildScrollView(
  padding: EdgeInsets.only(
  left: 24.0,
  right: 24.0,
  top: 24.0,
  bottom: MediaQuery.of(context).viewInsets.bottom + 24.0,
  ),
  child: Column(
  mainAxisAlignment: MainAxisAlignment.center,
  children: [
  // Logo
  const Icon(
  Icons.eco,
  size: 100,
  color: Color(0xFF2E7D32),
  ),
  const SizedBox(height: 24),
  // Title
  Text(
  AppConfig.appName,
  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
  fontWeight: FontWeight.bold,
  color: const Color(0xFF2E7D32),
  ),
  textAlign: TextAlign.center,
  ),
  const SizedBox(height: 8),
  Text(
  _showRegistration
  ? 'Create a new account'
      : 'Smart Agriculture Management',
  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
  color: Colors.grey[600],
  ),
  textAlign: TextAlign.center,
  ),
  const SizedBox(height: 48),

  // Registration fields (only shown when _showRegistration is true)
  if (_showRegistration) ...[
  TextField(
  controller: _nameController,
  decoration: const InputDecoration(
  labelText: 'Full Name',
  prefixIcon: Icon(Icons.person),
  border: OutlineInputBorder(),
  ),
  ),
  const SizedBox(height: 16),
  ],

  // Email Field
  TextField(
  controller: _emailController,
  decoration: const InputDecoration(
  labelText: 'Email',
  prefixIcon: Icon(Icons.email),
  border: OutlineInputBorder(),
  ),
  keyboardType: TextInputType.emailAddress,
  ),
  const SizedBox(height: 16),

  // Password Field
  TextField(
  controller: _passwordController,
  decoration: const InputDecoration(
  labelText: 'Password',
  prefixIcon: Icon(Icons.lock),
  border: OutlineInputBorder(),
  ),
  obscureText: true,
  ),
  const SizedBox(height: 16),

  // Confirm Password Field (for registration)
  if (_showRegistration) ...[
  TextField(
  controller: _confirmPasswordController,
  decoration: const InputDecoration(
  labelText: 'Confirm Password',
  prefixIcon: Icon(Icons.lock_outline),
  border: OutlineInputBorder(),
  ),
  obscureText: true,
  ),
  const SizedBox(height: 16),
  ],

  // Error message
  if (authState.error != null)
  Padding(
  padding: const EdgeInsets.only(bottom: 16),
  child: Text(
  authState.error!,
  style: const TextStyle(color: Colors.red),
  textAlign: TextAlign.center,
  ),
  ),

  // Login/Register Button
  SizedBox(
  width: double.infinity,
  child: ElevatedButton(
  onPressed: authState.isLoading ? null :
  _showRegistration ? _handleRegistration : _handleLogin,
  style: ElevatedButton.styleFrom(
  padding: const EdgeInsets.symmetric(vertical: 16),
  backgroundColor: const Color(0xFF2E7D32),
  foregroundColor: Colors.white,
  ),
  child: authState.isLoading
  ? const CircularProgressIndicator(color: Colors.white)
      : Text(_showRegistration ? 'Register' : 'Login'),
  ),
  ),
  const SizedBox(height: 16),

  // Toggle between Login and Register
  TextButton(
  onPressed: () {
  setState(() {
  _showRegistration = !_showRegistration;
  // Clear fields when toggling
  if (!_showRegistration) {
  _nameController.clear();
  _confirmPasswordController.clear();
  }
  // Clear any errors
  ref.read(authNotifierProvider.notifier).clearError();
  });
  },
  child: Text(
  _showRegistration
  ? 'Already have an account? Login'
      : 'Need an account? Register',
  style: TextStyle(
  color: const Color(0xFF2E7D32),
  fontWeight: FontWeight.bold,
  ),
  ),
  ),

  // Demo credentials (only shown in login mode)
  if (!_showRegistration) ...[
  const SizedBox(height: 16),
  Card(
  child: Padding(
  padding: const EdgeInsets.all(16),
  child: Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
  Text(
  'Demo Credentials:',
  style: Theme.of(context).textTheme.titleSmall,
  ),
  const SizedBox(height: 8),
  const Text('Email: admin@greenhouse.com'),
  const Text('Password: admin123'),
  ],
  ),
  ),
  ),
  ],
  ],
  ),
  ),
  ),
  );
  }

  Future<void> _handleLogin() async {
    try {
      // Read notifier before any await
      final authNotifier = ref.read(authNotifierProvider.notifier);

      // Call sign-in function
      await authNotifier.signInWithEmailAndPassword(
        _emailController.text.trim(),
        _passwordController.text,
      );

      // Check if widget is still in widget tree
      if (!mounted) return;

      final authState = ref.read(authNotifierProvider);

      if (authState.isAuthenticated) {
        Navigator.of(context).pushReplacementNamed('/dashboard');
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Login failed')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Login error: $e')),
        );
      }
    }
  }


  Future<void> _handleRegistration() async {
    try {
      if (mounted) setState(() => _isLoading = true);

      // 1. Register user
      UserCredential credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
        email: _emailController.text.trim(),
        password: _passwordController.text,
      );

      final uid = credential.user?.uid;

      if (uid == null) throw Exception('Failed to get user UID');

      // 2. Save extra data
      await FirebaseFirestore.instance.collection('users').doc(uid).set({
        'uid': uid,
        'email': _emailController.text.trim(),
        'name': _nameController.text.trim(),
        'createdAt': FieldValue.serverTimestamp(),
        'role': 'user',
      });

      // 3. Confirm it's written
      final snapshot = await FirebaseFirestore.instance.collection('users').doc(uid).get();

      if (!snapshot.exists) {
        throw Exception('User data not found after registration');
      }

      // 4. Navigate if safe
      if (mounted) {
        Navigator.pushReplacementNamed(context, '/home');
      }
    } on FirebaseAuthException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Firebase Error: ${e.message}')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Registration Error: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }


  String _translateFirebaseError(FirebaseAuthException e) {
    switch (e.code) {
      case 'email-already-in-use':
        return 'This email is already registered';
      case 'invalid-email':
        return 'Please enter a valid email address';
      case 'operation-not-allowed':
        return 'Email/password accounts are not enabled';
      case 'weak-password':
        return 'Password is too weak';
      case 'network-request-failed':
        return 'Network error occurred. Please try again';
      default:
        return 'Registration failed: ${e.message ?? 'Unknown error'}';
    }
  }


// Helper method for Firebase error messages
    String _getFirebaseAuthErrorMessage(FirebaseAuthException e) {
      switch (e.code) {
        case 'email-already-in-use':
          return 'This email is already registered';
        case 'invalid-email':
          return 'Please enter a valid email address';
        case 'operation-not-allowed':
          return 'Email/password accounts are not enabled';
        case 'weak-password':
          return 'Password is too weak';
        case 'network-request-failed':
          return 'Network error occurred. Please try again';
        default:
          return 'Registration failed: ${e.message ?? 'Unknown error'}';
      }
    }

  @override
  void dispose() {
  _emailController.dispose();
  _passwordController.dispose();
  _nameController.dispose();
  _confirmPasswordController.dispose();
  super.dispose();
  }
  }
//Dashboard Screen

class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> {
  @override
  void initState() {
    super.initState();
    _checkUserData();
    // Start real-time weather updates when dashboard is opened
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Initialize weather with automatic location retry
      _initializeWeatherWithLocation();
    });
  }

  Future<void> _checkUserData() async {
    final user = await UserProfileService().getCurrentUser();
    if (user == null && mounted) {
      Logger.warning('No user data found, redirecting to login');
      Navigator.of(context).pushReplacementNamed('/login');
    }
  }

  /// Initialize weather with automatic location retry
  Future<void> _initializeWeatherWithLocation() async {
    try {
      Logger.info('Initializing weather with location...');
      
      // First, try to load weather data (this will attempt to get location)
      await ref.read(weatherProvider.notifier).loadWeatherData();
      
      // Wait a moment and check if we have weather data
      await Future.delayed(const Duration(seconds: 3));
      final weatherState = ref.read(weatherProvider);
      
      // If no weather data loaded, try with default location
      if (weatherState.weatherData == null) {
        Logger.info('No weather data loaded, trying with default location...');
        await ref.read(weatherProvider.notifier).loadWeatherData(cityName: 'London,UK');
        
        // Wait again and check
        await Future.delayed(const Duration(seconds: 3));
        final updatedWeatherState = ref.read(weatherProvider);
        
        // If still no data, try with hardcoded coordinates
        if (updatedWeatherState.weatherData == null) {
          Logger.info('Still no weather data, trying with hardcoded coordinates...');
          await ref.read(weatherProvider.notifier).loadWeatherData(
            lat: 51.5074, // London coordinates
            lon: -0.1278,
          );
        }
      }
      
      // Start real-time updates only if we have weather data
      final finalWeatherState = ref.read(weatherProvider);
      if (finalWeatherState.weatherData != null) {
      ref.read(weatherProvider.notifier).startRealTimeUpdates();
        Logger.info('Real-time weather updates started');
      } else {
        Logger.warning('No weather data available, skipping real-time updates');
      }
      
      Logger.info('Weather initialization completed');
    } catch (e) {
      Logger.error('Error initializing weather with location: $e');
      
      // Final fallback - try to load with hardcoded location
      try {
        Logger.info('Attempting final fallback with hardcoded location...');
        await ref.read(weatherProvider.notifier).loadWeatherData(cityName: 'London,UK');
      } catch (fallbackError) {
        Logger.error('Final fallback also failed: $fallbackError');
      }
    }
  }

  @override
  void dispose() {
    // Stop real-time updates when leaving dashboard
    try {
      ref.read(weatherProvider.notifier).stopRealTimeUpdates();
    } catch (e) {
      // Ignore errors during dispose
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
          decoration: const BoxDecoration(
          gradient: AppTheme.subtleGradient,
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Modern App Bar
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppTheme.spacing20,
                  vertical: AppTheme.spacing16,
                ),
                decoration: BoxDecoration(
                  gradient: AppTheme.cardGradient,
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(AppTheme.radius24),
                    bottomRight: Radius.circular(AppTheme.radius24),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.04),
                      blurRadius: 20,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Dashboard',
                            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                              color: AppTheme.textPrimary,
                              fontFamily: AppTheme.fontFamily,
                              letterSpacing: -0.5,
                            ),
                          ),
                          const SizedBox(height: AppTheme.spacing4),
                          Consumer(
                            builder: (context, ref, child) {
                              final isRealTime = ref.watch(isDashboardRealTimeProvider);
                              return Row(
                                children: [
                                  AnimatedContainer(
                                    duration: AppTheme.fastAnimation,
                                    width: isRealTime ? 8 : 0,
                                    height: 8,
                                    decoration: BoxDecoration(
                                      gradient: isRealTime 
                                          ? AppTheme.successGradient 
                                          : null,
                                      color: isRealTime ? null : AppTheme.textTertiary,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  const SizedBox(width: AppTheme.spacing8),
                                  Text(
                                    isRealTime ? 'Live Updates' : 'Offline',
                                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                      color: AppTheme.textSecondary,
                                      fontWeight: FontWeight.w500,
                                      fontFamily: AppTheme.fontFamily,
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                    Consumer(
                      builder: (context, ref, child) {
                        final isRealTime = ref.watch(isDashboardRealTimeProvider);
                        return Container(
                          decoration: BoxDecoration(
                            gradient: isRealTime 
                                ? AppTheme.successGradient 
                                : AppTheme.primaryGradient,
                            borderRadius: BorderRadius.circular(AppTheme.radius12),
                          ),
                          child: IconButton(
                            icon: Icon(
                              isRealTime ? Icons.gps_fixed_rounded : Icons.refresh_rounded,
                              color: Colors.white,
                            ),
                            onPressed: () {
                              // Refresh greenhouse data
                              ref.read(gh.greenhouseProvider.notifier).loadGreenhouses();
                            },
                            tooltip: isRealTime ? 'Real-time updates active' : 'Refresh data',
                          ),
                        );
                      },
                    ),
                    // Notification and Profile buttons
                    Container(
                      decoration: BoxDecoration(
                        gradient: AppTheme.secondaryGradient,
                        borderRadius: BorderRadius.circular(AppTheme.radius12),
                      ),
                      child: IconButton(
                        icon: const Icon(
                          Icons.notifications_rounded,
                          color: Colors.white,
                        ),
            onPressed: () {},
          ),
                    ),
                    const SizedBox(width: AppTheme.spacing8),
                    Container(
                      decoration: BoxDecoration(
                        gradient: AppTheme.primaryGradient,
                        borderRadius: BorderRadius.circular(AppTheme.radius12),
                      ),
                      child: IconButton(
                        icon: const Icon(
                          Icons.account_circle_rounded,
                          color: Colors.white,
                        ),
            onPressed: () {},
                      ),
          ),
        ],
      ),
              ),
              // Main Content
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(AppTheme.spacing20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Welcome Card with Weather - Modern Gradient Design
            Container(
              decoration: BoxDecoration(
                gradient: AppTheme.cardGradient,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 20,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    // Weather Icon
                    Consumer(
                      builder: (context, ref, child) {
                        final currentWeather = ref.watch(currentWeatherProvider);
                        final weatherState = ref.watch(weatherProvider);
                        final weatherIcon = currentWeather?.icon ?? '01d';
                        
                        return Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            gradient: weatherState.isLoading 
                                ? AppTheme.secondaryGradient 
                                : AppTheme.primaryGradient,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Center(
                            child: weatherState.isLoading
                                ? const SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                    ),
                                  )
                                : Text(
                              _getWeatherEmoji(weatherIcon),
                              style: const TextStyle(fontSize: 24),
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Greeting
                          Text(
                            _getGreeting(),
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                          const SizedBox(height: 4),
                                                     // Weather Info
                           Consumer(
                             builder: (context, ref, child) {
                               final currentWeather = ref.watch(currentWeatherProvider);
                               final location = ref.watch(locationProvider);
                               final weatherState = ref.watch(weatherProvider);
                               final locationStatus = ref.watch(locationStatusProvider);
                               final realTimeStatus = ref.watch(realTimeStatusProvider);
                               
                               // Show loading state
                               if (weatherState.isLoading) {
                                 return Row(
                                   children: [
                                     const SizedBox(
                                       width: 16,
                                       height: 16,
                                       child: CircularProgressIndicator(
                                         strokeWidth: 2,
                                         valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
                                       ),
                                     ),
                                     const SizedBox(width: 8),
                                     Expanded(
                                       child: Text(
                                         'Loading weather...',
                                         style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                           color: Colors.grey[600],
                                         ),
                                       ),
                                     ),
                                     GestureDetector(
                                       onTap: () {
                                         ref.read(weatherProvider.notifier).loadWeatherData();
                                       },
                                       child: Container(
                                         padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                         decoration: BoxDecoration(
                                           gradient: AppTheme.primaryGradient,
                                           borderRadius: BorderRadius.circular(8),
                                         ),
                                         child: Text(
                                           'Retry',
                                           style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                             color: Colors.white,
                                             fontSize: 10,
                                             fontWeight: FontWeight.bold,
                                           ),
                                         ),
                                       ),
                                     ),
                                   ],
                                 );
                               }
                               
                               // Show error state
                               if (weatherState.error != null) {
                                 return Column(
                                   crossAxisAlignment: CrossAxisAlignment.start,
                                   children: [
                                     Text(
                                       'Weather unavailable',
                                       style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                         color: Colors.grey[600],
                                       ),
                                     ),
                                     Row(
                                       children: [
                                         Expanded(
                                           child: Text(
                                             weatherState.error!,
                                             style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                               color: Colors.red[600],
                                               fontSize: 10,
                                             ),
                                           ),
                                         ),
                                         GestureDetector(
                                           onTap: () {
                                             ref.read(weatherProvider.notifier).loadWeatherData();
                                           },
                                           child: Container(
                                             padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                             decoration: BoxDecoration(
                                               gradient: AppTheme.primaryGradient,
                                               borderRadius: BorderRadius.circular(8),
                                             ),
                                             child: Text(
                                               'Retry',
                                               style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                                 color: Colors.white,
                                                 fontSize: 10,
                                                 fontWeight: FontWeight.bold,
                                               ),
                                             ),
                                           ),
                                         ),
                                       ],
                                     ),
                                   ],
                                 );
                               }
                               
                               // Show weather data
                               if (currentWeather != null && location != null) {
                                 return Column(
                                   crossAxisAlignment: CrossAxisAlignment.start,
                                   children: [
                                     Row(
                                       children: [
                                         Text(
                                           '${currentWeather.temperature.round()}°C • ${currentWeather.description}',
                                           style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                             color: Colors.grey[600],
                                           ),
                                         ),
                                         if (realTimeStatus)
                                           Container(
                                             margin: const EdgeInsets.only(left: 8),
                                             padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                             decoration: BoxDecoration(
                                               gradient: AppTheme.successGradient,
                                               borderRadius: BorderRadius.circular(8),
                                             ),
                                             child: Text(
                                               'LIVE',
                                               style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                                 color: Colors.white,
                                                 fontWeight: FontWeight.bold,
                                               ),
                                             ),
                                           ),
                                       ],
                                     ),
                                     Text(
                                       location.name,
                                       style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                         color: Colors.grey[500],
                                       ),
                                     ),
                                     if (locationStatus['isEnabled'] == true)
                                       Text(
                                         '📍 GPS: ${locationStatus['isRecent'] == true ? 'Recent' : 'Cached'}',
                                         style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                           color: Colors.blue[600],
                                           fontSize: 10,
                                         ),
                                       ),
                                     if (locationStatus['coordinates'] != null)
                                       Text(
                                         '📍 ${locationStatus['coordinates']['latitude'].toStringAsFixed(4)}, ${locationStatus['coordinates']['longitude'].toStringAsFixed(4)}',
                                         style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                           color: Colors.green[600],
                                           fontSize: 10,
                                         ),
                                       ),
                                     if (locationStatus['error'] != null)
                                       Row(
                                         children: [
                                           Expanded(
                                             child: Text(
                                               '⚠️ ${locationStatus['error']}',
                                               style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                                 color: Colors.orange[600],
                                                 fontSize: 10,
                                               ),
                                             ),
                                           ),
                                           GestureDetector(
                                             onTap: () {
                                               ref.read(weatherProvider.notifier).clearLocationError();
                                               ref.read(weatherProvider.notifier).reinitializeLocationService();
                                             },
                                             child: Container(
                                               padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                               decoration: BoxDecoration(
                                                 gradient: AppTheme.primaryGradient,
                                                 borderRadius: BorderRadius.circular(8),
                                               ),
                                               child: Text(
                                                 'Retry',
                                                 style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                                   color: Colors.white,
                                                   fontSize: 10,
                                                   fontWeight: FontWeight.bold,
                                                 ),
                                               ),
                                             ),
                                           ),
                                         ],
                                       ),
                                   ],
                                 );
                               }
                               
                               // Show location error state
                               if (locationStatus['error'] != null) {
                                 return Column(
                                   crossAxisAlignment: CrossAxisAlignment.start,
                                   children: [
                                     Text(
                                       'Weather data unavailable',
                                       style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                         color: Colors.grey[600],
                                       ),
                                     ),
                                     Row(
                                       children: [
                                         Expanded(
                                           child: Text(
                                             'Location: ${locationStatus['error']}',
                                             style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                               color: Colors.red[600],
                                               fontSize: 10,
                                             ),
                                           ),
                                         ),
                                         GestureDetector(
                                           onTap: () {
                                             ref.read(weatherProvider.notifier).clearLocationError();
                                             ref.read(weatherProvider.notifier).reinitializeLocationService();
                                           },
                                           child: Container(
                                             padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                             decoration: BoxDecoration(
                                               gradient: AppTheme.primaryGradient,
                                               borderRadius: BorderRadius.circular(8),
                                             ),
                                             child: Text(
                                               'Retry',
                                               style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                                 color: Colors.white,
                                                 fontSize: 10,
                                                 fontWeight: FontWeight.bold,
                                               ),
                                             ),
                                           ),
                                         ),
                                       ],
                                     ),
                                   ],
                                 );
                               }
                               
                               // Fallback state
                               return Column(
                                 crossAxisAlignment: CrossAxisAlignment.start,
                                 children: [
                                   Text(
                                     'Weather data unavailable',
                                     style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                       color: Colors.grey[600],
                                     ),
                                   ),
                                   GestureDetector(
                                     onTap: () {
                                       ref.read(weatherProvider.notifier).loadWeatherData();
                                     },
                                     child: Container(
                                       padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                       decoration: BoxDecoration(
                                         gradient: AppTheme.primaryGradient,
                                         borderRadius: BorderRadius.circular(8),
                                       ),
                                       child: Text(
                                         'Load Weather',
                                         style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                           color: Colors.white,
                                           fontSize: 10,
                                           fontWeight: FontWeight.bold,
                                         ),
                                       ),
                                     ),
                                   ),
                                 ],
                               );
                             },
                           ),
                        ],
                      ),
                    ),
                                         // Refresh Button
                     Consumer(
                       builder: (context, ref, child) {
                         final weatherState = ref.watch(weatherProvider);
                         final realTimeStatus = ref.watch(realTimeStatusProvider);
                         return IconButton(
                           onPressed: weatherState.isLoading 
                             ? null 
                             : () {
                                 if (realTimeStatus) {
                                   // If real-time is enabled, restart it
                                   ref.read(weatherProvider.notifier).stopRealTimeUpdates();
                                   ref.read(weatherProvider.notifier).startRealTimeUpdates();
                                 } else {
                                   // Otherwise, just refresh once
                                   ref.read(weatherProvider.notifier).refreshWeatherData();
                                 }
                               },
                           icon: weatherState.isLoading
                             ? const SizedBox(
                                 width: 20,
                                 height: 20,
                                 child: CircularProgressIndicator(strokeWidth: 2),
                               )
                             : Icon(
                                 realTimeStatus ? Icons.gps_fixed : Icons.refresh,
                                 color: realTimeStatus ? Colors.green : null,
                               ),
                           tooltip: realTimeStatus ? 'Restart real-time updates' : 'Refresh weather',
                         );
                       },
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            
            // Real-time Stats Grid
            Consumer(
              builder: (context, ref, child) {
                final isRealTime = ref.watch(isDashboardRealTimeProvider);
                final activeGreenhouses = ref.watch(activeGreenhousesProvider);
                final totalSensors = ref.watch(totalSensorsProvider);
                final alertsToday = ref.watch(alertsTodayProvider);
                final averageTemperature = ref.watch(averageTemperatureProvider);
                
                return Column(
                  children: [
                    // Real-time indicator
                    if (isRealTime)
                      Container(
                        margin: const EdgeInsets.only(bottom: 8),
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          gradient: AppTheme.successGradient,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 8,
                              height: 8,
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'LIVE UPDATES',
                              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    const SizedBox(height: AppTheme.spacing20),
                    
                    // Statistics Grid
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
                      crossAxisSpacing: AppTheme.spacing16,
                      mainAxisSpacing: AppTheme.spacing16,
              children: [
                _buildStatCard(
                  context,
                  'Active Greenhouses',
                          activeGreenhouses.toString(),
                  Icons.eco,
                          AppTheme.successColor,
                          isRealTime: isRealTime,
                ),
                _buildStatCard(
                  context,
                  'Total Sensors',
                          totalSensors.toString(),
                  Icons.sensors,
                          AppTheme.infoColor,
                          isRealTime: isRealTime,
                ),
                _buildStatCard(
                  context,
                  'Alerts Today',
                          alertsToday.toString(),
                  Icons.warning,
                          AppTheme.warningColor,
                          isRealTime: isRealTime,
                ),
                _buildStatCard(
                  context,
                  'Avg Temperature',
                          '${averageTemperature.toStringAsFixed(1)}°C',
                  Icons.thermostat,
                          AppTheme.errorColor,
                          isRealTime: isRealTime,
                ),
              ],
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: 16),
            
            // Recent Activities
            Text(
              'Recent Activities',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            
            Card(
              child: Column(
                children: [
                  _buildActivityItem(
                    'Temperature alert in Greenhouse A',
                    '2 minutes ago',
                    Icons.warning,
                    Colors.orange,
                  ),
                  const Divider(),
                  _buildActivityItem(
                    'Irrigation system activated',
                    '15 minutes ago',
                    Icons.water_drop,
                    Colors.blue,
                  ),
                  const Divider(),
                  _buildActivityItem(
                    'New sensor data received',
                    '1 hour ago',
                    Icons.sensors,
                    Colors.green,
                  ),
                ],
              ),
            ),
          ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNavBar(context, 0),
    );

  Widget _buildStatCard(
    BuildContext context,
    String title,
    String value,
    IconData icon,
    Color color, {
    bool isRealTime = false,
  }) => Container(
        decoration: BoxDecoration(
          gradient: AppTheme.cardGradient,
          borderRadius: BorderRadius.circular(AppTheme.radius20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 20,
              offset: const Offset(0, 4),
            ),
          ],
        ),
      child: Padding(
          padding: const EdgeInsets.all(AppTheme.spacing20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
              Stack(
                alignment: Alignment.topRight,
                children: [
                  Container(
                    padding: const EdgeInsets.all(AppTheme.spacing12),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          color.withOpacity(0.1),
                          color.withOpacity(0.05),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(AppTheme.radius16),
                    ),
                    child: Icon(
                      icon,
                      size: 28,
                      color: color,
                    ),
                  ),
                  if (isRealTime)
                    Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        gradient: AppTheme.successGradient,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                        boxShadow: [
                          BoxShadow(
                            color: AppTheme.successColor.withOpacity(0.3),
                            blurRadius: 8,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                    ),
                ],
              ),
              const SizedBox(height: AppTheme.spacing16),
            Text(
              value,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                color: color,
                  fontFamily: AppTheme.fontFamily,
                  letterSpacing: -0.5,
              ),
                textAlign: TextAlign.center,
            ),
              const SizedBox(height: AppTheme.spacing4),
            Text(
              title,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  color: AppTheme.textSecondary,
                  fontWeight: FontWeight.w500,
                  fontFamily: AppTheme.fontFamily,
                ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );

  Widget _buildActivityItem(
    String title,
    String time,
    IconData icon,
    Color color,
  ) => ListTile(
      leading: CircleAvatar(
        backgroundColor: color.withOpacity(0.1),
        child: Icon(icon, color: color),
      ),
      title: Text(title),
      subtitle: Text(time),
      trailing: const Icon(Icons.chevron_right),
    );

  // Helper methods for weather integration
  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) {
      return 'Good Morning!';
    } else if (hour < 17) {
      return 'Good Afternoon!';
    } else {
      return 'Good Evening!';
    }
  }

  String _getWeatherEmoji(String iconCode) {
    switch (iconCode) {
      case '01d':
        return '☀️';
      case '01n':
        return '🌙';
      case '02d':
      case '02n':
        return '⛅';
      case '03d':
      case '03n':
        return '☁️';
      case '04d':
      case '04n':
        return '☁️';
      case '09d':
      case '09n':
        return '🌧️';
      case '10d':
        return '🌦️';
      case '10n':
        return '🌧️';
      case '11d':
      case '11n':
        return '⛈️';
      case '13d':
      case '13n':
        return '❄️';
      case '50d':
      case '50n':
        return '🌫️';
      default:
        return '🌤️';
    }
  }
}

// Use the new GreenhousesScreen from the widgets folder
class GreenhousesScreen extends ConsumerWidget {
  const GreenhousesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: const GreenhousesScreenWidget(),
      bottomNavigationBar: _buildBottomNavBar(context, 1), // Index 1 for Greenhouses tab
    );
  }
}

class AnalyticsScreen extends ConsumerStatefulWidget {
  const AnalyticsScreen({super.key});

  @override
  ConsumerState<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends ConsumerState<AnalyticsScreen> {
  String _selectedPeriod = '7d';
  String? _selectedGreenhouseId;

  @override
  void initState() {
    super.initState();
    // Load analytics data when screen initializes
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(analyticsProvider.notifier).loadAnalyticsData(
        period: _selectedPeriod,
        greenhouseId: _selectedGreenhouseId,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    
    final analyticsState = ref.watch(historicalAnalyticsProvider);
    final isLoading = analyticsState.isLoading;
    final error = analyticsState.error;
    final summary = analyticsState.summary;
    final charts = analyticsState.charts;
    final performanceMetrics = analyticsState.performanceMetrics;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Analytics'),
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () => _showFilterDialog(context),
          ),
          IconButton(
            icon: const Icon(Icons.download),
            onPressed: () => _exportData(context),
          ),
        ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : error != null
              ? _buildErrorWidget(error)
              : SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Period Selector
                      _buildPeriodSelector(),
                      
                      const SizedBox(height: 16),
                      
                      // Summary Cards
                      if (summary != null) _buildSummaryCards(summary),
                      
                      const SizedBox(height: 16),
                      
                      // Performance Metrics
                      _buildPerformanceMetrics(performanceMetrics),
                      
                      const SizedBox(height: 16),
                      
                      // Charts
                      _buildChartsSection(charts),
                      
                      const SizedBox(height: 16),
                      
                      // Historical Data
                      _buildHistoricalDataSection(),
                    ],
                  ),
                ),
      bottomNavigationBar: _buildBottomNavBar(context, 2),
    );
  }

  Widget _buildPeriodSelector() {
    final periods = [
      {'value': '1d', 'label': '24h'},
      {'value': '7d', 'label': '7d'},
      {'value': '30d', 'label': '30d'},
      {'value': '90d', 'label': '90d'},
    ];

    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            const Icon(Icons.calendar_today, size: 20),
            const SizedBox(width: 8),
            const Text('Period:', style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(width: 12),
            ...periods.map((period) => Expanded(
              child: GestureDetector(
                onTap: () {
                  setState(() => _selectedPeriod = period['value']!);
                  ref.read(historicalAnalyticsProvider.notifier).updateSelectedPeriod(period['value']!);
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  decoration: BoxDecoration(
                    color: _selectedPeriod == period['value']
                        ? Theme.of(context).colorScheme.primary.withOpacity(0.1)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: _selectedPeriod == period['value']
                          ? Theme.of(context).colorScheme.primary
                          : Colors.transparent,
                    ),
                  ),
                  child: Text(
                    period['label']!,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontWeight: _selectedPeriod == period['value']
                          ? FontWeight.bold
                          : FontWeight.normal,
                      color: _selectedPeriod == period['value']
                          ? Theme.of(context).colorScheme.primary
                          : null,
                    ),
                  ),
                ),
              ),
            )),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryCards(AnalyticsSummary summary) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Overview',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _buildSummaryCard(
                'Efficiency',
                '${summary.averageEfficiency.toStringAsFixed(1)}%',
                Icons.trending_up,
                Colors.green,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildSummaryCard(
                'Energy',
                '${summary.totalEnergyConsumption.toStringAsFixed(1)} kWh',
                Icons.electric_bolt,
                Colors.orange,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _buildSummaryCard(
                'Water',
                '${summary.totalWaterUsage.toStringAsFixed(1)} L',
                Icons.water_drop,
                Colors.blue,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildSummaryCard(
                'Yield',
                '${summary.totalYield.toStringAsFixed(1)}%',
                Icons.agriculture,
                Colors.purple,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSummaryCard(String title, String value, IconData icon, Color color) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(icon, color: color, size: 32),
            const SizedBox(height: 8),
            Text(
              value,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            Text(
              title,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Colors.grey.shade600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPerformanceMetrics(List<PerformanceMetrics> metrics) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Performance Metrics',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        ...metrics.map((metric) => _buildPerformanceCard(metric)),
      ],
    );
  }

  Widget _buildPerformanceCard(PerformanceMetrics metric) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    metric.greenhouseName,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: _getEfficiencyColor(metric.efficiencyScore).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: _getEfficiencyColor(metric.efficiencyScore).withOpacity(0.3),
                    ),
                  ),
                  child: Text(
                    '${metric.efficiencyScore.toStringAsFixed(1)}%',
                    style: TextStyle(
                      color: _getEfficiencyColor(metric.efficiencyScore),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _buildMetricItem('Energy', '${metric.energyEfficiency.toStringAsFixed(1)}%', Icons.electric_bolt),
                ),
                Expanded(
                  child: _buildMetricItem('Water', '${metric.waterEfficiency.toStringAsFixed(1)}%', Icons.water_drop),
                ),
                Expanded(
                  child: _buildMetricItem('Yield', '${metric.yieldEfficiency.toStringAsFixed(1)}%', Icons.agriculture),
                ),
                Expanded(
                  child: _buildMetricItem('Uptime', '${metric.uptimePercentage.toStringAsFixed(1)}%', Icons.schedule),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMetricItem(String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: Colors.grey.shade600, size: 20),
        const SizedBox(height: 4),
        Text(
          value,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: Colors.grey.shade600,
          ),
        ),
      ],
    );
  }

  Widget _buildChartsSection(List<ChartData> charts) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Data Visualization',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        ...charts.map((chart) => Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: AnalyticsChart(
            chartData: chart,
            height: 200,
            showGrid: true,
            showLegend: true,
          ),
        )),
      ],
    );
  }

  Widget _buildHistoricalDataSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Historical Data Analysis',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        Card(
          elevation: 4,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.history, color: Theme.of(context).colorScheme.primary),
                    const SizedBox(width: 8),
                    Text(
                      'Trend Analysis',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                _buildTrendItem('Temperature', '+2.3°C', TrendDirection.up, Colors.red),
                _buildTrendItem('Humidity', '-1.8%', TrendDirection.down, Colors.blue),
                _buildTrendItem('Energy Usage', '+5.2%', TrendDirection.up, Colors.orange),
                _buildTrendItem('Yield', '+3.1%', TrendDirection.up, Colors.green),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Card(
          elevation: 4,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.science, color: Theme.of(context).colorScheme.primary),
                    const SizedBox(width: 8),
                    Text(
                      'Historical Data Test',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () async {
                          try {
                            final historicalService = ref.read(historicalDataServiceProvider);
                            final weatherState = ref.read(weatherProvider);
                            final weatherData = weatherState.weatherData;
                            if (weatherData != null) {
                              await historicalService.storeWeatherData(weatherData, 'test');
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Weather data stored successfully!')),
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('No weather data available')),
                              );
                            }
                          } catch (e) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Error: $e')),
                            );
                          }
                        },
                        icon: const Icon(Icons.cloud_upload),
                        label: const Text('Store Weather'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () async {
                          try {
                            final historicalService = ref.read(historicalDataServiceProvider);
                            final greenhouses = ref.read(gh.greenhousesListProvider);
                            if (greenhouses.isNotEmpty) {
                              await historicalService.storeGreenhouseData(greenhouses.first);
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Greenhouse data stored successfully!')),
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('No greenhouse data available')),
                              );
                            }
                          } catch (e) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Error: $e')),
                            );
                          }
                        },
                        icon: const Icon(Icons.eco),
                        label: const Text('Store Greenhouse'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTrendItem(String label, String value, TrendDirection direction, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(child: Text(label)),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(width: 8),
          Icon(
            direction == TrendDirection.up ? Icons.trending_up : Icons.trending_down,
            color: color,
            size: 16,
          ),
        ],
      ),
    );
  }

  Widget _buildErrorWidget(String error) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, size: 64, color: Colors.red),
          const SizedBox(height: 16),
          Text(
            'Error loading analytics',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          Text(
            error,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Colors.grey,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () => ref.read(analyticsProvider.notifier).loadAnalyticsData(
              period: _selectedPeriod,
              greenhouseId: _selectedGreenhouseId,
            ),
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }

  Color _getEfficiencyColor(double efficiency) {
    if (efficiency >= 90) return Colors.green;
    if (efficiency >= 80) return Colors.orange;
    return Colors.red;
  }

  void _showFilterDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Filter Analytics'),
        content: const Text('Filter options will be implemented here.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Apply'),
          ),
        ],
      ),
    );
  }

  void _exportData(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Export Data'),
        content: const Text('Export functionality will be implemented here.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Export'),
          ),
        ],
      ),
    );
  }
}

class AIAssistantScreen extends ConsumerStatefulWidget {
  const AIAssistantScreen({super.key});

  @override
  ConsumerState<AIAssistantScreen> createState() => _AIAssistantScreenState();
}

class _AIAssistantScreenState extends ConsumerState<AIAssistantScreen> {
  String _selectedFilter = 'all';

  @override
  void initState() {
    super.initState();
    // Load AI Assistant data when screen initializes
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(aiAssistantProvider.notifier).loadAIAssistantData();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    
    final aiAssistantState = ref.watch(aiAssistantProvider);
    final isLoading = aiAssistantState.isLoading;
    final error = aiAssistantState.error;
    final cropAnalyses = aiAssistantState.cropAnalyses;
    final diseaseDetections = aiAssistantState.diseaseDetections;
    final yieldPredictions = aiAssistantState.yieldPredictions;
    final smartInsights = aiAssistantState.smartInsights;

    return Scaffold(
      appBar: AppBar(
        title: const Text('AI Assistant'),
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () => _showFilterDialog(context),
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => ref.read(aiAssistantProvider.notifier).loadAIAssistantData(),
          ),
        ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : error != null
              ? _buildErrorWidget(error)
              : SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Filter Tabs
                      _buildFilterTabs(),
                      
                      const SizedBox(height: 16),
                      
                      // Content based on selected filter
                      _buildContentByFilter(
                        cropAnalyses,
                        diseaseDetections,
                        yieldPredictions,
                        smartInsights,
                      ),
                    ],
                  ),
                ),
      bottomNavigationBar: _buildBottomNavBar(context, 3),
    );
  }

  Widget _buildFilterTabs() {
    final filters = <Map<String, dynamic>>[
      {'value': 'all', 'label': 'All', 'icon': Icons.dashboard},
      {'value': 'crop_analysis', 'label': 'Crop Analysis', 'icon': Icons.eco},
      {'value': 'disease_detection', 'label': 'Disease Detection', 'icon': Icons.bug_report},
      {'value': 'yield_prediction', 'label': 'Yield Prediction', 'icon': Icons.analytics},
      {'value': 'smart_insights', 'label': 'Smart Insights', 'icon': Icons.psychology},
    ];

    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Row(
          children: filters.map((filter) => Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() => _selectedFilter = filter['value'] as String);
                ref.read(aiAssistantProvider.notifier).updateFilter(filter['value'] as String);
              },
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  color: _selectedFilter == filter['value']
                      ? Theme.of(context).colorScheme.primary.withOpacity(0.1)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: _selectedFilter == filter['value']
                        ? Theme.of(context).colorScheme.primary
                        : Colors.transparent,
                  ),
                ),
                child: Column(
                  children: [
                    Icon(
                      filter['icon'] as IconData,
                      color: _selectedFilter == filter['value']
                          ? Theme.of(context).colorScheme.primary
                          : Colors.grey.shade600,
                      size: 20,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      filter['label'] as String,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: _selectedFilter == filter['value']
                            ? FontWeight.bold
                            : FontWeight.normal,
                        color: _selectedFilter == filter['value']
                            ? Theme.of(context).colorScheme.primary
                            : null,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          )).toList(),
        ),
      ),
    );
  }

  Widget _buildContentByFilter(
    List<CropAnalysis> cropAnalyses,
    List<DiseaseDetection> diseaseDetections,
    List<YieldPrediction> yieldPredictions,
    List<SmartInsight> smartInsights,
  ) {
    switch (_selectedFilter) {
      case 'crop_analysis':
        return _buildCropAnalysisSection(cropAnalyses);
      case 'disease_detection':
        return _buildDiseaseDetectionSection(diseaseDetections);
      case 'yield_prediction':
        return _buildYieldPredictionSection(yieldPredictions);
      case 'smart_insights':
        return _buildSmartInsightsSection(smartInsights);
      default:
        return _buildAllContent(
          cropAnalyses,
          diseaseDetections,
          yieldPredictions,
          smartInsights,
        );
    }
  }

  Widget _buildAllContent(
    List<CropAnalysis> cropAnalyses,
    List<DiseaseDetection> diseaseDetections,
    List<YieldPrediction> yieldPredictions,
    List<SmartInsight> smartInsights,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Smart Insights (Priority)
        if (smartInsights.isNotEmpty) ...[
          _buildSectionHeader('Smart Insights', Icons.psychology, Colors.purple),
          const SizedBox(height: 12),
          ...smartInsights.take(2).map((insight) => SmartInsightCard(
            insight: insight,
            onTap: () => _showInsightDetails(context, insight),
            onMarkAsRead: () => ref.read(aiAssistantProvider.notifier).markInsightAsRead(insight.id),
          )),
          const SizedBox(height: 16),
        ],

        // Disease Detection (High Priority)
        if (diseaseDetections.isNotEmpty) ...[
          _buildSectionHeader('Disease Detection', Icons.bug_report, Colors.red),
          const SizedBox(height: 12),
          ...diseaseDetections.map((detection) => DiseaseDetectionCard(
            detection: detection,
            onTap: () => _showDiseaseDetails(context, detection),
          )),
          const SizedBox(height: 16),
        ],

        // Crop Analysis
        if (cropAnalyses.isNotEmpty) ...[
          _buildSectionHeader('Crop Analysis', Icons.eco, Colors.green),
          const SizedBox(height: 12),
          ...cropAnalyses.map((analysis) => CropAnalysisCard(
            analysis: analysis,
            onTap: () => _showCropAnalysisDetails(context, analysis),
          )),
          const SizedBox(height: 16),
        ],

        // Yield Predictions
        if (yieldPredictions.isNotEmpty) ...[
          _buildSectionHeader('Yield Predictions', Icons.analytics, Colors.blue),
          const SizedBox(height: 12),
          ...yieldPredictions.map((prediction) => YieldPredictionCard(
            prediction: prediction,
            onTap: () => _showYieldPredictionDetails(context, prediction),
          )),
        ],
      ],
    );
  }

  Widget _buildCropAnalysisSection(List<CropAnalysis> cropAnalyses) {
    if (cropAnalyses.isEmpty) {
      return _buildEmptyState('No crop analysis data available', Icons.eco);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader('Crop Analysis', Icons.eco, Colors.green),
        const SizedBox(height: 12),
        ...cropAnalyses.map((analysis) => CropAnalysisCard(
          analysis: analysis,
          onTap: () => _showCropAnalysisDetails(context, analysis),
        )),
      ],
    );
  }

  Widget _buildDiseaseDetectionSection(List<DiseaseDetection> diseaseDetections) {
    if (diseaseDetections.isEmpty) {
      return _buildEmptyState('No disease detection data available', Icons.bug_report);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader('Disease Detection', Icons.bug_report, Colors.red),
        const SizedBox(height: 12),
        ...diseaseDetections.map((detection) => DiseaseDetectionCard(
          detection: detection,
          onTap: () => _showDiseaseDetails(context, detection),
        )),
      ],
    );
  }

  Widget _buildYieldPredictionSection(List<YieldPrediction> yieldPredictions) {
    if (yieldPredictions.isEmpty) {
      return _buildEmptyState('No yield prediction data available', Icons.analytics);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader('Yield Predictions', Icons.analytics, Colors.blue),
        const SizedBox(height: 12),
        ...yieldPredictions.map((prediction) => YieldPredictionCard(
          prediction: prediction,
          onTap: () => _showYieldPredictionDetails(context, prediction),
        )),
      ],
    );
  }

  Widget _buildSmartInsightsSection(List<SmartInsight> smartInsights) {
    if (smartInsights.isEmpty) {
      return _buildEmptyState('No smart insights available', Icons.psychology);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader('Smart Insights', Icons.psychology, Colors.purple),
        const SizedBox(height: 12),
        ...smartInsights.map((insight) => SmartInsightCard(
          insight: insight,
          onTap: () => _showInsightDetails(context, insight),
          onMarkAsRead: () => ref.read(aiAssistantProvider.notifier).markInsightAsRead(insight.id),
        )),
      ],
    );
  }

  Widget _buildSectionHeader(String title, IconData icon, Color color) {
    return Row(
      children: [
        Icon(icon, color: color, size: 24),
        const SizedBox(width: 8),
        Text(
          title,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildEmptyState(String message, IconData icon) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: 64,
            color: Colors.grey.shade400,
          ),
          const SizedBox(height: 16),
          Text(
            message,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorWidget(String error) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, size: 64, color: Colors.red),
          const SizedBox(height: 16),
          Text(
            'Error loading AI Assistant data',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          Text(
            error,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Colors.grey,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () => ref.read(aiAssistantProvider.notifier).loadAIAssistantData(),
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }

  void _showFilterDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Filter Options'),
        content: const Text('Advanced filter options will be implemented here.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Apply'),
          ),
        ],
      ),
    );
  }

  void _showCropAnalysisDetails(BuildContext context, CropAnalysis analysis) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('${analysis.cropName} Analysis'),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Greenhouse: ${analysis.greenhouseName}'),
              Text('Health Score: ${analysis.healthScore.toStringAsFixed(1)}%'),
              Text('Growth Rate: ${analysis.growthRate.toStringAsFixed(1)}%'),
              Text('Nutrient Level: ${analysis.nutrientLevel.toStringAsFixed(1)}%'),
              Text('Water Efficiency: ${analysis.waterEfficiency.toStringAsFixed(1)}%'),
              const SizedBox(height: 16),
              if (analysis.recommendations.isNotEmpty) ...[
                const Text('Recommendations:', style: TextStyle(fontWeight: FontWeight.bold)),
                ...analysis.recommendations.map((rec) => Text('• ${rec.title}')),
                const SizedBox(height: 16),
              ],
              if (analysis.issues.isNotEmpty) ...[
                const Text('Issues:', style: TextStyle(fontWeight: FontWeight.bold)),
                ...analysis.issues.map((issue) => Text('• ${issue.title}')),
              ],
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showDiseaseDetails(BuildContext context, DiseaseDetection detection) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('${detection.cropName} - Disease Detection'),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Disease: ${detection.detectedDiseases.first.name}'),
              Text('Scientific Name: ${detection.detectedDiseases.first.scientificName}'),
              Text('Confidence: ${detection.confidence.toStringAsFixed(1)}%'),
              Text('Severity: ${detection.detectedDiseases.first.severity.name.toUpperCase()}'),
              const SizedBox(height: 16),
              const Text('Symptoms:', style: TextStyle(fontWeight: FontWeight.bold)),
              ...detection.detectedDiseases.first.symptoms.map((symptom) => Text('• $symptom')),
              const SizedBox(height: 16),
              const Text('Treatments:', style: TextStyle(fontWeight: FontWeight.bold)),
              ...detection.detectedDiseases.first.treatments.map((treatment) => Text('• $treatment')),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showYieldPredictionDetails(BuildContext context, YieldPrediction prediction) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('${prediction.cropName} - Yield Prediction'),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Predicted Yield: ${prediction.predictedYield.toStringAsFixed(1)} kg'),
              Text('Confidence: ${prediction.confidence.toStringAsFixed(1)}%'),
              Text('Harvest Date: ${_formatDate(prediction.harvestDate)}'),
              Text('Trend: ${prediction.trend.name.toUpperCase()}'),
              const SizedBox(height: 16),
              const Text('Factors:', style: TextStyle(fontWeight: FontWeight.bold)),
              ...prediction.factors.map((factor) => Text('• ${factor.name}: ${factor.currentValue}${factor.unit}')),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showInsightDetails(BuildContext context, SmartInsight insight) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(insight.title),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(insight.description),
              const SizedBox(height: 16),
              Text('Confidence: ${insight.confidence.toStringAsFixed(1)}%'),
              Text('Type: ${insight.type.name.toUpperCase()}'),
              Text('Priority: ${insight.priority.name.toUpperCase()}'),
              const SizedBox(height: 16),
              if (insight.actions != null && insight.actions!.isNotEmpty) ...[
                const Text('Recommended Actions:', style: TextStyle(fontWeight: FontWeight.bold)),
                ...insight.actions!.map((action) => Text('• $action')),
              ],
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}

class AlertsScreen extends StatelessWidget {
  const AlertsScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
      appBar: AppBar(
        title: const Text('Alerts'),
        backgroundColor: const Color(0xFF2E7D32),
        foregroundColor: Colors.white,
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.warning, size: 100, color: Colors.orange),
            SizedBox(height: 16),
            Text('Alerts & Notifications', style: TextStyle(fontSize: 24)),
            SizedBox(height: 8),
            Text('Feature under development'),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavBar(context, 4),
    );
}

class UsersScreen extends StatelessWidget {
  const UsersScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
      appBar: AppBar(
        title: const Text('Users'),
        backgroundColor: const Color(0xFF2E7D32),
        foregroundColor: Colors.white,
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.people, size: 100, color: Colors.indigo),
            SizedBox(height: 16),
            Text('User Management', style: TextStyle(fontSize: 24)),
            SizedBox(height: 8),
            Text('Feature under development'),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavBar(context, 5),
    );
}

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  int _selectedIndex = -1; // Start with no selection to show welcome content
  bool _showSidebar = false; // Control sidebar visibility on mobile

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final settingsState = ref.watch(settingsProvider);
    final isLoading = ref.watch(settingsLoadingProvider);
    final error = ref.watch(settingsErrorProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: const Color(0xFF2E7D32),
        foregroundColor: Colors.white,
        leading: LayoutBuilder(
          builder: (context, constraints) {
            final isMobile = constraints.maxWidth < 600;
            return IconButton(
              icon: Icon(isMobile ? Icons.menu : Icons.arrow_back),
              onPressed: () {
                if (isMobile) {
                  // Toggle sidebar on mobile
                  setState(() {
                    _showSidebar = !_showSidebar;
                  });
                } else {
                  // Navigate back on desktop
                  Navigator.of(context).pushReplacementNamed('/');
                }
              },
              tooltip: isMobile ? 'Toggle Menu' : 'Back to Dashboard',
            );
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              // Refresh settings
              ref.read(settingsProvider.notifier).clearError();
            },
            tooltip: 'Refresh Settings',
          ),
          IconButton(
            icon: const Icon(Icons.check),
            onPressed: () {
              // Save and close settings
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Settings saved successfully!'),
                  backgroundColor: Color(0xFF2E7D32),
                  duration: Duration(seconds: 2),
                ),
              );
              // Navigate back to main screen
              Navigator.of(context).pushReplacementNamed('/');
            },
            tooltip: 'Save and Close',
          ),
        ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : error != null
              ? _buildErrorWidget(error)
              : LayoutBuilder(
                  builder: (context, constraints) {
                    final isMobile = constraints.maxWidth < 600;
                    
                    if (isMobile) {
                      // Mobile layout - sidebar overlay or hidden
                      return Stack(
                        children: [
                          // Main content
                          _buildSettingsContent(),
                          
                          // Backdrop (when sidebar is shown)
                          if (_showSidebar)
                            Positioned.fill(
                              child: GestureDetector(
                                onTap: () {
                                  setState(() {
                                    _showSidebar = false;
                                  });
                                },
                                child: Container(
                                  color: Colors.black.withOpacity(0.3),
                                ),
                              ),
                            ),
                          
                          // Sidebar overlay (when shown)
                          if (_showSidebar)
                            Positioned(
                              left: 0,
                              top: 0,
                              bottom: 0,
                              width: 250,
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.grey[100],
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.3),
                                      blurRadius: 10,
                                      offset: const Offset(2, 0),
                                    ),
                                  ],
                                ),
                                child: Column(
                                  children: [
                                    // Close button for mobile
                                    Container(
                                      padding: const EdgeInsets.all(16),
                                      child: Row(
                                        children: [
                                          Expanded(
                                            child: Text(
                                              'Settings',
                                              style: TextStyle(
                                                fontSize: 18,
                                                fontWeight: FontWeight.bold,
                                                color: Colors.grey[700],
                                              ),
                                            ),
                                          ),
                                          IconButton(
                                            icon: const Icon(Icons.close),
                                            onPressed: () {
                                              setState(() {
                                                _showSidebar = false;
                                              });
                                            },
                                          ),
                                        ],
                                      ),
                                    ),
                                    Expanded(
                                      child: _buildSettingsNavigation(),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                        ],
                      );
                    } else {
                      // Desktop layout - side by side
                      return Row(
                        children: [
                          // Settings Navigation
                          Container(
                            width: 250,
                            decoration: BoxDecoration(
                              color: Colors.grey[100],
                              border: Border(
                                right: BorderSide(color: Colors.grey[300]!),
                              ),
                            ),
                            child: _buildSettingsNavigation(),
                          ),
                          // Settings Content
                          Expanded(
                            child: _buildSettingsContent(),
                          ),
                        ],
                      );
                    }
                  },
                ),
      bottomNavigationBar: _buildBottomNavBar(context, 4),
    );
  }

  Widget _buildErrorWidget(String error) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, size: 64, color: Colors.red),
          const SizedBox(height: 16),
          Text(
            'Error Loading Settings',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 8),
          Text(
            error,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Colors.grey[600],
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              ref.read(settingsProvider.notifier).clearError();
            },
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsNavigation() {
    const settingsItems = [
      {'icon': Icons.person, 'title': 'User Profile', 'index': 0, 'subtitle': 'Account & personal info'},
      {'icon': Icons.settings, 'title': 'App Preferences', 'index': 1, 'subtitle': 'Behavior & appearance'},
      {'icon': Icons.notifications, 'title': 'Notifications', 'index': 2, 'subtitle': 'Alerts & reports'},
      {'icon': Icons.palette, 'title': 'Theme', 'index': 3, 'subtitle': 'Colors & styling'},
    ];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Header
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFF2E7D32).withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.settings,
                    color: const Color(0xFF2E7D32),
                    size: 24,
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'Settings',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2E7D32),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                'Customize your experience',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        
        // Settings Categories
        Text(
          'Categories',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: Colors.grey[700],
          ),
        ),
        const SizedBox(height: 12),
        ...settingsItems.map((item) => _buildNavigationItem(
          icon: item['icon'] as IconData,
          title: item['title'] as String,
          subtitle: item['subtitle'] as String,
          index: item['index'] as int,
        )),
        
        const SizedBox(height: 20),
        const Divider(),
        const SizedBox(height: 12),
        
        // Actions
        Text(
          'Actions',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: Colors.grey[700],
          ),
        ),
        const SizedBox(height: 12),
        _buildNavigationItem(
          icon: Icons.restore,
          title: 'Reset to Defaults',
          subtitle: 'Restore default settings',
          index: -1,
          isAction: true,
        ),
        _buildNavigationItem(
          icon: Icons.delete_forever,
          title: 'Clear All Settings',
          subtitle: 'Remove all preferences',
          index: -2,
          isAction: true,
        ),
      ],
    );
  }

  Widget _buildNavigationItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required int index,
    bool isAction = false,
  }) {
    final isSelected = _selectedIndex == index;
    final isDestructive = index == -2; // Clear All Settings

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        leading: SizedBox(
          width: 24,
          child: Icon(
            icon,
            color: isDestructive 
                ? Colors.red 
                : isSelected 
                    ? const Color(0xFF2E7D32) 
                    : Colors.grey[600],
            size: 20,
          ),
        ),
        title: Text(
          title,
          style: TextStyle(
            color: isDestructive 
                ? Colors.red 
                : isSelected 
                    ? const Color(0xFF2E7D32) 
                    : null,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            fontSize: 14,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(
            color: isDestructive 
                ? Colors.red.withOpacity(0.7)
                : Colors.grey[600],
            fontSize: 11,
          ),
        ),
        selected: isSelected,
        selectedTileColor: const Color(0xFF2E7D32).withOpacity(0.1),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        onTap: () {
          if (isAction) {
            _handleActionTap(index);
          } else {
            setState(() {
              _selectedIndex = index;
              // Close sidebar on mobile when category is selected
              if (MediaQuery.of(context).size.width < 600) {
                _showSidebar = false;
              }
            });
          }
        },
      ),
    );
  }

  void _handleActionTap(int index) {
    switch (index) {
      case -1: // Reset to Defaults
        _showResetDialog();
        break;
      case -2: // Clear All Settings
        _showClearDialog();
        break;
    }
  }

  void _handleSettingsUpdate() {
    // Show success message
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Settings updated successfully!'),
        backgroundColor: Color(0xFF2E7D32),
        duration: Duration(seconds: 2),
      ),
    );
    
    // Optionally navigate back to main screen after a delay
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        Navigator.of(context).pushReplacementNamed('/');
      }
    });
  }

  void _showResetDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reset to Defaults'),
        content: const Text(
          'Are you sure you want to reset all settings to their default values? This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              ref.read(settingsProvider.notifier).resetToDefaults();
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Settings reset to defaults')),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2E7D32),
              foregroundColor: Colors.white,
            ),
            child: const Text('Reset'),
          ),
        ],
      ),
    );
  }

  void _showClearDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear All Settings'),
        content: const Text(
          'Are you sure you want to clear all settings? This will remove all saved preferences and cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              ref.read(settingsProvider.notifier).clearAllSettings();
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('All settings cleared')),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: const Text('Clear All'),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsContent() {
    return SingleChildScrollView(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          minHeight: MediaQuery.of(context).size.height - 200, // Account for AppBar and BottomNavBar
        ),
        child: IntrinsicHeight(
          child: switch (_selectedIndex) {
            0 => _buildEnhancedUserProfileSettings(),
            1 => _buildAppPreferencesSettings(),
            2 => _buildNotificationSettings(),
            3 => _buildThemeSettings(),
            _ => _buildWelcomeContent(),
          },
        ),
      ),
    );
  }

  Widget _buildWelcomeContent() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(height: 20),
          Icon(
            Icons.settings,
            size: 50,
            color: const Color(0xFF2E7D32).withOpacity(0.3),
          ),
          const SizedBox(height: 16),
          Text(
            'Settings',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              color: const Color(0xFF2E7D32),
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Select a category from the sidebar\nto customize your app experience',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: Colors.grey[600],
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF2E7D32).withOpacity(0.05),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: const Color(0xFF2E7D32).withOpacity(0.1),
              ),
            ),
            child: Column(
              children: [
                _buildQuickSettingItem(
                  icon: Icons.person,
                  title: 'User Profile',
                  subtitle: 'Manage your account information',
                ),
                const SizedBox(height: 8),
                _buildQuickSettingItem(
                  icon: Icons.settings,
                  title: 'App Preferences',
                  subtitle: 'Customize app behavior and appearance',
                ),
                const SizedBox(height: 8),
                _buildQuickSettingItem(
                  icon: Icons.notifications,
                  title: 'Notifications',
                  subtitle: 'Configure alerts and notifications',
                ),
                const SizedBox(height: 8),
                _buildQuickSettingItem(
                  icon: Icons.palette,
                  title: 'Theme',
                  subtitle: 'Personalize colors and appearance',
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildQuickSettingItem({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return RepaintBoundary(
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFF2E7D32).withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              size: 20,
              color: const Color(0xFF2E7D32),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEnhancedUserProfileSettings() {
    // Use mock profile for demonstration since we don't have the provider working yet
    final mockProfile = UserProfile(
      id: '1',
      name: 'John Doe',
      email: 'john.doe@example.com',
      phone: '+1 234 567 8900',
      role: 'user',
      createdAt: DateTime.now().subtract(const Duration(days: 30)),
      lastLogin: DateTime.now().subtract(const Duration(hours: 2)),
      emailVerified: true,
      phoneVerified: false,
      bio: 'Passionate greenhouse manager with 5+ years of experience in smart agriculture.',
      location: 'New York, USA',
      timezone: 'America/New_York',
      language: 'en',
      status: 'active',
      loginCount: 45,
      twoFactorEnabled: false,
    );
    
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppTheme.spacing20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Profile Header Card
          _buildProfileHeaderCard(mockProfile),
          
          const SizedBox(height: AppTheme.spacing20),
          
          // Personal Information Card
          _buildPersonalInfoCard(mockProfile),
          
          const SizedBox(height: AppTheme.spacing20),
          
          // Account Information Card
          _buildAccountInfoCard(mockProfile),
          
          const SizedBox(height: AppTheme.spacing20),
          
          // Security & Privacy Card
          _buildSecurityPrivacyCard(mockProfile),
          
          const SizedBox(height: AppTheme.spacing20),
          
          // Activity & Statistics Card
          _buildActivityCard(mockProfile),
          
          const SizedBox(height: AppTheme.spacing20),
          
          // Actions Card
          _buildActionsCard(),
        ],
      ),
    );
  }

  Widget _buildProfileHeaderCard(UserProfile profile) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppTheme.radius16),
      ),
      child: Container(
        decoration: BoxDecoration(
          gradient: AppTheme.cardGradient,
          borderRadius: BorderRadius.circular(AppTheme.radius16),
        ),
        padding: const EdgeInsets.all(AppTheme.spacing20),
              child: Column(
                children: [
                  // Avatar Section
            GestureDetector(
              onTap: () => _showAvatarOptions(),
              child: Stack(
                children: [
                  Container(
                              width: 100,
                              height: 100,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: AppTheme.primaryGradient,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: profile.avatar != null
                        ? ClipOval(
                            child: Image.network(
                              profile.avatar!,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Center(
                                  child: Text(
                                    profile.initials,
                                    style: const TextStyle(
                                      fontSize: 32,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                      fontFamily: AppTheme.fontFamily,
                                    ),
                                  ),
                                );
                              },
                            ),
                          )
                        : Center(
                            child: Text(
                              profile.initials,
                              style: const TextStyle(
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                fontFamily: AppTheme.fontFamily,
                              ),
                            ),
                          ),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.all(AppTheme.spacing4),
                      decoration: BoxDecoration(
                        color: AppTheme.primaryColor,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                      child: const Icon(
                        Icons.camera_alt,
                        size: 16,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: AppTheme.spacing16),
            
            // Name and Role
                    Text(
              profile.displayName,
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                color: AppTheme.textPrimary,
                fontFamily: AppTheme.fontFamily,
              ),
            ),
            
            const SizedBox(height: AppTheme.spacing4),
            
                    Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppTheme.spacing12,
                vertical: AppTheme.spacing4,
              ),
                      decoration: BoxDecoration(
                gradient: AppTheme.successGradient,
                borderRadius: BorderRadius.circular(AppTheme.radius12),
                      ),
                      child: Text(
                profile.role.toUpperCase(),
                        style: const TextStyle(
                  color: Colors.white,
                          fontSize: 12,
                  fontWeight: FontWeight.w600,
                  fontFamily: AppTheme.fontFamily,
                        ),
                      ),
                    ),
            
            if (profile.bio != null && profile.bio!.isNotEmpty) ...[
              const SizedBox(height: AppTheme.spacing12),
              Text(
                profile.bio!,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppTheme.textSecondary,
                  fontFamily: AppTheme.fontFamily,
                ),
                textAlign: TextAlign.center,
                    ),
                  ],
                ],
              ),
            ),
    );
  }

  Widget _buildPersonalInfoCard(UserProfile profile) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppTheme.radius16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppTheme.spacing20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.person, color: AppTheme.primaryColor, size: 24),
                const SizedBox(width: AppTheme.spacing8),
                Text(
                  'Personal Information',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    fontFamily: AppTheme.fontFamily,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppTheme.spacing16),
            _buildInfoRow('Full Name', profile.name),
            _buildInfoRow('Email', profile.email, isEmail: true),
            if (profile.phone != null) _buildInfoRow('Phone', profile.phone!),
            if (profile.location != null) _buildInfoRow('Location', profile.location!),
            if (profile.timezone != null) _buildInfoRow('Timezone', profile.timezone!),
            _buildInfoRow('Language', profile.language?.toUpperCase() ?? 'EN'),
          ],
        ),
      ),
    );
  }

  Widget _buildAccountInfoCard(UserProfile profile) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppTheme.radius16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppTheme.spacing20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.account_circle, color: AppTheme.primaryColor, size: 24),
                const SizedBox(width: AppTheme.spacing8),
                Text(
                  'Account Information',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    fontFamily: AppTheme.fontFamily,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppTheme.spacing16),
            _buildInfoRow('User ID', profile.id),
            _buildInfoRow('Account Status', profile.status.toUpperCase()),
            _buildInfoRow('Member Since', _formatDate(profile.createdAt)),
            if (profile.lastLogin != null) 
              _buildInfoRow('Last Login', _formatDate(profile.lastLogin!)),
            _buildInfoRow('Login Count', profile.loginCount.toString()),
            _buildVerificationRow('Email Verification', profile.emailVerified),
            if (profile.phone != null) 
              _buildVerificationRow('Phone Verification', profile.phoneVerified),
          ],
        ),
      ),
    );
  }

  Widget _buildSecurityPrivacyCard(UserProfile profile) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppTheme.radius16),
      ),
            child: Padding(
        padding: const EdgeInsets.all(AppTheme.spacing20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
            Row(
              children: [
                Icon(Icons.security, color: AppTheme.primaryColor, size: 24),
                const SizedBox(width: AppTheme.spacing8),
                  Text(
                  'Security & Privacy',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    fontFamily: AppTheme.fontFamily,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppTheme.spacing16),
            _buildSecurityRow('Two-Factor Auth', profile.twoFactorEnabled, profile.twoFactorMethod),
            const SizedBox(height: AppTheme.spacing12),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => _navigateToChangePassword(),
                    icon: const Icon(Icons.lock, color: Colors.white),
                    label: const Text('Change Password', style: TextStyle(color: Colors.white)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppTheme.radius12),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: AppTheme.spacing8),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => _navigateToPrivacySettings(),
                    icon: const Icon(Icons.privacy_tip, color: Colors.white),
                    label: const Text('Privacy Settings', style: TextStyle(color: Colors.white)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.secondaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppTheme.radius12),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActivityCard(UserProfile profile) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppTheme.radius16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppTheme.spacing20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.analytics, color: AppTheme.primaryColor, size: 24),
                const SizedBox(width: AppTheme.spacing8),
                Text(
                  'Activity & Statistics',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    fontFamily: AppTheme.fontFamily,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppTheme.spacing16),
            Row(
              children: [
                Expanded(
                  child: _buildStatItem('Total Logins', profile.loginCount.toString(), Icons.login),
                ),
                Expanded(
                  child: _buildStatItem('Account Age', _getAccountAge(profile.createdAt), Icons.calendar_today),
                ),
              ],
            ),
            const SizedBox(height: AppTheme.spacing12),
            if (profile.lastActivity != null)
              _buildInfoRow('Last Activity', _formatDate(profile.lastActivity!)),
          ],
        ),
      ),
    );
  }

  Widget _buildActionsCard() {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppTheme.radius16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppTheme.spacing20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.settings, color: AppTheme.primaryColor, size: 24),
                const SizedBox(width: AppTheme.spacing8),
                Text(
                  'Account Actions',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    fontFamily: AppTheme.fontFamily,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppTheme.spacing16),
            _buildActionButton('Export My Data', Icons.download, _exportUserData),
            _buildActionButton('Sign Out', Icons.logout, _handleSignOut),
            _buildActionButton('Delete Account', Icons.delete_forever, _showDeleteAccountDialog, isDestructive: true),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value, {bool isEmail = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppTheme.spacing12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppTheme.textSecondary,
                fontFamily: AppTheme.fontFamily,
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              value,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppTheme.textPrimary,
                fontWeight: FontWeight.w500,
                fontFamily: AppTheme.fontFamily,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVerificationRow(String label, bool isVerified) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppTheme.spacing12),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppTheme.textSecondary,
                fontFamily: AppTheme.fontFamily,
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Row(
              children: [
                Icon(
                  isVerified ? Icons.verified : Icons.error_outline,
                  color: isVerified ? AppTheme.successColor : AppTheme.warningColor,
                  size: 20,
                ),
                const SizedBox(width: AppTheme.spacing4),
                Text(
                  isVerified ? 'Verified' : 'Not Verified',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: isVerified ? AppTheme.successColor : AppTheme.warningColor,
                    fontWeight: FontWeight.w500,
                    fontFamily: AppTheme.fontFamily,
                  ),
                  ),
                ],
              ),
          ),
        ],
      ),
    );
  }

  Widget _buildSecurityRow(String label, bool isEnabled, String? method) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppTheme.spacing12),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppTheme.textSecondary,
                fontFamily: AppTheme.fontFamily,
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Row(
              children: [
                Icon(
                  isEnabled ? Icons.security : Icons.security_outlined,
                  color: isEnabled ? AppTheme.successColor : AppTheme.textTertiary,
                  size: 20,
                ),
                const SizedBox(width: AppTheme.spacing4),
                Text(
                  isEnabled ? (method ?? 'Enabled') : 'Disabled',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: isEnabled ? AppTheme.successColor : AppTheme.textTertiary,
                    fontWeight: FontWeight.w500,
                    fontFamily: AppTheme.fontFamily,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(AppTheme.spacing12),
      decoration: BoxDecoration(
        color: AppTheme.cardColor,
        borderRadius: BorderRadius.circular(AppTheme.radius12),
        border: Border.all(color: AppTheme.textTertiary.withOpacity(0.2)),
      ),
      child: Column(
        children: [
          Icon(icon, color: AppTheme.primaryColor, size: 24),
          const SizedBox(height: AppTheme.spacing8),
          Text(
            value,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: AppTheme.textPrimary,
              fontFamily: AppTheme.fontFamily,
            ),
          ),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: AppTheme.textSecondary,
              fontFamily: AppTheme.fontFamily,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(String label, IconData icon, VoidCallback onPressed, {bool isDestructive = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppTheme.spacing8),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton.icon(
          onPressed: onPressed,
          icon: Icon(icon, color: Colors.white),
          label: Text(label, style: const TextStyle(color: Colors.white)),
          style: ElevatedButton.styleFrom(
            backgroundColor: isDestructive ? AppTheme.errorColor : AppTheme.primaryColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppTheme.radius12),
            ),
            padding: const EdgeInsets.symmetric(vertical: AppTheme.spacing12),
          ),
        ),
      ),
    );
  }

  // Helper methods
  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  String _getAccountAge(DateTime createdAt) {
    final now = DateTime.now();
    final difference = now.difference(createdAt);
    final days = difference.inDays;
    if (days < 30) {
      return '$days days';
    } else if (days < 365) {
      final months = (days / 30).floor();
      return '$months months';
    } else {
      final years = (days / 365).floor();
      return '$years years';
    }
  }

  // Navigation methods
  void _navigateToChangePassword() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const ChangePasswordScreen(),
      ),
    );
  }

  void _navigateToPrivacySettings() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const PrivacySettingsScreen(),
      ),
    );
  }

  void _navigateToEditProfile() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const EditProfileScreen(),
      ),
    );
  }

  // Action methods
  void _showAvatarOptions() {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(AppTheme.spacing20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Change Profile Picture',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                fontFamily: AppTheme.fontFamily,
              ),
            ),
            const SizedBox(height: AppTheme.spacing20),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.of(context).pop();
                      // TODO: Implement camera functionality
                    },
                    icon: const Icon(Icons.camera_alt),
                    label: const Text('Camera'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primaryColor,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(width: AppTheme.spacing12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.of(context).pop();
                      // TODO: Implement gallery functionality
                    },
                    icon: const Icon(Icons.photo_library),
                    label: const Text('Gallery'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.secondaryColor,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppTheme.spacing12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.of(context).pop();
                  // TODO: Implement remove avatar functionality
                },
                icon: const Icon(Icons.delete),
                label: const Text('Remove Current'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.errorColor,
                  foregroundColor: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _exportUserData() async {
    // TODO: Implement data export functionality
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Data export functionality coming soon!'),
        backgroundColor: AppTheme.infoColor,
      ),
    );
  }

  Future<void> _handleSignOut() async {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Sign Out'),
        content: const Text(
          'Are you sure you want to sign out? You will need to sign in again to access your account.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.of(context).pop();
              await _performSignOut();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primaryColor,
              foregroundColor: Colors.white,
            ),
            child: const Text('Sign Out'),
          ),
        ],
      ),
    );
  }

  Future<void> _performSignOut() async {
    try {
      // 1. Show loading state (optional)
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Row(
              children: [
                CircularProgressIndicator(color: Colors.white),
                SizedBox(width: 12),
                Text('Signing out...'),
              ],
            ),
            duration: Duration(seconds: 60), // Long duration to allow operation to complete
            backgroundColor: AppTheme.infoColor,
          ),
        );
      }

      // 2. Perform sign-out
      final authNotifier = ref.read(authNotifierProvider.notifier);
      await authNotifier.signOut();

      // 3. Clear any additional services
      await UserProfileService().clearUserData();
      // Add other service cleanups here if needed

      // 4. Verify sign-out was successful
      final currentUser = FirebaseAuth.instance.currentUser;
      if (currentUser != null) {
        throw Exception('User still authenticated after sign-out');
      }

      // 5. Navigate to login screen
      if (mounted) {
        // First remove any existing snackbars
        ScaffoldMessenger.of(context).hideCurrentSnackBar();

        // Show success message
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Signed out successfully'),
            backgroundColor: AppTheme.successColor,
            duration: Duration(seconds: 2),
          ),
        );

        // Reset navigation stack completely
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(
            builder: (context) => const LoginScreen(),
          ),
              (route) => false,
        );

        // Optional: Reset providers if using Riverpod
        ref.invalidate(authNotifierProvider);
        ref.invalidate(userProfileProvider);
        // Add other providers to invalidate as needed
      }
    } catch (e, stackTrace) {
      if (mounted) {
        // Hide any existing snackbars
        ScaffoldMessenger.of(context).hideCurrentSnackBar();

        // Show error message
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Sign out failed: ${e.toString()}'),
            backgroundColor: AppTheme.errorColor,
            duration: const Duration(seconds: 4),
            action: SnackBarAction(
              label: 'Retry',
              textColor: Colors.white,
              onPressed: _performSignOut,
            ),
          ),
        );

        Logger.error('''
Sign out failed
===============
Error: $e
StackTrace: $stackTrace
''');
        // Reset to unauthenticated state anyway
        ref.read(authNotifierProvider.notifier).forceUnauthenticated();
      }
    }
  }
  void _showDeleteAccountDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Account'),
        content: const Text(
          'Are you sure you want to delete your account? This action cannot be undone and all your data will be permanently lost.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              _navigateToDeleteAccount();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.errorColor,
              foregroundColor: Colors.white,
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  void _navigateToDeleteAccount() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const DeleteAccountScreen(),
      ),
    );
  }

  Widget _buildAppPreferencesSettings() {
    final appPreferences = ref.watch(appPreferencesProvider);
    
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'App Preferences',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              color: const Color(0xFF2E7D32),
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Customize your app experience and behavior',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 24),
          
          // General Settings
          _buildSettingsSection(
            title: 'General',
            icon: Icons.settings,
            children: [
              _buildSwitchTile(
                title: 'Auto Refresh',
                subtitle: 'Automatically refresh data',
                value: appPreferences.autoRefreshEnabled,
                onChanged: (value) {
                  ref.read(settingsProvider.notifier).updateAutoRefresh(
                    value,
                    appPreferences.refreshInterval,
                  );
                },
              ),
              
              if (appPreferences.autoRefreshEnabled)
                _buildSliderTile(
                  title: 'Refresh Interval',
                  subtitle: '${appPreferences.refreshInterval} minutes',
                  value: appPreferences.refreshInterval.toDouble(),
                  min: 1,
                  max: 30,
                  divisions: 29,
                  onChanged: (value) {
                    ref.read(settingsProvider.notifier).updateAutoRefresh(
                      appPreferences.autoRefreshEnabled,
                      value.round(),
                    );
                  },
                ),
              
              _buildDropdownTile(
                title: 'Language',
                subtitle: 'Select your preferred language',
                value: appPreferences.language,
                items: const [
                  {'value': 'en', 'label': 'English'},
                  {'value': 'es', 'label': 'Español'},
                  {'value': 'fr', 'label': 'Français'},
                  {'value': 'de', 'label': 'Deutsch'},
                  {'value': 'hi', 'label': 'हिंदी'},
                ],
                onChanged: (value) {
                  if (value != null) {
                    ref.read(settingsProvider.notifier).updateLanguage(value);
                  }
                },
              ),
            ],
          ),
          
          const SizedBox(height: 24),
          
          // Location Settings
          _buildSettingsSection(
            title: 'Location',
            icon: Icons.location_on,
            children: [
              _buildTextFieldTile(
                title: 'Default Location',
                subtitle: 'Fallback location when GPS is unavailable',
                value: appPreferences.defaultLocation,
                onChanged: (value) {
                  ref.read(settingsProvider.notifier).updateDefaultLocation(value);
                },
              ),
            ],
          ),
          
          const SizedBox(height: 24),
          
          // Units Settings
          _buildSettingsSection(
            title: 'Units',
            icon: Icons.straighten,
            children: [
              _buildDropdownTile(
                title: 'Temperature Unit',
                subtitle: 'Choose your preferred temperature unit',
                value: appPreferences.temperatureUnit,
                items: const [
                  {'value': 'celsius', 'label': 'Celsius (°C)'},
                  {'value': 'fahrenheit', 'label': 'Fahrenheit (°F)'},
                  {'value': 'kelvin', 'label': 'Kelvin (K)'},
                ],
                onChanged: (value) {
                  if (value != null) {
                    ref.read(settingsProvider.notifier).updateTemperatureUnit(value);
                  }
                },
              ),
              
              _buildDropdownTile(
                title: 'Distance Unit',
                subtitle: 'Choose your preferred distance unit',
                value: appPreferences.distanceUnit,
                items: const [
                  {'value': 'metric', 'label': 'Metric (km, m)'},
                  {'value': 'imperial', 'label': 'Imperial (mi, ft)'},
                ],
                onChanged: (value) {
                  if (value != null) {
                    ref.read(settingsProvider.notifier).updateDistanceUnit(value);
                  }
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationSettings() {
    final notificationSettings = ref.watch(notificationSettingsProvider);
    
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Notification Settings',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              color: const Color(0xFF2E7D32),
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Configure how and when you receive notifications',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 24),
          
          // Notification Channels
          _buildSettingsSection(
            title: 'Notification Channels',
            icon: Icons.notifications,
            children: [
              _buildSwitchTile(
                title: 'Push Notifications',
                subtitle: 'Receive notifications on your device',
                value: notificationSettings.pushNotificationsEnabled,
                onChanged: (value) {
                  ref.read(settingsProvider.notifier).updatePushNotifications(value);
                },
              ),
              
              _buildSwitchTile(
                title: 'Email Notifications',
                subtitle: 'Receive notifications via email',
                value: notificationSettings.emailNotificationsEnabled,
                onChanged: (value) {
                  ref.read(settingsProvider.notifier).updateEmailNotifications(value);
                },
              ),
              
              _buildSwitchTile(
                title: 'SMS Notifications',
                subtitle: 'Receive notifications via SMS',
                value: notificationSettings.smsNotificationsEnabled,
                onChanged: (value) {
                  ref.read(settingsProvider.notifier).updateSmsNotifications(value);
                },
              ),
            ],
          ),
          
          const SizedBox(height: 24),
          
          // Alert Types
          _buildSettingsSection(
            title: 'Alert Types',
            icon: Icons.warning,
            children: [
              _buildSwitchTile(
                title: 'Weather Alerts',
                subtitle: 'Get notified about weather changes',
                value: notificationSettings.weatherAlerts,
                onChanged: (value) {
                  ref.read(settingsProvider.notifier).updateWeatherAlerts(value);
                },
              ),
              
              _buildSwitchTile(
                title: 'System Alerts',
                subtitle: 'Get notified about system issues',
                value: notificationSettings.systemAlerts,
                onChanged: (value) {
                  ref.read(settingsProvider.notifier).updateSystemAlerts(value);
                },
              ),
              
              _buildSwitchTile(
                title: 'Greenhouse Alerts',
                subtitle: 'Get notified about greenhouse issues',
                value: notificationSettings.greenhouseAlerts,
                onChanged: (value) {
                  ref.read(settingsProvider.notifier).updateGreenhouseAlerts(value);
                },
              ),
              
              _buildSwitchTile(
                title: 'Maintenance Reminders',
                subtitle: 'Get reminded about maintenance tasks',
                value: notificationSettings.maintenanceReminders,
                onChanged: (value) {
                  ref.read(settingsProvider.notifier).updateNotificationSettings(
                    notificationSettings.copyWith(maintenanceReminders: value),
                  );
                },
              ),
            ],
          ),
          
          const SizedBox(height: 24),
          
          // Report Settings
          _buildSettingsSection(
            title: 'Reports',
            icon: Icons.assessment,
            children: [
              _buildSwitchTile(
                title: 'Daily Reports',
                subtitle: 'Receive daily summary reports',
                value: notificationSettings.dailyReports,
                onChanged: (value) {
                  ref.read(settingsProvider.notifier).updateNotificationSettings(
                    notificationSettings.copyWith(dailyReports: value),
                  );
                },
              ),
              
              _buildSwitchTile(
                title: 'Weekly Reports',
                subtitle: 'Receive weekly summary reports',
                value: notificationSettings.weeklyReports,
                onChanged: (value) {
                  ref.read(settingsProvider.notifier).updateNotificationSettings(
                    notificationSettings.copyWith(weeklyReports: value),
                  );
                },
              ),
              
              _buildSwitchTile(
                title: 'Monthly Reports',
                subtitle: 'Receive monthly summary reports',
                value: notificationSettings.monthlyReports,
                onChanged: (value) {
                  ref.read(settingsProvider.notifier).updateNotificationSettings(
                    notificationSettings.copyWith(monthlyReports: value),
                  );
                },
              ),
            ],
          ),
          
          const SizedBox(height: 24),
          
          // Quiet Hours
          _buildSettingsSection(
            title: 'Quiet Hours',
            icon: Icons.bedtime,
            children: [
              _buildSwitchTile(
                title: 'Enable Quiet Hours',
                subtitle: 'Mute notifications during specified hours',
                value: notificationSettings.quietHoursEnabled,
                onChanged: (value) {
                  ref.read(settingsProvider.notifier).updateQuietHours(
                    value,
                    notificationSettings.quietHoursStart,
                    notificationSettings.quietHoursEnd,
                  );
                },
              ),
              
              if (notificationSettings.quietHoursEnabled) ...[
                _buildTimeTile(
                  title: 'Start Time',
                  subtitle: 'When quiet hours begin',
                  time: notificationSettings.quietHoursStart,
                  onChanged: (time) {
                    ref.read(settingsProvider.notifier).updateQuietHours(
                      notificationSettings.quietHoursEnabled,
                      time,
                      notificationSettings.quietHoursEnd,
                    );
                  },
                ),
                
                _buildTimeTile(
                  title: 'End Time',
                  subtitle: 'When quiet hours end',
                  time: notificationSettings.quietHoursEnd,
                  onChanged: (time) {
                    ref.read(settingsProvider.notifier).updateQuietHours(
                      notificationSettings.quietHoursEnabled,
                      notificationSettings.quietHoursStart,
                      time,
                    );
                  },
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildThemeSettings() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Theme Settings',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              color: const Color(0xFF2E7D32),
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Customize the appearance of your app',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 24),
          
          // Quick Theme Toggle
          _buildSettingsSection(
            title: 'Quick Theme Toggle',
            icon: Icons.brightness_6,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Current Theme',
                            style: const TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Tap to change theme mode',
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Theme toggle button
                    Consumer(
                      builder: (context, ref, child) {
                        final themeState = ref.watch(themeProvider);
                        final settings = themeState.settings;
                        final themeNotifier = ref.read(themeProvider.notifier);
                        
                        return GestureDetector(
                          onTap: () => _showThemeOptions(context, ref, settings, themeNotifier),
                          child: Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              gradient: AppTheme.cardGradient,
                              borderRadius: BorderRadius.circular(AppTheme.radius12),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  blurRadius: 4,
                                  offset: const Offset(0, 2),
              ),
            ],
          ),
                            child: Icon(
                              _getThemeIcon(settings.themeMode),
                              color: AppTheme.primaryColor,
                              size: 24,
                            ),
                          ),
                  );
                },
              ),
            ],
          ),
              ),
            ],
          ),
          
          const SizedBox(height: 24),
          
          // Advanced Settings Button
          _buildSettingsSection(
            title: 'Advanced Settings',
            icon: Icons.settings,
            children: [
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => const ThemeSettingsScreen(),
                      ),
                    );
                  },
                  icon: const Icon(Icons.palette, color: Colors.white),
                  label: const Text('Open Theme Settings', style: TextStyle(color: Colors.white)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primaryColor,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppTheme.radius12),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Helper Widgets
  Widget _buildSettingsSection({
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: const Color(0xFF2E7D32)),
                const SizedBox(width: 12),
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildSwitchTile({
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
              Switch(
                value: value,
                onChanged: onChanged,
                activeColor: const Color(0xFF2E7D32),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSliderTile({
    required String title,
    required String subtitle,
    required double value,
    required double min,
    required double max,
    required int divisions,
    required ValueChanged<double> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: TextStyle(
              color: Colors.grey[600],
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 12),
          Slider(
            value: value,
            min: min,
            max: max,
            divisions: divisions,
            onChanged: onChanged,
            activeColor: const Color(0xFF2E7D32),
            inactiveColor: Colors.grey[300],
          ),
        ],
      ),
    );
  }

  Widget _buildDropdownTile({
    required String title,
    required String subtitle,
    required dynamic value,
    required List<Map<String, dynamic>> items,
    required ValueChanged<dynamic> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: TextStyle(
              color: Colors.grey[600],
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey[300]!),
              borderRadius: BorderRadius.circular(8),
            ),
            child: DropdownButton<dynamic>(
              value: value,
              onChanged: onChanged,
              isExpanded: true,
              underline: Container(),
              items: items.map((item) {
                return DropdownMenuItem(
                  value: item['value'],
                  child: Text(
                    item['label'],
                    style: const TextStyle(fontSize: 14),
                    overflow: TextOverflow.ellipsis,
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextFieldTile({
    required String title,
    required String subtitle,
    required String value,
    required ValueChanged<String> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: TextStyle(
              color: Colors.grey[600],
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: TextEditingController(text: value),
            onChanged: onChanged,
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: Color(0xFF2E7D32), width: 2),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimeTile({
    required String title,
    required String subtitle,
    required TimeOfDay time,
    required ValueChanged<TimeOfDay> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: TextStyle(
              color: Colors.grey[600],
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity,
            child: TextButton(
              onPressed: () async {
                final newTime = await showTimePicker(
                  context: context,
                  initialTime: time,
                );
                if (newTime != null) {
                  onChanged(newTime);
                }
              },
              style: TextButton.styleFrom(
                backgroundColor: const Color(0xFF2E7D32).withOpacity(0.1),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text(
                '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}',
                style: const TextStyle(
                  color: Color(0xFF2E7D32),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildColorTile({
    required String title,
    required String subtitle,
    required Color color,
    required ValueChanged<Color> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: TextStyle(
              color: Colors.grey[600],
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity,
            child: GestureDetector(
              onTap: () async {
                // In a real app, you'd use a color picker
                // For now, we'll just cycle through some predefined colors
                final colors = [
                  const Color(0xFF2E7D32), // Green
                  const Color(0xFF1976D2), // Blue
                  const Color(0xFFD32F2F), // Red
                  const Color(0xFF7B1FA2), // Purple
                  const Color(0xFFFF8F00), // Orange
                ];
                final currentIndex = colors.indexOf(color);
                final nextIndex = (currentIndex + 1) % colors.length;
                onChanged(colors[nextIndex]);
              },
              child: Container(
                height: 50,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey[300]!),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: const Center(
                  child: Icon(
                    Icons.check,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Theme helper methods
  IconData _getThemeIcon(AppThemeMode mode) {
    switch (mode) {
      case AppThemeMode.light:
        return Icons.light_mode;
      case AppThemeMode.dark:
        return Icons.dark_mode;
      case AppThemeMode.system:
        return Icons.brightness_auto;
    }
  }

  void _showThemeOptions(
    BuildContext context,
    WidgetRef ref,
    ThemeSettings settings,
    ThemeNotifier themeNotifier,
  ) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
      decoration: BoxDecoration(
          gradient: AppTheme.cardGradient,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(AppTheme.radius20),
            topRight: Radius.circular(AppTheme.radius20),
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
              children: [
              // Handle
                Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.symmetric(vertical: AppTheme.spacing12),
                  decoration: BoxDecoration(
                  color: AppTheme.textTertiary,
                  borderRadius: BorderRadius.circular(AppTheme.radius2),
                ),
              ),
              
              // Title
              Padding(
                padding: const EdgeInsets.all(AppTheme.spacing20),
                child: Text(
                  'Choose Theme',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    fontFamily: AppTheme.fontFamily,
                  ),
                ),
              ),
              
              // Theme Options
              ...AppThemeMode.values.map((mode) => _buildThemeOption(
                context,
                mode,
                settings.themeMode == mode,
                themeNotifier,
              )),
              
              const SizedBox(height: AppTheme.spacing20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildThemeOption(
    BuildContext context,
    AppThemeMode mode,
    bool isSelected,
    ThemeNotifier themeNotifier,
  ) {
    final displayName = themeNotifier.getThemeModeDisplayName(mode);
    final description = themeNotifier.getThemeModeDescription(mode);
    final icon = themeNotifier.getThemeModeIcon(mode);

    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(AppTheme.spacing8),
        decoration: BoxDecoration(
          color: isSelected 
              ? AppTheme.primaryColor.withOpacity(0.2)
              : AppTheme.primaryColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(AppTheme.radius8),
        ),
        child: Icon(
          icon,
          color: isSelected ? AppTheme.primaryColor : AppTheme.textSecondary,
          size: 20,
        ),
      ),
      title: Text(
        displayName,
        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
          color: isSelected ? AppTheme.primaryColor : AppTheme.textPrimary,
          fontFamily: AppTheme.fontFamily,
        ),
      ),
      subtitle: Text(
        description,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
          color: AppTheme.textSecondary,
          fontFamily: AppTheme.fontFamily,
        ),
      ),
      trailing: isSelected
          ? Icon(
              Icons.check_circle,
              color: AppTheme.primaryColor,
              size: 20,
            )
          : null,
      onTap: () {
        themeNotifier.updateThemeMode(mode);
        Navigator.of(context).pop();
      },
    );
  }


}

// Bottom Navigation Bar - Modern Gradient Design
Widget _buildBottomNavBar(BuildContext context, int currentIndex) => Container(
    decoration: BoxDecoration(
      gradient: LinearGradient(
        colors: [
          Colors.grey.shade900,
          Colors.grey.shade800,
        ],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.15),
          blurRadius: 16,
          offset: const Offset(0, -4),
        ),
      ],
    ),
    child: SafeArea(
      child: Container(
        height: 60, // Reduced from 70 to 60
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4), // Reduced padding
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavItem(
              context,
              index: 0,
              currentIndex: currentIndex,
              icon: Icons.dashboard,
              label: 'Dashboard',
              onTap: () => Navigator.of(context).pushReplacementNamed('/dashboard'),
            ),
            _buildNavItem(
              context,
              index: 1,
              currentIndex: currentIndex,
              icon: Icons.eco,
              label: 'Greenhouses',
              onTap: () => Navigator.of(context).pushReplacementNamed('/greenhouses'),
            ),
            _buildNavItem(
              context,
              index: 2,
              currentIndex: currentIndex,
              icon: Icons.analytics,
              label: 'Analytics',
              onTap: () => Navigator.of(context).pushReplacementNamed('/analytics'),
            ),
            _buildNavItem(
              context,
              index: 3,
              currentIndex: currentIndex,
              icon: Icons.smart_toy,
              label: 'AI Assistant',
              onTap: () => Navigator.of(context).pushReplacementNamed('/ai-assistant'),
            ),
            _buildNavItem(
              context,
              index: 4,
              currentIndex: currentIndex,
              icon: Icons.settings,
              label: 'Settings',
              onTap: () => Navigator.of(context).pushReplacementNamed('/settings'),
            ),
          ],
        ),
      ),
    ),
  );

Widget _buildNavItem(
  BuildContext context, {
  required int index,
  required int currentIndex,
  required IconData icon,
  required String label,
  required VoidCallback onTap,
}) {
  final isSelected = index == currentIndex;
  
  return GestureDetector(
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), // Reduced padding
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12), // Reduced radius
        color: isSelected 
            ? Colors.green.withOpacity(0.2)
            : Colors.transparent,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center, // Center the content
        children: [
          Icon(
            icon,
            color: isSelected ? Colors.green : Colors.grey.shade400,
            size: 20, // Reduced icon size
          ),
          const SizedBox(height: 2), // Reduced spacing
          Flexible( // Wrap text to prevent overflow
            child: Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.green : Colors.grey.shade400,
                fontSize: 10, // Reduced font size
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
              ),
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis, // Handle text overflow
              maxLines: 1,
            ),
          ),
        ],
      ),
    ),
  );
}
