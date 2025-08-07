import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/weather_service.dart';
import '../../shared/models/weather_model.dart';
import '../utils/logger.dart';

// Enhanced weather state with real-time capabilities
class WeatherState {
  final WeatherData? weatherData;
  final bool isLoading;
  final String? error;
  final DateTime lastUpdated;
  final bool isRealTimeEnabled;
  final bool isLocationEnabled;
  final String? locationError;
  final Map<String, double>? currentLocation;
  final double? locationAccuracy;
  final bool isLocationRecent;

  const WeatherState({
    this.weatherData,
    this.isLoading = false,
    this.error,
    required this.lastUpdated,
    this.isRealTimeEnabled = false,
    this.isLocationEnabled = false,
    this.locationError,
    this.currentLocation,
    this.locationAccuracy,
    this.isLocationRecent = false,
  });

  WeatherState copyWith({
    WeatherData? weatherData,
    bool? isLoading,
    String? error,
    DateTime? lastUpdated,
    bool? isRealTimeEnabled,
    bool? isLocationEnabled,
    String? locationError,
    Map<String, double>? currentLocation,
    double? locationAccuracy,
    bool? isLocationRecent,
  }) {
    return WeatherState(
      weatherData: weatherData ?? this.weatherData,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      lastUpdated: lastUpdated ?? this.lastUpdated,
      isRealTimeEnabled: isRealTimeEnabled ?? this.isRealTimeEnabled,
      isLocationEnabled: isLocationEnabled ?? this.isLocationEnabled,
      locationError: locationError ?? this.locationError,
      currentLocation: currentLocation ?? this.currentLocation,
      locationAccuracy: locationAccuracy ?? this.locationAccuracy,
      isLocationRecent: isLocationRecent ?? this.isLocationRecent,
    );
  }
}

// Weather service provider
final weatherServiceProvider = Provider<WeatherService>((ref) {
  return WeatherService(container: ref.container);
});

// Enhanced weather state notifier with real-time capabilities
class WeatherNotifier extends StateNotifier<WeatherState> {
  final WeatherService _weatherService;

  WeatherNotifier(this._weatherService) : super(WeatherState(lastUpdated: DateTime.now())) {
    _initializeLocationStatus();
    // Auto-load weather data on initialization
    _loadInitialWeatherData();
  }

  /// Initialize location status
  void _initializeLocationStatus() {
    state = state.copyWith(
      isLocationEnabled: _weatherService.isLocationEnabled,
      locationError: _weatherService.locationError,
      currentLocation: _weatherService.currentLocationCoordinates,
      locationAccuracy: _weatherService.locationAccuracy,
      isLocationRecent: _weatherService.isLocationRecent,
    );
  }

  /// Load initial weather data
  Future<void> _loadInitialWeatherData() async {
    try {
      Logger.info('Loading initial weather data...');
      await loadWeatherData();
    } catch (e) {
      Logger.error('Error loading initial weather data: $e');
    }
  }

