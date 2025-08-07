import 'dart:async';
import 'dart:convert';
import 'package:geolocator/geolocator.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../utils/logger.dart';

class LocationService {
  static const String _lastLocationKey = 'last_location';
  static const String _lastLocationTimeKey = 'last_location_time';
  static const Duration _locationCacheDuration = Duration(minutes: 5);
  static const Duration _locationUpdateInterval = Duration(minutes: 10);
  
  final GeolocatorPlatform _geolocator = GeolocatorPlatform.instance;
  Timer? _locationTimer;
  StreamSubscription<Position>? _locationSubscription;
  
  // Current location state
  Position? _currentPosition;
  bool _isLocationEnabled = false;
  String? _locationError;
  bool _isInitialized = false;

  LocationService() {
    _initializeLocationService();
  }

  /// Initialize location service
  Future<void> _initializeLocationService() async {
    try {
      Logger.info('Initializing location service...');
      
      // Check if location services are enabled
      final serviceEnabled = await _geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        _locationError = 'Location services are disabled. Please enable GPS in device settings.';
        Logger.warning('Location services are disabled');
        return;
      }

      // Check location permissions
      LocationPermission permission = await _geolocator.checkPermission();
      Logger.info('Current location permission: $permission');
      
      if (permission == LocationPermission.denied) {
        Logger.info('Requesting location permission...');
        permission = await _geolocator.requestPermission();
        Logger.info('Permission result: $permission');
        
        if (permission == LocationPermission.denied) {
          _locationError = 'Location permissions are denied. Please grant location permission in app settings.';
          Logger.warning('Location permissions are denied');
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        _locationError = 'Location permissions are permanently denied. Please enable location access in device settings.';
        Logger.warning('Location permissions are permanently denied');
        return;
      }

      _isLocationEnabled = true;
      _isInitialized = true;
      Logger.info('Location service initialized successfully');
      
      // Load cached location
      await _loadCachedLocation();
      
      // Try to get initial location immediately
      await _getInitialLocation();
      
      // Start location updates
      await startLocationUpdates();
      
    } catch (e) {
      _locationError = 'Failed to initialize location service: $e';
      Logger.error('Location service initialization error: $e');
    }
  }

  /// Force reinitialize location service
  Future<void> reinitializeLocationService() async {
    Logger.info('Reinitializing location service...');
    _isInitialized = false;
    _isLocationEnabled = false;
    _locationError = null;
    await _initializeLocationService();
  }

  /// Start real-time location updates
  Future<void> startLocationUpdates() async {
    if (!_isLocationEnabled) {
      Logger.warning('Cannot start location updates: location service not enabled');
      return;
    }

    try {
      // Stop existing subscription if any
      await _locationSubscription?.cancel();
      
      // Use periodic location updates instead of continuous stream to avoid timeout issues
      _locationTimer = Timer.periodic(_locationUpdateInterval, (timer) async {
        if (_isLocationEnabled) {
          await _getCurrentLocation();
        }
      });

      // Get initial location immediately
      await _getCurrentLocation();

      Logger.info('Location updates started successfully (periodic mode)');
    } catch (e) {
      _locationError = 'Failed to start location updates: $e';
      Logger.error('Failed to start location updates: $e');
    }
  }

  /// Stop location updates
  Future<void> stopLocationUpdates() async {
    await _locationSubscription?.cancel();
    _locationTimer?.cancel();
    Logger.info('Location updates stopped');
  }

  /// Get current location (with caching)
  Future<Position?> getCurrentLocation() async {
    // Check if we have a recent cached location
    if (_currentPosition != null) {
      final timeSinceLastUpdate = DateTime.now().difference(_currentPosition!.timestamp);
      if (timeSinceLastUpdate < _locationCacheDuration) {
        Logger.info('Using cached location (${timeSinceLastUpdate.inSeconds}s old)');
        return _currentPosition;
      }
    }

    return await _getCurrentLocation();
  }

  /// Force get fresh location from GPS
  Future<Position?> forceGetCurrentLocation() async {
    Logger.info('Forcing fresh location acquisition...');
    return await _getCurrentLocation();
  }

  /// Get fresh location from GPS
  Future<Position?> _getCurrentLocation() async {
    if (!_isLocationEnabled) {
      Logger.warning('Location service not enabled');
      return null;
    }

    try {
      Logger.info('Requesting current position...');
      
      // Try with high accuracy first, then fallback to lower accuracy
      Position? position;
      
      try {
        position = await _geolocator.getCurrentPosition(
          locationSettings: const LocationSettings(
            accuracy: LocationAccuracy.high,
            timeLimit: Duration(seconds: 10),
          ),
        );
      } catch (e) {
        Logger.warning('High accuracy location failed, trying medium accuracy: $e');
        try {
          position = await _geolocator.getCurrentPosition(
            locationSettings: const LocationSettings(
              accuracy: LocationAccuracy.medium,
              timeLimit: Duration(seconds: 8),
            ),
          );
        } catch (e2) {
          Logger.warning('Medium accuracy location failed, trying low accuracy: $e2');
          position = await _geolocator.getCurrentPosition(
            locationSettings: const LocationSettings(
              accuracy: LocationAccuracy.low,
              timeLimit: Duration(seconds: 5),
            ),
          );
        }
      }

      if (position != null) {
        _updateCurrentLocation(position);
        return position;
      } else {
        _locationError = 'Unable to get location after multiple attempts';
        Logger.error('Unable to get location after multiple attempts');
        return null;
      }
    } catch (e) {
      _locationError = 'Failed to get current location: $e';
      Logger.error('Failed to get current location: $e');
      return null;
    }
  }

