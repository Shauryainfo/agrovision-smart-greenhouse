import 'dart:convert';
import 'dart:async';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../shared/models/weather_model.dart';
import '../utils/logger.dart';
import '../config/location_config.dart';
import 'location_service.dart';
import '../../shared/models/settings_model.dart';
import '../providers/settings_provider.dart';

class WeatherService {
  static const String _apiKey = '04bfe2d4129ead176eb64ef7af45595f';
  static const String _baseUrl = 'https://api.openweathermap.org/data/2.5';
  static const Duration _cacheDuration = Duration(minutes: 15); // Cache for 15 minutes
  static const Duration _realTimeUpdateInterval = Duration(minutes: 5); // Real-time updates every 5 minutes
  
  // Default location - will be overridden by settings
  static const String _fallbackLocation = 'London,UK';
  
  final Dio _dio = Dio();
  final String _cacheKey = 'weather_cache';
  final String _cacheTimestampKey = 'weather_cache_timestamp';
  final String _lastLocationKey = 'last_weather_location';
  
  // Real-time update components
  Timer? _updateTimer;
  LocationService? _locationService;
  WeatherData? _lastWeatherData;
  bool _isRealTimeEnabled = false;
  ProviderContainer? _container;

  WeatherService({ProviderContainer? container}) {
    _container = container;
    _dio.options.connectTimeout = const Duration(seconds: 15);
    _dio.options.receiveTimeout = const Duration(seconds: 15);
    _dio.options.sendTimeout = const Duration(seconds: 15);
    _initializeLocationService();
  }

  /// Get the current default location from settings
  Future<String> _getDefaultLocation() async {
    try {
      if (_container != null) {
        final settingsState = _container!.read(settingsProvider);
        final defaultLocation = settingsState.appPreferences.defaultLocation;
        Logger.info('Using default location from settings: $defaultLocation');
        return defaultLocation;
      }
    } catch (e) {
      Logger.error('Failed to load default location from settings: $e');
    }
    
    Logger.info('Using fallback location: $_fallbackLocation');
    return _fallbackLocation;
  }

  /// Initialize location service for real-time updates
  void _initializeLocationService() {
    try {
      _locationService = LocationService();
      Logger.info('Location service initialized for weather updates');
    } catch (e) {
      Logger.error('Failed to initialize location service: $e');
    }
  }

