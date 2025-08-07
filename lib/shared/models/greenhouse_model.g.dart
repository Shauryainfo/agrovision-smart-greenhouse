// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'greenhouse_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GreenhouseImpl _$$GreenhouseImplFromJson(Map<String, dynamic> json) =>
    _$GreenhouseImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      location: json['location'] as String,
      status: $enumDecode(_$GreenhouseStatusEnumMap, json['status']),
      temperature: (json['temperature'] as num).toDouble(),
      humidity: (json['humidity'] as num).toDouble(),
      lightLevel: (json['lightLevel'] as num).toDouble(),
      soilMoisture: (json['soilMoisture'] as num).toDouble(),
      sensors: (json['sensors'] as List<dynamic>)
          .map((e) => Sensor.fromJson(e as Map<String, dynamic>))
          .toList(),
      lastUpdated: DateTime.parse(json['lastUpdated'] as String),
      description: json['description'] as String?,
      settings: json['settings'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$$GreenhouseImplToJson(_$GreenhouseImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'location': instance.location,
      'status': _$GreenhouseStatusEnumMap[instance.status]!,
      'temperature': instance.temperature,
      'humidity': instance.humidity,
      'lightLevel': instance.lightLevel,
      'soilMoisture': instance.soilMoisture,
      'sensors': instance.sensors,
      'lastUpdated': instance.lastUpdated.toIso8601String(),
      'description': instance.description,
      'settings': instance.settings,
    };

const _$GreenhouseStatusEnumMap = {
  GreenhouseStatus.active: 'active',
  GreenhouseStatus.maintenance: 'maintenance',
  GreenhouseStatus.offline: 'offline',
  GreenhouseStatus.error: 'error',
};

_$SensorImpl _$$SensorImplFromJson(Map<String, dynamic> json) => _$SensorImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      type: $enumDecode(_$SensorTypeEnumMap, json['type']),
      value: (json['value'] as num).toDouble(),
      unit: json['unit'] as String,
      isActive: json['isActive'] as bool,
      lastReading: DateTime.parse(json['lastReading'] as String),
      location: json['location'] as String?,
    );

Map<String, dynamic> _$$SensorImplToJson(_$SensorImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'type': _$SensorTypeEnumMap[instance.type]!,
      'value': instance.value,
      'unit': instance.unit,
      'isActive': instance.isActive,
      'lastReading': instance.lastReading.toIso8601String(),
      'location': instance.location,
    };

const _$SensorTypeEnumMap = {
  SensorType.temperature: 'temperature',
  SensorType.humidity: 'humidity',
  SensorType.light: 'light',
  SensorType.soilMoisture: 'soil_moisture',
  SensorType.ph: 'ph',
  SensorType.co2: 'co2',
};
