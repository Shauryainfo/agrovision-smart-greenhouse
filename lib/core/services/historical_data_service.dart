import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../shared/models/weather_model.dart';
import '../../shared/models/greenhouse_model.dart';
import '../utils/logger.dart';

class HistoricalDataService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  
  // Collection names
  static const String _weatherCollection = 'historical_weather';
  static const String _greenhouseCollection = 'historical_greenhouse';
  static const String _analyticsCollection = 'historical_analytics';

  /// Store weather data for historical analysis
  Future<void> storeWeatherData(WeatherData weatherData, String location) async {
    try {
      final docId = '${location}_${weatherData.current.timestamp.millisecondsSinceEpoch}';
      
      await _firestore.collection(_weatherCollection).doc(docId).set({
        'id': docId,
        'timestamp': weatherData.current.timestamp,
        'location': location,
        'latitude': weatherData.location.lat,
        'longitude': weatherData.location.lon,
        'temperature': weatherData.current.temperature,
        'humidity': weatherData.current.humidity,
        'description': weatherData.current.description,
        'icon': weatherData.current.icon,
        'feelsLike': weatherData.current.feelsLike,
        'pressure': weatherData.current.pressure,
        'windSpeed': weatherData.current.windSpeed,
        'windDirection': 0, // Not available in current model
        'visibility': weatherData.current.visibility,
        'uvIndex': 0, // Not available in current model
        'precipitation': 0, // Not available in current model
        'weatherCondition': weatherData.current.description,
        'createdAt': FieldValue.serverTimestamp(),
      });

      Logger.info('Stored historical weather data for $location');
    } catch (e) {
      Logger.error('Error storing historical weather data: $e');
      throw Exception('Failed to store weather data: $e');
    }
  }

  /// Store greenhouse data for historical analysis
  Future<void> storeGreenhouseData(Greenhouse greenhouse) async {
    try {
      final docId = '${greenhouse.id}_${DateTime.now().millisecondsSinceEpoch}';
      
      final sensorReadings = greenhouse.sensors.map((sensor) => {
        'sensorId': sensor.id,
        'sensorName': sensor.name,
        'type': sensor.type.toString(),
        'value': sensor.value,
        'unit': sensor.unit,
        'timestamp': sensor.lastReading,
        'isActive': sensor.isActive,
      }).toList();

      await _firestore.collection(_greenhouseCollection).doc(docId).set({
        'id': docId,
        'timestamp': DateTime.now(),
        'greenhouseId': greenhouse.id,
        'greenhouseName': greenhouse.name,
        'temperature': greenhouse.temperature,
        'humidity': greenhouse.humidity,
        'lightLevel': greenhouse.lightLevel,
        'soilMoisture': greenhouse.soilMoisture,
        'ph': 0.0, // Calculate from sensors if available
        'co2': 0.0, // Calculate from sensors if available
        'energyConsumption': 0.0, // Not available in current model
        'waterUsage': 0.0, // Not available in current model
        'cropYield': 0.0, // Not available in current model, renamed from yield
        'sensorReadings': sensorReadings,
        'status': greenhouse.status.toString(),
        'createdAt': FieldValue.serverTimestamp(),
      });

      Logger.info('Stored historical greenhouse data for ${greenhouse.name}');
    } catch (e) {
      Logger.error('Error storing historical greenhouse data: $e');
      throw Exception('Failed to store greenhouse data: $e');
    }
  }

  /// Get historical weather data for a specific period
  Future<List<Map<String, dynamic>>> getHistoricalWeatherData({
    required DateTime startDate,
    required DateTime endDate,
    required String location,
    String aggregation = 'hourly',
  }) async {
    try {
      Query query = _firestore
          .collection(_weatherCollection)
          .where('location', isEqualTo: location)
          .where('timestamp', isGreaterThanOrEqualTo: startDate)
          .where('timestamp', isLessThanOrEqualTo: endDate)
          .orderBy('timestamp', descending: false);

      final snapshot = await query.get();
      final data = snapshot.docs.map((doc) => doc.data() as Map<String, dynamic>).toList();

      // Apply aggregation if needed
      if (aggregation != 'hourly') {
        return _aggregateData(data, aggregation);
      }

      return data;
    } catch (e) {
      Logger.error('Error getting historical weather data: $e');
      throw Exception('Failed to get weather data: $e');
    }
  }

  /// Get historical greenhouse data for a specific period
  Future<List<Map<String, dynamic>>> getHistoricalGreenhouseData({
    required DateTime startDate,
    required DateTime endDate,
    String? greenhouseId,
    String aggregation = 'hourly',
  }) async {
    try {
      Query query = _firestore
          .collection(_greenhouseCollection)
          .where('timestamp', isGreaterThanOrEqualTo: startDate)
          .where('timestamp', isLessThanOrEqualTo: endDate)
          .orderBy('timestamp', descending: false);

      if (greenhouseId != null) {
        query = query.where('greenhouseId', isEqualTo: greenhouseId);
      }

      final snapshot = await query.get();
      final data = snapshot.docs.map((doc) => doc.data() as Map<String, dynamic>).toList();

      // Apply aggregation if needed
      if (aggregation != 'hourly') {
        return _aggregateData(data, aggregation);
      }

      return data;
    } catch (e) {
      Logger.error('Error getting historical greenhouse data: $e');
      throw Exception('Failed to get greenhouse data: $e');
    }
  }

  /// Get analytics summary data
  Future<Map<String, dynamic>> getAnalyticsSummary({
    required DateTime startDate,
    required DateTime endDate,
    String? greenhouseId,
    String? location,
  }) async {
    try {
      final weatherData = await getHistoricalWeatherData(
        startDate: startDate,
        endDate: endDate,
        location: location ?? 'default',
        aggregation: 'daily',
      );

      final greenhouseData = await getHistoricalGreenhouseData(
        startDate: startDate,
        endDate: endDate,
        greenhouseId: greenhouseId,
        aggregation: 'daily',
      );

      return {
        'weather': _calculateWeatherSummary(weatherData),
        'greenhouse': _calculateGreenhouseSummary(greenhouseData),
        'period': {
          'startDate': startDate,
          'endDate': endDate,
        },
      };
    } catch (e) {
      Logger.error('Error getting analytics summary: $e');
      throw Exception('Failed to get analytics summary: $e');
    }
  }

  /// Aggregate data by time period
  List<Map<String, dynamic>> _aggregateData(List<Map<String, dynamic>> data, String aggregation) {
    if (data.isEmpty) return [];

    final aggregated = <Map<String, dynamic>>[];
    final grouped = <String, List<Map<String, dynamic>>>{};

    for (final record in data) {
      final timestamp = (record['timestamp'] as Timestamp).toDate();
      String key;

      switch (aggregation) {
        case 'daily':
          key = '${timestamp.year}-${timestamp.month.toString().padLeft(2, '0')}-${timestamp.day.toString().padLeft(2, '0')}';
          break;
        case 'weekly':
          final weekStart = timestamp.subtract(Duration(days: timestamp.weekday - 1));
          key = '${weekStart.year}-${weekStart.month.toString().padLeft(2, '0')}-${weekStart.day.toString().padLeft(2, '0')}';
          break;
        case 'monthly':
          key = '${timestamp.year}-${timestamp.month.toString().padLeft(2, '0')}';
          break;
        default:
          key = '${timestamp.year}-${timestamp.month.toString().padLeft(2, '0')}-${timestamp.day.toString().padLeft(2, '0')}-${timestamp.hour.toString().padLeft(2, '0')}';
      }

      grouped.putIfAbsent(key, () => []).add(record);
    }

    for (final entry in grouped.entries) {
      final records = entry.value;
      if (records.isNotEmpty) {
        final aggregatedRecord = Map<String, dynamic>.from(records.first);
        
        // Calculate averages for numeric fields
        final numericFields = ['temperature', 'humidity', 'pressure', 'windSpeed', 'lightLevel', 'soilMoisture', 'ph', 'co2', 'energyConsumption', 'waterUsage', 'cropYield'];
        
        for (final field in numericFields) {
          if (aggregatedRecord.containsKey(field)) {
            final values = records.where((r) => r[field] != null).map((r) => (r[field] as num).toDouble()).toList();
            if (values.isNotEmpty) {
              aggregatedRecord[field] = values.reduce((a, b) => a + b) / values.length;
            }
          }
        }

        aggregatedRecord['timestamp'] = Timestamp.fromDate(DateTime.parse(entry.key));
        aggregatedRecord['aggregation'] = aggregation;
        aggregated.add(aggregatedRecord);
      }
    }

    return aggregated..sort((a, b) => (a['timestamp'] as Timestamp).compareTo(b['timestamp'] as Timestamp));
  }

  /// Calculate weather summary statistics
  Map<String, dynamic> _calculateWeatherSummary(List<Map<String, dynamic>> data) {
    if (data.isEmpty) return {};

    final temperatures = data.where((d) => d['temperature'] != null).map((d) => (d['temperature'] as num).toDouble()).toList();
    final humidities = data.where((d) => d['humidity'] != null).map((d) => (d['humidity'] as num).toDouble()).toList();

    return {
      'temperature': {
        'average': temperatures.isNotEmpty ? temperatures.reduce((a, b) => a + b) / temperatures.length : 0,
        'min': temperatures.isNotEmpty ? temperatures.reduce((a, b) => a < b ? a : b) : 0,
        'max': temperatures.isNotEmpty ? temperatures.reduce((a, b) => a > b ? a : b) : 0,
      },
      'humidity': {
        'average': humidities.isNotEmpty ? humidities.reduce((a, b) => a + b) / humidities.length : 0,
        'min': humidities.isNotEmpty ? humidities.reduce((a, b) => a < b ? a : b) : 0,
        'max': humidities.isNotEmpty ? humidities.reduce((a, b) => a > b ? a : b) : 0,
      },
      'totalRecords': data.length,
    };
  }

  /// Calculate greenhouse summary statistics
  Map<String, dynamic> _calculateGreenhouseSummary(List<Map<String, dynamic>> data) {
    if (data.isEmpty) return {};

    final temperatures = data.where((d) => d['temperature'] != null).map((d) => (d['temperature'] as num).toDouble()).toList();
    final humidities = data.where((d) => d['humidity'] != null).map((d) => (d['humidity'] as num).toDouble()).toList();
    final energyConsumption = data.where((d) => d['energyConsumption'] != null).map((d) => (d['energyConsumption'] as num).toDouble()).toList();
    final waterUsage = data.where((d) => d['waterUsage'] != null).map((d) => (d['waterUsage'] as num).toDouble()).toList();

    return {
      'temperature': {
        'average': temperatures.isNotEmpty ? temperatures.reduce((a, b) => a + b) / temperatures.length : 0,
        'min': temperatures.isNotEmpty ? temperatures.reduce((a, b) => a < b ? a : b) : 0,
        'max': temperatures.isNotEmpty ? temperatures.reduce((a, b) => a > b ? a : b) : 0,
      },
      'humidity': {
        'average': humidities.isNotEmpty ? humidities.reduce((a, b) => a + b) / humidities.length : 0,
        'min': humidities.isNotEmpty ? humidities.reduce((a, b) => a < b ? a : b) : 0,
        'max': humidities.isNotEmpty ? humidities.reduce((a, b) => a > b ? a : b) : 0,
      },
      'energyConsumption': {
        'total': energyConsumption.isNotEmpty ? energyConsumption.reduce((a, b) => a + b) : 0,
        'average': energyConsumption.isNotEmpty ? energyConsumption.reduce((a, b) => a + b) / energyConsumption.length : 0,
      },
      'waterUsage': {
        'total': waterUsage.isNotEmpty ? waterUsage.reduce((a, b) => a + b) : 0,
        'average': waterUsage.isNotEmpty ? waterUsage.reduce((a, b) => a + b) / waterUsage.length : 0,
      },
      'totalRecords': data.length,
    };
  }

  /// Clean up old historical data (keep last 90 days)
  Future<void> cleanupOldData() async {
    try {
      final cutoffDate = DateTime.now().subtract(const Duration(days: 90));
      
      // Clean weather data
      final weatherQuery = _firestore
          .collection(_weatherCollection)
          .where('timestamp', isLessThan: cutoffDate);
      
      final weatherSnapshot = await weatherQuery.get();
      for (final doc in weatherSnapshot.docs) {
        await doc.reference.delete();
      }

      // Clean greenhouse data
      final greenhouseQuery = _firestore
          .collection(_greenhouseCollection)
          .where('timestamp', isLessThan: cutoffDate);
      
      final greenhouseSnapshot = await greenhouseQuery.get();
      for (final doc in greenhouseSnapshot.docs) {
        await doc.reference.delete();
      }

      Logger.info('Cleaned up old historical data');
    } catch (e) {
      Logger.error('Error cleaning up old data: $e');
    }
  }
}

// Provider
final historicalDataServiceProvider = Provider<HistoricalDataService>((ref) {
  return HistoricalDataService();
}); 