  // Load weather data with improved error handling
  Future<void> loadWeatherData({
    double? lat,
    double? lon,
    String? cityName,
  }) async {
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      Logger.info('Loading weather data...');
      
      // If no specific location provided, try to get real-time location
      if (lat == null && lon == null && cityName == null) {
        Logger.info('No location specified, attempting to get real-time location...');
        
        // Update location status first
        updateLocationStatus();
        
        // Check if location is available
        if (!state.isLocationEnabled) {
          Logger.warning('Location service not enabled, using default location');
          cityName = 'London,UK';
        }
      }
      
      // Load weather data with timeout
      final weatherData = await _weatherService.getWeatherData(
        lat: lat,
        lon: lon,
        cityName: cityName,
      ).timeout(
        const Duration(seconds: 20),
        onTimeout: () {
          Logger.error('Weather data loading timed out');
          return null;
        },
      );
      
      if (weatherData != null) {
        state = state.copyWith(
          weatherData: weatherData,
          isLoading: false,
          error: null,
          lastUpdated: DateTime.now(),
        );
        Logger.info('Weather data loaded successfully');
      } else {
        state = state.copyWith(
          isLoading: false,
          error: 'Failed to load weather data. Please check your internet connection and try again.',
        );
        Logger.error('Failed to load weather data');
      }
    } catch (e) {
      Logger.error('Error loading weather data: $e');
      state = state.copyWith(
        isLoading: false,
        error: 'Error loading weather data: ${e.toString()}',
      );
    }
  }

  // Refresh weather data
  Future<void> refreshWeatherData({
    double? lat,
    double? lon,
    String? cityName,
  }) async {
    await _weatherService.clearCache();
    await loadWeatherData(
      lat: lat,
      lon: lon,
      cityName: cityName,
    );
  }

  // Start real-time weather updates
  Future<void> startRealTimeUpdates() async {
    if (state.isRealTimeEnabled) return;

    await _weatherService.startRealTimeUpdates(
      onWeatherUpdate: (weatherData) {
        state = state.copyWith(
          weatherData: weatherData,
          lastUpdated: DateTime.now(),
          isRealTimeEnabled: true,
          // Update location status
          isLocationEnabled: _weatherService.isLocationEnabled,
          locationError: _weatherService.locationError,
          currentLocation: _weatherService.currentLocationCoordinates,
          locationAccuracy: _weatherService.locationAccuracy,
          isLocationRecent: _weatherService.isLocationRecent,
        );
      },
      onError: (error) {
        state = state.copyWith(
          error: error,
          isRealTimeEnabled: false,
        );
      },
    );
  }

  // Stop real-time weather updates
  void stopRealTimeUpdates() {
    _weatherService.stopRealTimeUpdates();
    state = state.copyWith(isRealTimeEnabled: false);
  }

  // Update location status
  void updateLocationStatus() {
    state = state.copyWith(
      isLocationEnabled: _weatherService.isLocationEnabled,
      locationError: _weatherService.locationError,
      currentLocation: _weatherService.currentLocationCoordinates,
      locationAccuracy: _weatherService.locationAccuracy,
      isLocationRecent: _weatherService.isLocationRecent,
    );
  }

  // Clear location error
  void clearLocationError() {
    _weatherService.clearLocationError();
    state = state.copyWith(locationError: null);
  }

  // Clear error
  void clearError() {
    state = state.copyWith(error: null);
  }

  // Clear all caches
  Future<void> clearAllCaches() async {
    await _weatherService.clearAllCaches();
  }

  // Force refresh location and weather data
  Future<void> forceRefreshLocationWeather() async {
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      final weatherData = await _weatherService.forceRefreshLocationWeather();
      
      if (weatherData != null) {
        state = state.copyWith(
          weatherData: weatherData,
          isLoading: false,
          lastUpdated: DateTime.now(),
          // Update location status
          isLocationEnabled: _weatherService.isLocationEnabled,
          locationError: _weatherService.locationError,
          currentLocation: _weatherService.currentLocationCoordinates,
          locationAccuracy: _weatherService.locationAccuracy,
          isLocationRecent: _weatherService.isLocationRecent,
        );
        Logger.info('Location and weather data force refreshed successfully');
      } else {
        state = state.copyWith(
          isLoading: false,
          error: 'Failed to refresh location and weather data',
        );
      }
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
      Logger.error('Error in force refresh location weather: $e');
    }
  }

  // Reinitialize location service
  Future<void> reinitializeLocationService() async {
    try {
      await _weatherService.reinitializeLocationService();
      updateLocationStatus();
      Logger.info('Location service reinitialized');
    } catch (e) {
      Logger.error('Failed to reinitialize location service: $e');
    }
  }

  // Dispose resources
  @override
  void dispose() {
    _weatherService.dispose();
    super.dispose();
  }
}

// Weather provider
final weatherProvider = StateNotifierProvider<WeatherNotifier, WeatherState>((ref) {
  final weatherService = ref.watch(weatherServiceProvider);
  return WeatherNotifier(weatherService);
});

// Provider for current weather only
final currentWeatherProvider = Provider<CurrentWeather?>((ref) {
  final weatherState = ref.watch(weatherProvider);
  return weatherState.weatherData?.current;
});

// Provider for location only
final locationProvider = Provider<Location?>((ref) {
  final weatherState = ref.watch(weatherProvider);
  return weatherState.weatherData?.location;
});

// Provider for daily forecast
final dailyForecastProvider = Provider<List<DailyForecast>>((ref) {
  final weatherState = ref.watch(weatherProvider);
  return weatherState.weatherData?.daily ?? [];
});

// Provider for hourly forecast
final hourlyForecastProvider = Provider<List<HourlyForecast>>((ref) {
  final weatherState = ref.watch(weatherProvider);
  return weatherState.weatherData?.hourly ?? [];
});

// Provider for real-time status
final realTimeStatusProvider = Provider<bool>((ref) {
  final weatherState = ref.watch(weatherProvider);
  return weatherState.isRealTimeEnabled;
});

// Provider for location status
final locationStatusProvider = Provider<Map<String, dynamic>>((ref) {
  final weatherState = ref.watch(weatherProvider);
  return {
    'isEnabled': weatherState.isLocationEnabled,
    'error': weatherState.locationError,
    'coordinates': weatherState.currentLocation,
    'accuracy': weatherState.locationAccuracy,
    'isRecent': weatherState.isLocationRecent,
  };
});

// Provider for formatted location string
final formattedLocationProvider = Provider<String>((ref) {
  final weatherService = ref.watch(weatherServiceProvider);
  return weatherService.formattedLocation;
});