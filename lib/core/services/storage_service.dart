import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../config/app_config.dart';
import '../utils/logger.dart';

class StorageService {
  static SharedPreferences? _prefs;
  static const FlutterSecureStorage _secureStorage = FlutterSecureStorage(
    aOptions: AndroidOptions(
      encryptedSharedPreferences: true,
    ),
    iOptions: IOSOptions(
      accessibility: KeychainAccessibility.first_unlock_this_device,
    ),
  );

  static Future<void> init() async {
    try {
      _prefs = await SharedPreferences.getInstance();
      Logger.info('Storage service initialized');
    } catch (e, stackTrace) {
      Logger.error(
        'Failed to initialize storage service',
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  // Regular storage methods
  static Future<bool> setString(String key, String value) async {
    try {
      return await _prefs?.setString(key, value) ?? false;
    } catch (e, stackTrace) {
      Logger.error(
        'Failed to set string: $key',
        error: e,
        stackTrace: stackTrace,
      );
      return false;
    }
  }

  static String? getString(String key, [String? defaultValue]) {
    try {
      return _prefs?.getString(key) ?? defaultValue;
    } catch (e, stackTrace) {
      Logger.error(
        'Failed to get string: $key',
        error: e,
        stackTrace: stackTrace,
      );
      return defaultValue;
    }
  }

  static Future<bool> setInt(String key, int value) async {
    try {
      return await _prefs?.setInt(key, value) ?? false;
    } catch (e, stackTrace) {
      Logger.error(
        'Failed to set int: $key',
        error: e,
        stackTrace: stackTrace,
      );
      return false;
    }
  }

  static int? getInt(String key, [int? defaultValue]) {
    try {
      return _prefs?.getInt(key) ?? defaultValue;
    } catch (e, stackTrace) {
      Logger.error(
        'Failed to get int: $key',
        error: e,
        stackTrace: stackTrace,
      );
      return defaultValue;
    }
  }

  static Future<bool> setBool(String key, bool value) async {
    try {
      return await _prefs?.setBool(key, value) ?? false;
    } catch (e, stackTrace) {
      Logger.error(
        'Failed to set bool: $key',
        error: e,
        stackTrace: stackTrace,
      );
      return false;
    }
  }

  static bool? getBool(String key, [bool? defaultValue]) {
    try {
      return _prefs?.getBool(key) ?? defaultValue;
    } catch (e, stackTrace) {
      Logger.error(
        'Failed to get bool: $key',
        error: e,
        stackTrace: stackTrace,
      );
      return defaultValue;
    }
  }

  static Future<bool> setDouble(String key, double value) async {
    try {
      return await _prefs?.setDouble(key, value) ?? false;
    } catch (e, stackTrace) {
      Logger.error(
        'Failed to set double: $key',
        error: e,
        stackTrace: stackTrace,
      );
      return false;
    }
  }

  static double? getDouble(String key, [double? defaultValue]) {
    try {
      return _prefs?.getDouble(key) ?? defaultValue;
    } catch (e, stackTrace) {
      Logger.error(
        'Failed to get double: $key',
        error: e,
        stackTrace: stackTrace,
      );
      return defaultValue;
    }
  }

  static Future<bool> setStringList(String key, List<String> value) async {
    try {
      return await _prefs?.setStringList(key, value) ?? false;
    } catch (e, stackTrace) {
      Logger.error(
        'Failed to set string list: $key',
        error: e,
        stackTrace: stackTrace,
      );
      return false;
    }
  }

  static List<String>? getStringList(String key, [List<String>? defaultValue]) {
    try {
      return _prefs?.getStringList(key) ?? defaultValue;
    } catch (e, stackTrace) {
      Logger.error(
        'Failed to get string list: $key',
        error: e,
        stackTrace: stackTrace,
      );
      return defaultValue;
    }
  }

  static Future<bool> setObject(String key, Map<String, dynamic> value) async {
    try {
      final jsonString = jsonEncode(value);
      return await setString(key, jsonString);
    } catch (e, stackTrace) {
      Logger.error(
        'Failed to set object: $key',
        error: e,
        stackTrace: stackTrace,
      );
      return false;
    }
  }

  static Map<String, dynamic>? getObject(String key, [Map<String, dynamic>? defaultValue]) {
    try {
      final jsonString = getString(key);
      if (jsonString == null) return defaultValue;
      return jsonDecode(jsonString) as Map<String, dynamic>;
    } catch (e, stackTrace) {
      Logger.error(
        'Failed to get object: $key',
        error: e,
        stackTrace: stackTrace,
      );
      return defaultValue;
    }
  }

  static Future<bool> remove(String key) async {
    try {
      return await _prefs?.remove(key) ?? false;
    } catch (e, stackTrace) {
      Logger.error(
        'Failed to remove key: $key',
        error: e,
        stackTrace: stackTrace,
      );
      return false;
    }
  }

  static Future<bool> clear() async {
    try {
      return await _prefs?.clear() ?? false;
    } catch (e, stackTrace) {
      Logger.error(
        'Failed to clear storage',
        error: e,
        stackTrace: stackTrace,
      );
      return false;
    }
  }

  static bool containsKey(String key) {
    try {
      return _prefs?.containsKey(key) ?? false;
    } catch (e, stackTrace) {
      Logger.error(
        'Failed to check key: $key',
        error: e,
        stackTrace: stackTrace,
      );
      return false;
    }
  }

  // Secure storage methods
  static Future<void> setSecureString(String key, String value) async {
    try {
      await _secureStorage.write(key: key, value: value);
    } catch (e, stackTrace) {
      Logger.error(
        'Failed to set secure string: $key',
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  static Future<String?> getSecureString(String key) async {
    try {
      return await _secureStorage.read(key: key);
    } catch (e, stackTrace) {
      Logger.error(
        'Failed to get secure string: $key',
        error: e,
        stackTrace: stackTrace,
      );
      return null;
    }
  }

  static Future<void> setSecureObject(String key, Map<String, dynamic> value) async {
    try {
      final jsonString = jsonEncode(value);
      await setSecureString(key, jsonString);
    } catch (e, stackTrace) {
      Logger.error(
        'Failed to set secure object: $key',
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  static Future<Map<String, dynamic>?> getSecureObject(String key) async {
    try {
      final jsonString = await getSecureString(key);
      if (jsonString == null) return null;
      return jsonDecode(jsonString) as Map<String, dynamic>;
    } catch (e, stackTrace) {
      Logger.error(
        'Failed to get secure object: $key',
        error: e,
        stackTrace: stackTrace,
      );
      return null;
    }
  }

  static Future<void> removeSecure(String key) async {
    try {
      await _secureStorage.delete(key: key);
    } catch (e, stackTrace) {
      Logger.error(
        'Failed to remove secure key: $key',
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  static Future<void> clearSecure() async {
    try {
      await _secureStorage.deleteAll();
    } catch (e, stackTrace) {
      Logger.error(
        'Failed to clear secure storage',
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  static Future<bool> containsSecureKey(String key) async {
    try {
      return await _secureStorage.containsKey(key: key);
    } catch (e, stackTrace) {
      Logger.error(
        'Failed to check secure key: $key',
        error: e,
        stackTrace: stackTrace,
      );
      return false;
    }
  }

  // Convenience methods for app-specific keys
  static Future<void> setAuthToken(String token) async {
    await setSecureString(AppConfig.tokenKey, token);
  }

  static Future<String?> getAuthToken() async => await getSecureString(AppConfig.tokenKey);

  static Future<void> setRefreshToken(String token) async {
    await setSecureString(AppConfig.refreshTokenKey, token);
  }

  static Future<String?> getRefreshToken() async => await getSecureString(AppConfig.refreshTokenKey);

  static Future<void> setUserData(Map<String, dynamic> userData) async {
    await setSecureObject(AppConfig.userKey, userData);
  }

  static Future<Map<String, dynamic>?> getUserData() async => await getSecureObject(AppConfig.userKey);

  static Future<void> clearAuthData() async {
    await removeSecure(AppConfig.tokenKey);
    await removeSecure(AppConfig.refreshTokenKey);
    await removeSecure(AppConfig.userKey);
  }

  static Future<void> setAppSettings(Map<String, dynamic> settings) async {
    await setObject(AppConfig.settingsKey, settings);
  }

  static Map<String, dynamic>? getAppSettings() => getObject(AppConfig.settingsKey);
}