  /// Update current location and cache it
  void _updateCurrentLocation(Position position) {
    _currentPosition = position;
    _locationError = null; // Clear any previous errors
    _cacheLocation(position);
    Logger.info('Location updated: ${position.latitude}, ${position.longitude} (accuracy: ${position.accuracy}m)');
  }

  /// Cache location data
  Future<void> _cacheLocation(Position position) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final locationData = {
        'latitude': position.latitude,
        'longitude': position.longitude,
        'accuracy': position.accuracy,
        'timestamp': position.timestamp.millisecondsSinceEpoch,
      };
      await prefs.setString(_lastLocationKey, jsonEncode(locationData));
      await prefs.setInt(_lastLocationTimeKey, DateTime.now().millisecondsSinceEpoch);
      Logger.info('Location cached successfully');
    } catch (e) {
      Logger.error('Failed to cache location: $e');
    }
  }

  /// Load cached location
  Future<void> _loadCachedLocation() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final cachedLocationJson = prefs.getString(_lastLocationKey);
      final timestamp = prefs.getInt(_lastLocationTimeKey);

      if (cachedLocationJson != null && timestamp != null) {
        final cacheTime = DateTime.fromMillisecondsSinceEpoch(timestamp);
        final now = DateTime.now();

        if (now.difference(cacheTime) < _locationCacheDuration) {
          try {
            final locationData = jsonDecode(cachedLocationJson);
            Logger.info('Loaded cached location data: ${locationData['latitude']}, ${locationData['longitude']}');
          } catch (e) {
            Logger.error('Failed to parse cached location: $e');
          }
        } else {
          Logger.info('Cached location is too old, will fetch fresh location');
        }
      } else {
        Logger.info('No cached location found');
      }
    } catch (e) {
      Logger.error('Failed to load cached location: $e');
    }
  }

  /// Get initial location with retry logic
  Future<void> _getInitialLocation() async {
    try {
      Logger.info('Getting initial location...');
      
      // Try multiple times with different accuracy settings
      for (int attempt = 1; attempt <= 3; attempt++) {
        try {
          final position = await _geolocator.getCurrentPosition(
            locationSettings: LocationSettings(
              accuracy: attempt == 1 ? LocationAccuracy.high : 
                       attempt == 2 ? LocationAccuracy.medium : LocationAccuracy.low,
              timeLimit: Duration(seconds: 10 + (attempt * 5)), // Increase timeout for each attempt
            ),
          );
          
          _updateCurrentLocation(position);
          Logger.info('Initial location obtained on attempt $attempt: ${position.latitude}, ${position.longitude}');
          return;
        } catch (e) {
          Logger.warning('Initial location attempt $attempt failed: $e');
          if (attempt == 3) {
            Logger.error('All initial location attempts failed');
            _locationError = 'Failed to get initial location after multiple attempts';
          }
        }
      }
    } catch (e) {
      Logger.error('Error in initial location acquisition: $e');
    }
  }

  /// Get location status
  bool get isLocationEnabled => _isLocationEnabled;
  bool get isInitialized => _isInitialized;
  String? get locationError => _locationError;
  Position? get currentPosition => _currentPosition;

  /// Get location coordinates
  Map<String, double>? get locationCoordinates {
    if (_currentPosition == null) return null;
    return {
      'latitude': _currentPosition!.latitude,
      'longitude': _currentPosition!.longitude,
    };
  }

  /// Get location accuracy
  double? get locationAccuracy => _currentPosition?.accuracy;

  /// Get location timestamp
  DateTime? get locationTimestamp => _currentPosition?.timestamp;

  /// Check if location is recent (within cache duration)
  bool get isLocationRecent {
    if (_currentPosition == null) return false;
    final timeSinceUpdate = DateTime.now().difference(_currentPosition!.timestamp);
    return timeSinceUpdate < _locationCacheDuration;
  }

  /// Get formatted location string
  String get formattedLocation {
    if (_currentPosition == null) return 'Location unavailable';
    return '${_currentPosition!.latitude.toStringAsFixed(4)}, ${_currentPosition!.longitude.toStringAsFixed(4)}';
  }

  /// Get detailed location status for debugging
  Map<String, dynamic> get locationStatus {
    return {
      'isEnabled': _isLocationEnabled,
      'isInitialized': _isInitialized,
      'hasPosition': _currentPosition != null,
      'isRecent': isLocationRecent,
      'error': _locationError,
      'coordinates': locationCoordinates,
      'accuracy': locationAccuracy,
      'timestamp': locationTimestamp?.toIso8601String(),
      'formattedLocation': formattedLocation,
    };
  }

  /// Clear location cache
  Future<void> clearLocationCache() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_lastLocationKey);
      await prefs.remove(_lastLocationTimeKey);
      _currentPosition = null;
      Logger.info('Location cache cleared');
    } catch (e) {
      Logger.error('Failed to clear location cache: $e');
    }
  }

  /// Clear location error
  void clearLocationError() {
    _locationError = null;
    Logger.info('Location error cleared');
  }

  /// Dispose resources
  void dispose() {
    stopLocationUpdates();
  }
} 