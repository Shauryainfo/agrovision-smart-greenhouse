import 'dart:convert';
import 'dart:io';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hive/hive.dart';
import 'package:path_provider/path_provider.dart';
import '../config/app_config.dart';
import '../utils/logger.dart';

/// Cache service for offline data persistence and management
class CacheService {
  static final CacheService _instance = CacheService._internal();
  factory CacheService() => _instance;
  CacheService._internal();

  late Box<String> _cacheBox;
  late Box<Map> _dataBox;
  late SharedPreferences _prefs;
  bool _isInitialized = false;

  /// Initialize cache service
  Future<void> initialize() async {
    if (_isInitialized) return;

    try {
      // Initialize Hive
      final appDocumentDir = await getApplicationDocumentsDirectory();
      Hive.init(appDocumentDir.path);

      // Open cache boxes
      _cacheBox = await Hive.openBox<String>('cache');
      _dataBox = await Hive.openBox<Map>('data');

      // Initialize SharedPreferences
      _prefs = await SharedPreferences.getInstance();

      _isInitialized = true;
      Logger.info('Cache service initialized successfully');
    } catch (e, stackTrace) {
      Logger.error(
        'Failed to initialize cache service',
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  /// Store data in cache with expiration
  Future<void> setData(
      String key,
      dynamic data, {
        Duration? expiration,
        String? category,
      }) async {
    if (!_isInitialized) await initialize();

    try {
      final cacheEntry = CacheEntry(
        data: data,
        timestamp: DateTime.now(),
        expiration: expiration ?? AppConfig.cacheExpiry,
        category: category,
      );

      await _cacheBox.put(key, jsonEncode(cacheEntry.toJson()));
      Logger.info('Data cached: $key');
    } catch (e, stackTrace) {
      Logger.error(
        'Error caching data',
        error: e,
        stackTrace: stackTrace,
      );
    }
  }

  /// Get data from cache
  Future<T?> getData<T>(String key) async {
    if (!_isInitialized) await initialize();

    try {
      final cachedData = _cacheBox.get(key);
      if (cachedData == null) return null;

      final cacheEntry = CacheEntry.fromJson(jsonDecode(cachedData));

      // Check if data is expired
      if (cacheEntry.isExpired) {
        await _cacheBox.delete(key);
        Logger.info('Expired cache entry removed: $key');
        return null;
      }

      return cacheEntry.data as T;
    } catch (e, stackTrace) {
      Logger.error(
        'Error retrieving cached data',
        error: e,
        stackTrace: stackTrace,
      );
      return null;
    }
  }

  /// Check if data exists in cache and is not expired
  Future<bool> hasData(String key) async {
    if (!_isInitialized) await initialize();

    try {
      final cachedData = _cacheBox.get(key);
      if (cachedData == null) return false;

      final cacheEntry = CacheEntry.fromJson(jsonDecode(cachedData));
      return !cacheEntry.isExpired;
    } catch (e) {
      return false;
    }
  }

  /// Remove data from cache
  Future<void> removeData(String key) async {
    if (!_isInitialized) await initialize();

    try {
      await _cacheBox.delete(key);
      Logger.info('Cache entry removed: $key');
    } catch (e, stackTrace) {
      Logger.error(
        'Error removing cache entry',
        error: e,
        stackTrace: stackTrace,
      );
    }
  }

  /// Clear all cache data
  Future<void> clearCache() async {
    if (!_isInitialized) await initialize();

    try {
      await _cacheBox.clear();
      await _dataBox.clear();
      Logger.info('Cache cleared successfully');
    } catch (e, stackTrace) {
      Logger.error(
        'Error clearing cache',
        error: e,
        stackTrace: stackTrace,
      );
    }
  }

  /// Clear cache by category
  Future<void> clearCacheByCategory(String category) async {
    if (!_isInitialized) await initialize();

    try {
      final keysToRemove = <String>[];

      for (final key in _cacheBox.keys) {
        final cachedData = _cacheBox.get(key);
        if (cachedData != null) {
          final cacheEntry = CacheEntry.fromJson(jsonDecode(cachedData));
          if (cacheEntry.category == category) {
            keysToRemove.add(key);
          }
        }
      }

      for (final key in keysToRemove) {
        await _cacheBox.delete(key);
      }

      Logger.info('Cache cleared for category: $category');
    } catch (e, stackTrace) {
      Logger.error(
        'Error clearing cache by category',
        error: e,
        stackTrace: stackTrace,
      );
    }
  }

  /// Get cache statistics
  Future<CacheStats> getCacheStats() async {
    if (!_isInitialized) await initialize();

    try {
      int totalEntries = 0;
      int expiredEntries = 0;
      int validEntries = 0;
      int totalSize = 0;

      for (final key in _cacheBox.keys) {
        totalEntries++;
        final cachedData = _cacheBox.get(key);
        if (cachedData != null) {
          totalSize += cachedData.length;
          final cacheEntry = CacheEntry.fromJson(jsonDecode(cachedData));
          if (cacheEntry.isExpired) {
            expiredEntries++;
          } else {
            validEntries++;
          }
        }
      }

      return CacheStats(
        totalEntries: totalEntries,
        validEntries: validEntries,
        expiredEntries: expiredEntries,
        totalSize: totalSize,
        lastCleanup: _prefs.getInt('last_cache_cleanup'),
      );
    } catch (e, stackTrace) {
      Logger.error(
        'Error getting cache stats',
        error: e,
        stackTrace: stackTrace,
      );
      return CacheStats();
    }
  }

  /// Clean up expired cache entries
  Future<void> cleanupExpiredEntries() async {
    if (!_isInitialized) await initialize();

    try {
      final keysToRemove = <String>[];

      for (final key in _cacheBox.keys) {
        final cachedData = _cacheBox.get(key);
        if (cachedData != null) {
          final cacheEntry = CacheEntry.fromJson(jsonDecode(cachedData));
          if (cacheEntry.isExpired) {
            keysToRemove.add(key);
          }
        }
      }

      for (final key in keysToRemove) {
        await _cacheBox.delete(key);
      }

      await _prefs.setInt('last_cache_cleanup', DateTime.now().millisecondsSinceEpoch);
      Logger.info('Cleaned up ${keysToRemove.length} expired cache entries');
    } catch (e, stackTrace) {
      Logger.error(
        'Error cleaning up expired entries',
        error: e,
        stackTrace: stackTrace,
      );
    }
  }

  /// Store complex data objects
  Future<void> setComplexData(String key, Map<String, dynamic> data) async {
    if (!_isInitialized) await initialize();

    try {
      await _dataBox.put(key, data);
      Logger.info('Complex data stored: $key');
    } catch (e, stackTrace) {
      Logger.error(
        'Error storing complex data',
        error: e,
        stackTrace: stackTrace,
      );
    }
  }

  /// Get complex data objects
  Future<Map<String, dynamic>?> getComplexData(String key) async {
    if (!_isInitialized) await initialize();

    try {
      final data = _dataBox.get(key);
      return data?.cast<String, dynamic>();
    } catch (e, stackTrace) {
      Logger.error(
        'Error retrieving complex data',
        error: e,
        stackTrace: stackTrace,
      );
      return null;
    }
  }

  /// Store user preferences
  Future<void> setPreference(String key, dynamic value) async {
    if (!_isInitialized) await initialize();

    try {
      if (value is String) {
        await _prefs.setString(key, value);
      } else if (value is int) {
        await _prefs.setInt(key, value);
      } else if (value is double) {
        await _prefs.setDouble(key, value);
      } else if (value is bool) {
        await _prefs.setBool(key, value);
      } else if (value is List<String>) {
        await _prefs.setStringList(key, value);
      }
      Logger.info('Preference stored: $key');
    } catch (e, stackTrace) {
      Logger.error(
        'Error storing preference',
        error: e,
        stackTrace: stackTrace,
      );
    }
  }

  /// Get user preference
  T? getPreference<T>(String key) {
    try {
      return _prefs.get(key) as T?;
    } catch (e, stackTrace) {
      Logger.error(
        'Error retrieving preference',
        error: e,
        stackTrace: stackTrace,
      );
      return null;
    }
  }

  /// Remove user preference
  Future<void> removePreference(String key) async {
    if (!_isInitialized) await initialize();

    try {
      await _prefs.remove(key);
      Logger.info('Preference removed: $key');
    } catch (e, stackTrace) {
      Logger.error(
        'Error removing preference',
        error: e,
        stackTrace: stackTrace,
      );
    }
  }

  /// Store offline data for synchronization
  Future<void> storeOfflineData(String operation, Map<String, dynamic> data) async {
    if (!_isInitialized) await initialize();

    try {
      final offlineEntry = OfflineEntry(
        operation: operation,
        data: data,
        timestamp: DateTime.now(),
        id: DateTime.now().millisecondsSinceEpoch.toString(),
      );

      final offlineData = await getComplexData('offline_queue') ?? {};
      final queue = List<Map<String, dynamic>>.from(offlineData['queue'] ?? []);
      queue.add(offlineEntry.toJson());

      await setComplexData('offline_queue', {'queue': queue});
      Logger.info('Offline data stored: $operation');
    } catch (e, stackTrace) {
      Logger.error(
        'Error storing offline data',
        error: e,
        stackTrace: stackTrace,
      );
    }
  }

  /// Get offline data queue
  Future<List<OfflineEntry>> getOfflineQueue() async {
    if (!_isInitialized) await initialize();

    try {
      final offlineData = await getComplexData('offline_queue') ?? {};
      final queue = List<Map<String, dynamic>>.from(offlineData['queue'] ?? []);

      return queue.map((entry) => OfflineEntry.fromJson(entry)).toList();
    } catch (e, stackTrace) {
      Logger.error(
        'Error getting offline queue',
        error: e,
        stackTrace: stackTrace,
      );
      return [];
    }
  }

  /// Clear offline queue
  Future<void> clearOfflineQueue() async {
    if (!_isInitialized) await initialize();

    try {
      await setComplexData('offline_queue', {'queue': []});
      Logger.info('Offline queue cleared');
    } catch (e, stackTrace) {
      Logger.error(
        'Error clearing offline queue',
        error: e,
        stackTrace: stackTrace,
      );
    }
  }

  /// Check if device is online
  Future<bool> isOnline() async {
    try {
      final result = await InternetAddress.lookup('google.com');
      return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
    } on SocketException catch (_) {
      return false;
    }
  }

  /// Dispose cache service
  Future<void> dispose() async {
    if (_isInitialized) {
      await _cacheBox.close();
      await _dataBox.close();
      _isInitialized = false;
      Logger.info('Cache service disposed');
    }
  }
}

/// Cache entry model
class CacheEntry {
  final dynamic data;
  final DateTime timestamp;
  final Duration expiration;
  final String? category;

  CacheEntry({
    required this.data,
    required this.timestamp,
    required this.expiration,
    this.category,
  });

  bool get isExpired {
    return DateTime.now().isAfter(timestamp.add(expiration));
  }

  Map<String, dynamic> toJson() {
    return {
      'data': data,
      'timestamp': timestamp.toIso8601String(),
      'expiration': expiration.inMilliseconds,
      'category': category,
    };
  }

  factory CacheEntry.fromJson(Map<String, dynamic> json) {
    return CacheEntry(
      data: json['data'],
      timestamp: DateTime.parse(json['timestamp']),
      expiration: Duration(milliseconds: json['expiration']),
      category: json['category'],
    );
  }
}

/// Offline entry model
class OfflineEntry {
  final String operation;
  final Map<String, dynamic> data;
  final DateTime timestamp;
  final String id;

  OfflineEntry({
    required this.operation,
    required this.data,
    required this.timestamp,
    required this.id,
  });

  Map<String, dynamic> toJson() {
    return {
      'operation': operation,
      'data': data,
      'timestamp': timestamp.toIso8601String(),
      'id': id,
    };
  }

  factory OfflineEntry.fromJson(Map<String, dynamic> json) {
    return OfflineEntry(
      operation: json['operation'],
      data: Map<String, dynamic>.from(json['data']),
      timestamp: DateTime.parse(json['timestamp']),
      id: json['id'],
    );
  }
}

/// Cache statistics model
class CacheStats {
  final int totalEntries;
  final int validEntries;
  final int expiredEntries;
  final int totalSize;
  final int? lastCleanup;

  CacheStats({
    this.totalEntries = 0,
    this.validEntries = 0,
    this.expiredEntries = 0,
    this.totalSize = 0,
    this.lastCleanup,
  });

  double get cleanupPercentage {
    if (totalEntries == 0) return 0.0;
    return (expiredEntries / totalEntries) * 100;
  }

  String get formattedSize {
    if (totalSize < 1024) return '${totalSize}B';
    if (totalSize < 1024 * 1024) return '${(totalSize / 1024).toStringAsFixed(1)}KB';
    return '${(totalSize / (1024 * 1024)).toStringAsFixed(1)}MB';
  }
}