  /// Get weather data with improved error handling and fallback
  Future<WeatherData?> getWeatherData({
    double? lat,
    double? lon,
    String? cityName,
  }) async {
    try {
      Logger.info('Getting weather data - lat: $lat, lon: $lon, city: $cityName');
      
      // If no specific location provided, try to get real-time location
      if (lat == null && lon == null && cityName == null) {
        Logger.info('No location specified, attempting to get real-time location...');
        
        // Try to get real-time location with timeout
        try {
          final realTimeLocation = await _getRealTimeLocation().timeout(
            const Duration(seconds: 8),
            onTimeout: () {
              Logger.warning('Location request timed out, using default location');
              return null;
            },
          );
          
          if (realTimeLocation != null) {
            Logger.info('Using real-time location: ${realTimeLocation['latitude']}, ${realTimeLocation['longitude']}');
            lat = realTimeLocation['latitude'];
            lon = realTimeLocation['longitude'];
        } else {
            Logger.warning('Real-time location not available, using default location');
            // Get default location from settings
            final defaultLocation = await _getDefaultLocation();
            cityName = defaultLocation;
          }
        } catch (e) {
          Logger.error('Error getting real-time location: $e');
          // Fallback to default location
          final defaultLocation = await _getDefaultLocation();
          cityName = defaultLocation;
        }
      }

      // Check cache only if we're not using real-time location
      if (lat == null && lon == null && cityName != null) {
        final cachedData = await _getCachedWeatherData();
        if (cachedData != null) {
          Logger.info('Using cached weather data for location: $cityName');
          return cachedData;
        }
      }

      // Determine location parameters
      String locationParam;
      if (lat != null && lon != null) {
        locationParam = 'lat=$lat&lon=$lon';
        Logger.info('Using coordinates: lat=$lat, lon=$lon');
      } else if (cityName != null) {
        locationParam = 'q=$cityName';
        Logger.info('Using city name: $cityName');
      } else {
        // Get default location from settings
        final defaultLocation = await _getDefaultLocation();
        locationParam = 'q=$defaultLocation';
        Logger.info('Using default location: $defaultLocation');
      }

      // Fetch current weather with timeout and retry
      WeatherData? currentWeather;
      for (int attempt = 1; attempt <= 3; attempt++) {
        try {
          Logger.info('Fetching current weather, attempt $attempt...');
          currentWeather = await _getCurrentWeather(locationParam).timeout(
            const Duration(seconds: 12),
            onTimeout: () {
              Logger.error('Current weather request timed out on attempt $attempt');
              return null;
            },
          );
          
          if (currentWeather != null) {
            Logger.info('Successfully fetched current weather on attempt $attempt');
            break;
          }
        } catch (e) {
          Logger.error('Error fetching current weather on attempt $attempt: $e');
          if (attempt < 3) {
            await Future.delayed(Duration(seconds: attempt * 2));
          }
        }
      }
      
      // Fetch 5-day forecast with timeout and retry
      WeatherData? forecast;
      for (int attempt = 1; attempt <= 2; attempt++) {
        try {
          Logger.info('Fetching forecast, attempt $attempt...');
          forecast = await _getForecast(locationParam).timeout(
            const Duration(seconds: 12),
            onTimeout: () {
              Logger.error('Forecast request timed out on attempt $attempt');
              return null;
            },
          );
          
          if (forecast != null) {
            Logger.info('Successfully fetched forecast on attempt $attempt');
            break;
          }
        } catch (e) {
          Logger.error('Error fetching forecast on attempt $attempt: $e');
          if (attempt < 2) {
            await Future.delayed(Duration(seconds: attempt * 2));
          }
        }
      }
      
      if (currentWeather != null) {
        WeatherData weatherData;
        
        if (forecast != null) {
          weatherData = WeatherData(
          location: currentWeather.location,
          current: currentWeather.current,
          daily: forecast.daily,
          hourly: forecast.hourly,
        );
        } else {
          // If forecast fails, create a minimal weather data with just current weather
          weatherData = WeatherData(
            location: currentWeather.location,
            current: currentWeather.current,
            daily: [], // Empty daily forecast
            hourly: [], // Empty hourly forecast
          );
        }

        // Cache the data
        await _cacheWeatherData(weatherData);
        
        Logger.info('Weather data fetched successfully for: ${weatherData.location.name}');
        return weatherData;
      } else {
        Logger.error('Failed to fetch weather data - currentWeather: ${currentWeather != null}, forecast: ${forecast != null}');
        
        // Try with a hardcoded fallback
        Logger.warning('Both current weather and forecast failed, trying hardcoded fallback...');
        try {
          final fallbackWeather = await _getCurrentWeather('q=London,UK').timeout(
            const Duration(seconds: 10),
            onTimeout: () {
              Logger.error('Fallback weather request timed out');
              return null;
            },
          );
          if (fallbackWeather != null) {
            Logger.info('Using fallback weather data');
            return fallbackWeather;
          }
        } catch (e) {
          Logger.error('Fallback weather request failed: $e');
        }
      }
    } catch (e) {
      Logger.error('Error fetching weather data: $e');
    }
    
    return null;
  }

