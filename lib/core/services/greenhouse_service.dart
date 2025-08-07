import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../shared/models/greenhouse_model.dart';
import '../utils/logger.dart';
import 'historical_data_service.dart';

class GreenhouseService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String _collection = 'greenhouses';

  /// Get all greenhouses from Firestore
  Future<List<Greenhouse>> getGreenhouses() async {
    try {
      Logger.info('Fetching greenhouses from Firestore...');
      
      final QuerySnapshot snapshot = await _firestore
          .collection(_collection)
          .orderBy('name')
          .get();

      final List<Greenhouse> greenhouses = snapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        return _documentToGreenhouse(doc.id, data);
      }).toList();

      Logger.info('Successfully fetched ${greenhouses.length} greenhouses');
      return greenhouses;
    } catch (e) {
      Logger.error('Error fetching greenhouses: $e');
      
      // Check if it's a database not found error
      if (e.toString().contains('NOT_FOUND') || e.toString().contains('database does not exist')) {
        throw Exception('Firestore database not found. Please create the database in Firebase Console. See FIRESTORE_SETUP.md for instructions.');
      }
      
      throw Exception('Failed to fetch greenhouses: $e');
    }
  }

  /// Get a single greenhouse by ID
  Future<Greenhouse?> getGreenhouse(String id) async {
    try {
      Logger.info('Fetching greenhouse with ID: $id');
      
      final DocumentSnapshot doc = await _firestore
          .collection(_collection)
          .doc(id)
          .get();

      if (doc.exists) {
        final data = doc.data() as Map<String, dynamic>;
        final greenhouse = _documentToGreenhouse(doc.id, data);
        Logger.info('Successfully fetched greenhouse: ${greenhouse.name}');
        return greenhouse;
      } else {
        Logger.warning('Greenhouse with ID $id not found');
        return null;
      }
    } catch (e) {
      Logger.error('Error fetching greenhouse $id: $e');
      throw Exception('Failed to fetch greenhouse: $e');
    }
  }

  /// Add a new greenhouse to Firestore
  Future<String> addGreenhouse(Greenhouse greenhouse) async {
    try {
      Logger.info('Adding new greenhouse: ${greenhouse.name}');
      
      final docRef = await _firestore
          .collection(_collection)
          .add(_greenhouseToDocument(greenhouse));

      Logger.info('Successfully added greenhouse with ID: ${docRef.id}');
      return docRef.id;
    } catch (e) {
      Logger.error('Error adding greenhouse: $e');
      throw Exception('Failed to add greenhouse: $e');
    }
  }

  /// Update an existing greenhouse
  Future<void> updateGreenhouse(String id, Greenhouse greenhouse) async {
    try {
      Logger.info('Updating greenhouse with ID: $id');
      
      await _firestore
          .collection(_collection)
          .doc(id)
          .update(_greenhouseToDocument(greenhouse));

      Logger.info('Successfully updated greenhouse: ${greenhouse.name}');
    } catch (e) {
      Logger.error('Error updating greenhouse $id: $e');
      throw Exception('Failed to update greenhouse: $e');
    }
  }

  /// Delete a greenhouse
  Future<void> deleteGreenhouse(String id) async {
    try {
      Logger.info('Deleting greenhouse with ID: $id');
      
      await _firestore
          .collection(_collection)
          .doc(id)
          .delete();

      Logger.info('Successfully deleted greenhouse with ID: $id');
    } catch (e) {
      Logger.error('Error deleting greenhouse $id: $e');
      throw Exception('Failed to delete greenhouse: $e');
    }
  }

  /// Update greenhouse status
  Future<void> updateGreenhouseStatus(String id, GreenhouseStatus status) async {
    try {
      Logger.info('Updating status for greenhouse $id to: $status');
      
      await _firestore
          .collection(_collection)
          .doc(id)
          .update({
        'status': status.name,
        'lastUpdated': FieldValue.serverTimestamp(),
      });

      Logger.info('Successfully updated greenhouse status');
    } catch (e) {
      Logger.error('Error updating greenhouse status: $e');
      throw Exception('Failed to update greenhouse status: $e');
    }
  }

  /// Update greenhouse settings
  Future<void> updateGreenhouseSettings(String id, Map<String, dynamic> settings) async {
    try {
      Logger.info('Updating settings for greenhouse $id');
      
      await _firestore
          .collection(_collection)
          .doc(id)
          .update({
        'settings': settings,
        'lastUpdated': FieldValue.serverTimestamp(),
      });

      Logger.info('Successfully updated greenhouse settings');
    } catch (e) {
      Logger.error('Error updating greenhouse settings: $e');
      throw Exception('Failed to update greenhouse settings: $e');
    }
  }

  /// Update sensor data for a greenhouse
  Future<void> updateSensorData(String greenhouseId, List<Sensor> sensors) async {
    // Store historical data
    try {
      final greenhouse = await getGreenhouse(greenhouseId);
      if (greenhouse != null) {
        final historicalService = HistoricalDataService();
        await historicalService.storeGreenhouseData(greenhouse);
      }
    } catch (e) {
      Logger.error('Error storing historical greenhouse data: $e');
    }
    try {
      Logger.info('Updating sensor data for greenhouse $greenhouseId');
      
      final sensorData = sensors.map((sensor) => _sensorToDocument(sensor)).toList();
      
      await _firestore
          .collection(_collection)
          .doc(greenhouseId)
          .update({
        'sensors': sensorData,
        'lastUpdated': FieldValue.serverTimestamp(),
        // Update main greenhouse values based on sensor data
        'temperature': _getAverageSensorValue(sensors, SensorType.temperature),
        'humidity': _getAverageSensorValue(sensors, SensorType.humidity),
        'lightLevel': _getAverageSensorValue(sensors, SensorType.light),
        'soilMoisture': _getAverageSensorValue(sensors, SensorType.soilMoisture),
      });

      Logger.info('Successfully updated sensor data');
    } catch (e) {
      Logger.error('Error updating sensor data: $e');
      throw Exception('Failed to update sensor data: $e');
    }
  }

  /// Get real-time updates for greenhouses
  Stream<List<Greenhouse>> getGreenhousesStream() {
    return _firestore
        .collection(_collection)
        .orderBy('name')
        .snapshots()
        .map((snapshot) => snapshot.docs.map((doc) {
              final data = doc.data();
              return _documentToGreenhouse(doc.id, data);
            }).toList());
  }

  /// Get real-time updates for a single greenhouse
  Stream<Greenhouse?> getGreenhouseStream(String id) {
    return _firestore
        .collection(_collection)
        .doc(id)
        .snapshots()
        .map((doc) {
          if (doc.exists) {
            final data = doc.data() as Map<String, dynamic>;
            return _documentToGreenhouse(doc.id, data);
          }
          return null;
        });
  }

  /// Convert Firestore document to Greenhouse object
  Greenhouse _documentToGreenhouse(String id, Map<String, dynamic> data) {
    return Greenhouse(
      id: id,
      name: data['name'] ?? '',
      location: data['location'] ?? '',
      status: _parseGreenhouseStatus(data['status']),
      temperature: (data['temperature'] as num?)?.toDouble() ?? 0.0,
      humidity: (data['humidity'] as num?)?.toDouble() ?? 0.0,
      lightLevel: (data['lightLevel'] as num?)?.toDouble() ?? 0.0,
      soilMoisture: (data['soilMoisture'] as num?)?.toDouble() ?? 0.0,
      sensors: _parseSensors(data['sensors'] ?? []),
      lastUpdated: _parseTimestamp(data['lastUpdated']),
      description: data['description'],
      settings: _parseSettings(data['settings']),
    );
  }

  /// Convert Greenhouse object to Firestore document
  Map<String, dynamic> _greenhouseToDocument(Greenhouse greenhouse) {
    return {
      'name': greenhouse.name,
      'location': greenhouse.location,
      'status': greenhouse.status.name,
      'temperature': greenhouse.temperature,
      'humidity': greenhouse.humidity,
      'lightLevel': greenhouse.lightLevel,
      'soilMoisture': greenhouse.soilMoisture,
      'sensors': greenhouse.sensors.map((sensor) => _sensorToDocument(sensor)).toList(),
      'lastUpdated': FieldValue.serverTimestamp(),
      'description': greenhouse.description,
      'settings': greenhouse.settings,
    };
  }

  /// Convert Sensor object to Firestore document
  Map<String, dynamic> _sensorToDocument(Sensor sensor) {
    return {
      'id': sensor.id,
      'name': sensor.name,
      'type': sensor.type.name,
      'value': sensor.value,
      'unit': sensor.unit,
      'isActive': sensor.isActive,
      'lastReading': FieldValue.serverTimestamp(),
      'location': sensor.location,
    };
  }

  /// Parse sensors from Firestore data
  List<Sensor> _parseSensors(List<dynamic> sensorsData) {
    return sensorsData.map((sensorData) {
      final data = sensorData as Map<String, dynamic>;
      return Sensor(
        id: data['id'] ?? '',
        name: data['name'] ?? '',
        type: _parseSensorType(data['type']),
        value: (data['value'] as num?)?.toDouble() ?? 0.0,
        unit: data['unit'] ?? '',
        isActive: data['isActive'] ?? false,
        lastReading: _parseTimestamp(data['lastReading']),
        location: data['location'],
      );
    }).toList();
  }

  /// Parse greenhouse status
  GreenhouseStatus _parseGreenhouseStatus(String? status) {
    switch (status) {
      case 'active':
        return GreenhouseStatus.active;
      case 'maintenance':
        return GreenhouseStatus.maintenance;
      case 'offline':
        return GreenhouseStatus.offline;
      case 'error':
        return GreenhouseStatus.error;
      default:
        return GreenhouseStatus.offline;
    }
  }

  /// Parse sensor type
  SensorType _parseSensorType(String? type) {
    switch (type) {
      case 'temperature':
        return SensorType.temperature;
      case 'humidity':
        return SensorType.humidity;
      case 'light':
        return SensorType.light;
      case 'soil_moisture':
        return SensorType.soilMoisture;
      case 'ph':
        return SensorType.ph;
      case 'co2':
        return SensorType.co2;
      default:
        return SensorType.temperature;
    }
  }

  /// Parse timestamp from Firestore
  DateTime _parseTimestamp(dynamic timestamp) {
    if (timestamp is Timestamp) {
      return timestamp.toDate();
    } else if (timestamp is String) {
      return DateTime.parse(timestamp);
    } else {
      return DateTime.now();
    }
  }

  /// Parse settings from Firestore data
  Map<String, dynamic>? _parseSettings(dynamic settings) {
    if (settings is Map<String, dynamic>) {
      return settings;
    }
    return null;
  }

  /// Get average sensor value for a specific sensor type
  double _getAverageSensorValue(List<Sensor> sensors, SensorType type) {
    final typeSensors = sensors.where((sensor) => sensor.type == type && sensor.isActive).toList();
    if (typeSensors.isEmpty) return 0.0;
    
    final sum = typeSensors.fold<double>(0.0, (sum, sensor) => sum + sensor.value);
    return sum / typeSensors.length;
  }

  /// Initialize default greenhouses in Firestore (for first-time setup)
  Future<void> initializeDefaultGreenhouses() async {
    try {
      Logger.info('Initializing default greenhouses...');
      
      final snapshot = await _firestore.collection(_collection).get();
      if (snapshot.docs.isNotEmpty) {
        Logger.info('Greenhouses already exist, skipping initialization');
        return;
      }

      final defaultGreenhouses = [
        Greenhouse(
          id: 'gh-001',
          name: 'Main Production House',
          location: 'North Field, Zone A',
          status: GreenhouseStatus.active,
          temperature: 24.5,
          humidity: 65.2,
          lightLevel: 850.0,
          soilMoisture: 78.3,
          sensors: [
            Sensor(
              id: 'temp-001',
              name: 'Temperature Sensor 1',
              type: SensorType.temperature,
              value: 24.5,
              unit: '°C',
              isActive: true,
              lastReading: DateTime.now().subtract(const Duration(minutes: 2)),
              location: 'Center',
            ),
            Sensor(
              id: 'hum-001',
              name: 'Humidity Sensor 1',
              type: SensorType.humidity,
              value: 65.2,
              unit: '%',
              isActive: true,
              lastReading: DateTime.now().subtract(const Duration(minutes: 1)),
              location: 'Center',
            ),
            Sensor(
              id: 'light-001',
              name: 'Light Sensor 1',
              type: SensorType.light,
              value: 850.0,
              unit: 'lux',
              isActive: true,
              lastReading: DateTime.now().subtract(const Duration(minutes: 3)),
              location: 'Top',
            ),
            Sensor(
              id: 'soil-001',
              name: 'Soil Moisture Sensor 1',
              type: SensorType.soilMoisture,
              value: 78.3,
              unit: '%',
              isActive: true,
              lastReading: DateTime.now().subtract(const Duration(minutes: 5)),
              location: 'Zone 1',
            ),
          ],
          lastUpdated: DateTime.now().subtract(const Duration(minutes: 2)),
          description: 'Primary production greenhouse with automated climate control',
          settings: {
            'targetTemperature': 24.0,
            'targetHumidity': 65.0,
            'targetLightLevel': 800.0,
            'targetSoilMoisture': 75.0,
            'autoVentilation': true,
            'autoIrrigation': true,
            'autoLighting': true,
          },
        ),
        Greenhouse(
          id: 'gh-002',
          name: 'Seedling Nursery',
          location: 'East Wing, Zone B',
          status: GreenhouseStatus.maintenance,
          temperature: 22.1,
          humidity: 72.8,
          lightLevel: 1200.0,
          soilMoisture: 82.1,
          sensors: [
            Sensor(
              id: 'temp-002',
              name: 'Temperature Sensor 2',
              type: SensorType.temperature,
              value: 22.1,
              unit: '°C',
              isActive: true,
              lastReading: DateTime.now().subtract(const Duration(minutes: 4)),
              location: 'Center',
            ),
            Sensor(
              id: 'hum-002',
              name: 'Humidity Sensor 2',
              type: SensorType.humidity,
              value: 72.8,
              unit: '%',
              isActive: true,
              lastReading: DateTime.now().subtract(const Duration(minutes: 2)),
              location: 'Center',
            ),
            Sensor(
              id: 'light-002',
              name: 'Light Sensor 2',
              type: SensorType.light,
              value: 1200.0,
              unit: 'lux',
              isActive: true,
              lastReading: DateTime.now().subtract(const Duration(minutes: 1)),
              location: 'Top',
            ),
            Sensor(
              id: 'soil-002',
              name: 'Soil Moisture Sensor 2',
              type: SensorType.soilMoisture,
              value: 82.1,
              unit: '%',
              isActive: true,
              lastReading: DateTime.now().subtract(const Duration(minutes: 3)),
              location: 'Zone 1',
            ),
          ],
          lastUpdated: DateTime.now().subtract(const Duration(minutes: 4)),
          description: 'Specialized nursery for seedling propagation',
          settings: {
            'targetTemperature': 22.0,
            'targetHumidity': 70.0,
            'targetLightLevel': 1200.0,
            'targetSoilMoisture': 80.0,
            'autoVentilation': true,
            'autoIrrigation': true,
            'autoLighting': true,
          },
        ),
      ];

      // Add each greenhouse to Firestore
      for (final greenhouse in defaultGreenhouses) {
        await addGreenhouse(greenhouse);
      }

      Logger.info('Successfully initialized default greenhouses');
    } catch (e) {
      Logger.error('Error initializing default greenhouses: $e');
      throw Exception('Failed to initialize default greenhouses: $e');
    }
  }
}

// Provider for GreenhouseService
final greenhouseServiceProvider = Provider<GreenhouseService>((ref) {
  return GreenhouseService();
}); 