  /// Get real-time location coordinates
  Future<Map<String, double>?> _getRealTimeLocation() async {
    try {
      if (_locationService != null) {
        Logger.info('Attempting to get real-time location...');
        
        // First check if location service is enabled
        if (!_locationService!.isLocationEnabled) {
          Logger.warning('Location service not enabled, attempting to reinitialize...');
          await _locationService!.reinitializeLocationService();
          
          // Wait a bit for initialization
          await Future.delayed(const Duration(seconds: 2));
        }
        
        // Try to get location with retry logic
        for (int attempt = 1; attempt <= 3; attempt++) {
          try {
            Logger.info('Location attempt $attempt...');
            final position = await _locationService!.getCurrentLocation();
            
            if (position != null) {
              Logger.info('Successfully obtained real-time location on attempt $attempt: ${position.latitude}, ${position.longitude}');
              return {
                'latitude': position.latitude,
                'longitude': position.longitude,
              };
            } else {
              Logger.warning('Location service returned null on attempt $attempt');
              
              // Try to force get fresh location
              if (attempt == 2) {
                Logger.info('Attempting to force get fresh location...');
                final freshPosition = await _locationService!.forceGetCurrentLocation();
                if (freshPosition != null) {
                  Logger.info('Successfully obtained fresh location: ${freshPosition.latitude}, ${freshPosition.longitude}');
                  return {
                    'latitude': freshPosition.latitude,
                    'longitude': freshPosition.longitude,
                  };
                }
              }
            }
          } catch (e) {
            Logger.warning('Location attempt $attempt failed: $e');
            if (attempt == 1) {
              // On first failure, try to reinitialize location service
              try {
                await _locationService!.reinitializeLocationService();
                Logger.info('Location service reinitialized, retrying...');
                await Future.delayed(const Duration(seconds: 2));
              } catch (reinitError) {
                Logger.error('Failed to reinitialize location service: $reinitError');
              }
            }
          }
        }
        
        Logger.warning('Failed to get real-time location after multiple attempts');
      } else {
        Logger.warning('Location service not available');
      }
    } catch (e) {
      Logger.error('Failed to get real-time location: $e');
    }
    return null;
  }

  /// Force refresh location and get weather
  Future<WeatherData?> forceRefreshLocationWeather() async {
    try {
      Logger.info('Forcing location refresh and weather update...');
      
      // Clear location cache first
      await _locationService?.clearLocationCache();
      
      // Force get fresh location
      if (_locationService != null) {
        final position = await _locationService!.forceGetCurrentLocation();
        if (position != null) {
          Logger.info('Fresh location obtained: ${position.latitude}, ${position.longitude}');
          return await getWeatherData(
            lat: position.latitude,
            lon: position.longitude,
          );
        } else {
          Logger.warning('Failed to get fresh location, using default location');
        }
      }
      
      // Fallback to default location
      final defaultLocation = await _getDefaultLocation();
      return await getWeatherData(cityName: defaultLocation);
    } catch (e) {
      Logger.error('Error in force refresh location weather: $e');
      return null;
    }
  }

  /// Get current weather
  Future<WeatherData?> _getCurrentWeather(String locationParam) async {
    try {
      final response = await _dio.get(
        '$_baseUrl/weather?$locationParam&appid=$_apiKey&units=metric',
      );

      if (response.statusCode == 200) {
        final data = response.data;
        
        final location = Location(
          name: data['name'] ?? 'Unknown',
          country: data['sys']['country'] ?? 'Unknown',
          lat: (data['coord']['lat'] as num).toDouble(),
          lon: (data['coord']['lon'] as num).toDouble(),
          timezone: data['timezone']?.toString() ?? 'UTC',
        );

        final current = CurrentWeather(
          temperature: (data['main']['temp'] as num).toDouble(),
          feelsLike: (data['main']['feels_like'] as num).toDouble(),
          humidity: data['main']['humidity'] as int,
          windSpeed: (data['wind']['speed'] as num).toDouble(),
          description: data['weather'][0]['description'] as String,
          icon: data['weather'][0]['icon'] as String,
          pressure: data['main']['pressure'] as int,
          visibility: (data['visibility'] as num).toInt(),
          timestamp: DateTime.now(),
        );

        return WeatherData(
          location: location,
          current: current,
          daily: [],
          hourly: [],
        );
      }
    } catch (e) {
      Logger.error('Error fetching current weather: $e');
    }
    
    return null;
  }

  /// Get 5-day forecast
  Future<WeatherData?> _getForecast(String locationParam) async {
    try {
      final response = await _dio.get(
        '$_baseUrl/forecast?$locationParam&appid=$_apiKey&units=metric',
      );

      if (response.statusCode == 200) {
        final data = response.data;
        
        final location = Location(
          name: data['city']['name'] ?? 'Unknown',
          country: data['city']['country'] ?? 'Unknown',
          lat: (data['city']['coord']['lat'] as num).toDouble(),
          lon: (data['city']['coord']['lon'] as num).toDouble(),
          timezone: data['city']['timezone']?.toString() ?? 'UTC',
        );

        // Process hourly forecasts (3-hour intervals)
        final hourly = <HourlyForecast>[];
        final daily = <DailyForecast>[];
        final dailyMap = <String, List<dynamic>>{};

        for (final item in data['list']) {
          final dt = DateTime.fromMillisecondsSinceEpoch(item['dt'] * 1000);
          final dateKey = '${dt.year}-${dt.month.toString().padLeft(2, '0')}-${dt.day.toString().padLeft(2, '0')}';
          
          // Add to hourly list (limit to 24 hours)
          if (hourly.length < 8) {
            hourly.add(HourlyForecast(
              time: dt,
              temperature: (item['main']['temp'] as num).toDouble(),
              description: item['weather'][0]['description'] as String,
              icon: item['weather'][0]['icon'] as String,
              humidity: item['main']['humidity'] as int,
            ));
          }

          // Group by day for daily forecast
          if (!dailyMap.containsKey(dateKey)) {
            dailyMap[dateKey] = [];
          }
          dailyMap[dateKey]!.add(item);
        }

        // Create daily forecasts (max 5 days)
        int dayCount = 0;
        for (final entry in dailyMap.entries) {
          if (dayCount >= 5) break;
          
          final items = entry.value;
          if (items.isNotEmpty) {
            final firstItem = items.first;
            final dt = DateTime.fromMillisecondsSinceEpoch(firstItem['dt'] * 1000);
            
            // Calculate min/max temperatures
            double maxTemp = double.negativeInfinity;
            double minTemp = double.infinity;
            
            for (final item in items) {
              final temp = (item['main']['temp'] as num).toDouble();
              if (temp > maxTemp) maxTemp = temp;
              if (temp < minTemp) minTemp = temp;
            }

            daily.add(DailyForecast(
              date: dt,
              maxTemp: maxTemp,
              minTemp: minTemp,
              description: firstItem['weather'][0]['description'] as String,
              icon: firstItem['weather'][0]['icon'] as String,
              humidity: firstItem['main']['humidity'] as int,
              windSpeed: (firstItem['wind']['speed'] as num).toDouble(),
            ));
            
            dayCount++;
          }
        }

        return WeatherData(
          location: location,
          current: CurrentWeather(
            temperature: 0, // Will be overridden by current weather
            feelsLike: 0,
            humidity: 0,
            windSpeed: 0,
            description: '',
            icon: '',
            pressure: 0,
            visibility: 0,
            timestamp: DateTime.now(),
          ),
          daily: daily,
          hourly: hourly,
        );
      }
    } catch (e) {
      Logger.error('Error fetching forecast: $e');
    }
    
    return null;
  }

  /// Cache weather data
  Future<void> _cacheWeatherData(WeatherData weatherData) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_cacheKey, jsonEncode(weatherData.toJson()));
      await prefs.setInt(_cacheTimestampKey, DateTime.now().millisecondsSinceEpoch);
    } catch (e) {
      Logger.error('Error caching weather data: $e');
    }
  }

  /// Get cached weather data if it's still valid
  Future<WeatherData?> _getCachedWeatherData() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final cachedJson = prefs.getString(_cacheKey);
      final timestamp = prefs.getInt(_cacheTimestampKey);
      
      if (cachedJson != null && timestamp != null) {
        final cacheTime = DateTime.fromMillisecondsSinceEpoch(timestamp);
        final now = DateTime.now();
        
        // Check if cache is still valid
        if (now.difference(cacheTime) < _cacheDuration) {
          final data = jsonDecode(cachedJson);
          return WeatherData.fromJson(data);
        }
      }
    } catch (e) {
      Logger.error('Error reading cached weather data: $e');
    }
    
    return null;
  }

  /// Clear cached weather data
  Future<void> clearCache() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_cacheKey);
      await prefs.remove(_cacheTimestampKey);
      Logger.info('Weather cache cleared');
    } catch (e) {
      Logger.error('Error clearing weather cache: $e');
    }
  }

  /// Get weather icon URL
  String getWeatherIconUrl(String iconCode) {
    return 'https://openweathermap.org/img/wn/$iconCode@2x.png';
  }

  /// Get weather icon for Flutter
  String getWeatherIcon(String iconCode) {
    // Map OpenWeatherMap icons to Flutter icons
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

  /// Get current default location
  Future<String> get defaultLocation async => await _getDefaultLocation();

  /// Set a new default location (saves to settings)
  Future<void> setDefaultLocation(String newLocation) async {
    try {
      if (_container != null) {
        final settingsNotifier = _container!.read(settingsProvider.notifier);
        final currentSettings = _container!.read(settingsProvider);
        final updatedPreferences = currentSettings.appPreferences.copyWith(defaultLocation: newLocation);
        await settingsNotifier.updateAppPreferences(updatedPreferences);
        
        // Clear weather cache when location changes
        await clearCache();
        
        Logger.info('Default location saved to settings: $newLocation');
      }
    } catch (e) {
      Logger.error('Failed to save default location: $e');
    }
  }

  /// Start real-time weather updates
  Future<void> startRealTimeUpdates({
    Function(WeatherData)? onWeatherUpdate,
    Function(String)? onError,
  }) async {
    if (_isRealTimeEnabled) {
      Logger.info('Real-time updates already running');
      return;
    }

    try {
      _isRealTimeEnabled = true;
      
      // Initial weather fetch
      final initialWeather = await getWeatherData();
      if (initialWeather != null) {
        _lastWeatherData = initialWeather;
        onWeatherUpdate?.call(initialWeather);
      }

      // Set up periodic updates
      _updateTimer = Timer.periodic(_realTimeUpdateInterval, (timer) async {
        if (!_isRealTimeEnabled) {
          timer.cancel();
          return;
        }

        try {
          final weatherData = await getWeatherData();
          if (weatherData != null) {
            _lastWeatherData = weatherData;
            onWeatherUpdate?.call(weatherData);
            Logger.info('Real-time weather update completed');
          }
        } catch (e) {
          onError?.call('Real-time update failed: $e');
          Logger.error('Real-time weather update error: $e');
        }
      });

      Logger.info('Real-time weather updates started');
    } catch (e) {
      _isRealTimeEnabled = false;
      onError?.call('Failed to start real-time updates: $e');
      Logger.error('Failed to start real-time weather updates: $e');
    }
  }

  /// Stop real-time weather updates
  void stopRealTimeUpdates() {
    _isRealTimeEnabled = false;
    _updateTimer?.cancel();
    Logger.info('Real-time weather updates stopped');
  }

  /// Get real-time weather data (if available)
  WeatherData? get realTimeWeatherData => _lastWeatherData;

  /// Check if real-time updates are enabled
  bool get isRealTimeEnabled => _isRealTimeEnabled;

  /// Reinitialize location service
  Future<void> reinitializeLocationService() async {
    try {
      if (_locationService != null) {
        await _locationService!.reinitializeLocationService();
        Logger.info('Location service reinitialized from weather service');
      }
    } catch (e) {
      Logger.error('Failed to reinitialize location service: $e');
    }
  }

  /// Get location service status
  Map<String, dynamic>? get locationServiceStatus {
    return _locationService?.locationStatus;
  }

  /// Get location service enabled status
  bool get isLocationEnabled => _locationService?.isLocationEnabled ?? false;

  /// Get location error (if any)
  String? get locationError => _locationService?.locationError;

  /// Clear location error
  void clearLocationError() {
    _locationService?.clearLocationError();
  }

  /// Get current location coordinates
  Map<String, double>? get currentLocationCoordinates => _locationService?.locationCoordinates;

  /// Get location accuracy
  double? get locationAccuracy => _locationService?.locationAccuracy;

  /// Get formatted location string
  String get formattedLocation => _locationService?.formattedLocation ?? 'Location unavailable';

  /// Check if location is recent
  bool get isLocationRecent => _locationService?.isLocationRecent ?? false;

  /// Clear all caches
  Future<void> clearAllCaches() async {
    await clearCache();
    await _locationService?.clearLocationCache();
    Logger.info('All caches cleared');
  }

  /// Dispose resources
  void dispose() {
    stopRealTimeUpdates();
    _locationService?.dispose();
  }
} 