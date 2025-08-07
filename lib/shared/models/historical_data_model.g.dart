// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'historical_data_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$HistoricalWeatherDataImpl _$$HistoricalWeatherDataImplFromJson(
        Map<String, dynamic> json) =>
    _$HistoricalWeatherDataImpl(
      id: json['id'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
      location: json['location'] as String,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      temperature: (json['temperature'] as num).toDouble(),
      humidity: (json['humidity'] as num).toInt(),
      description: json['description'] as String,
      icon: json['icon'] as String,
      feelsLike: (json['feelsLike'] as num).toDouble(),
      pressure: (json['pressure'] as num).toDouble(),
      windSpeed: (json['windSpeed'] as num).toDouble(),
      windDirection: (json['windDirection'] as num).toInt(),
      visibility: (json['visibility'] as num).toDouble(),
      uvIndex: (json['uvIndex'] as num).toDouble(),
      precipitation: (json['precipitation'] as num).toDouble(),
      weatherCondition: json['weatherCondition'] as String,
    );

Map<String, dynamic> _$$HistoricalWeatherDataImplToJson(
        _$HistoricalWeatherDataImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'timestamp': instance.timestamp.toIso8601String(),
      'location': instance.location,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'temperature': instance.temperature,
      'humidity': instance.humidity,
      'description': instance.description,
      'icon': instance.icon,
      'feelsLike': instance.feelsLike,
      'pressure': instance.pressure,
      'windSpeed': instance.windSpeed,
      'windDirection': instance.windDirection,
      'visibility': instance.visibility,
      'uvIndex': instance.uvIndex,
      'precipitation': instance.precipitation,
      'weatherCondition': instance.weatherCondition,
    };

_$HistoricalGreenhouseDataImpl _$$HistoricalGreenhouseDataImplFromJson(
        Map<String, dynamic> json) =>
    _$HistoricalGreenhouseDataImpl(
      id: json['id'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
      greenhouseId: json['greenhouseId'] as String,
      greenhouseName: json['greenhouseName'] as String,
      temperature: (json['temperature'] as num).toDouble(),
      humidity: (json['humidity'] as num).toDouble(),
      lightLevel: (json['lightLevel'] as num).toDouble(),
      soilMoisture: (json['soilMoisture'] as num).toDouble(),
      ph: (json['ph'] as num).toDouble(),
      co2: (json['co2'] as num).toDouble(),
      energyConsumption: (json['energyConsumption'] as num).toDouble(),
      waterUsage: (json['waterUsage'] as num).toDouble(),
      yield: (json['yield'] as num).toDouble(),
      sensorReadings: (json['sensorReadings'] as List<dynamic>)
          .map((e) =>
              HistoricalSensorReading.fromJson(e as Map<String, dynamic>))
          .toList(),
      status: json['status'] as String,
    );

Map<String, dynamic> _$$HistoricalGreenhouseDataImplToJson(
        _$HistoricalGreenhouseDataImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'timestamp': instance.timestamp.toIso8601String(),
      'greenhouseId': instance.greenhouseId,
      'greenhouseName': instance.greenhouseName,
      'temperature': instance.temperature,
      'humidity': instance.humidity,
      'lightLevel': instance.lightLevel,
      'soilMoisture': instance.soilMoisture,
      'ph': instance.ph,
      'co2': instance.co2,
      'energyConsumption': instance.energyConsumption,
      'waterUsage': instance.waterUsage,
      'yield': instance.yield,
      'sensorReadings': instance.sensorReadings,
      'status': instance.status,
    };

_$HistoricalSensorReadingImpl _$$HistoricalSensorReadingImplFromJson(
        Map<String, dynamic> json) =>
    _$HistoricalSensorReadingImpl(
      sensorId: json['sensorId'] as String,
      sensorName: json['sensorName'] as String,
      type: json['type'] as String,
      value: (json['value'] as num).toDouble(),
      unit: json['unit'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
      isActive: json['isActive'] as bool,
    );

Map<String, dynamic> _$$HistoricalSensorReadingImplToJson(
        _$HistoricalSensorReadingImpl instance) =>
    <String, dynamic>{
      'sensorId': instance.sensorId,
      'sensorName': instance.sensorName,
      'type': instance.type,
      'value': instance.value,
      'unit': instance.unit,
      'timestamp': instance.timestamp.toIso8601String(),
      'isActive': instance.isActive,
    };

_$HistoricalAnalyticsDataImpl _$$HistoricalAnalyticsDataImplFromJson(
        Map<String, dynamic> json) =>
    _$HistoricalAnalyticsDataImpl(
      id: json['id'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
      dataType: json['dataType'] as String,
      data: json['data'] as Map<String, dynamic>,
      location: json['location'] as String,
      greenhouseId: json['greenhouseId'] as String?,
      greenhouseName: json['greenhouseName'] as String?,
    );

Map<String, dynamic> _$$HistoricalAnalyticsDataImplToJson(
        _$HistoricalAnalyticsDataImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'timestamp': instance.timestamp.toIso8601String(),
      'dataType': instance.dataType,
      'data': instance.data,
      'location': instance.location,
      'greenhouseId': instance.greenhouseId,
      'greenhouseName': instance.greenhouseName,
    };

_$HistoricalDataQueryImpl _$$HistoricalDataQueryImplFromJson(
        Map<String, dynamic> json) =>
    _$HistoricalDataQueryImpl(
      startDate: DateTime.parse(json['startDate'] as String),
      endDate: DateTime.parse(json['endDate'] as String),
      dataType: json['dataType'] as String,
      location: json['location'] as String?,
      greenhouseId: json['greenhouseId'] as String?,
      aggregation: json['aggregation'] as String?,
    );

Map<String, dynamic> _$$HistoricalDataQueryImplToJson(
        _$HistoricalDataQueryImpl instance) =>
    <String, dynamic>{
      'startDate': instance.startDate.toIso8601String(),
      'endDate': instance.endDate.toIso8601String(),
      'dataType': instance.dataType,
      'location': instance.location,
      'greenhouseId': instance.greenhouseId,
      'aggregation': instance.aggregation,
    };

_$HistoricalDataPointImpl _$$HistoricalDataPointImplFromJson(
        Map<String, dynamic> json) =>
    _$HistoricalDataPointImpl(
      timestamp: DateTime.parse(json['timestamp'] as String),
      value: (json['value'] as num).toDouble(),
      label: json['label'] as String,
      unit: json['unit'] as String,
      metadata: json['metadata'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$$HistoricalDataPointImplToJson(
        _$HistoricalDataPointImpl instance) =>
    <String, dynamic>{
      'timestamp': instance.timestamp.toIso8601String(),
      'value': instance.value,
      'label': instance.label,
      'unit': instance.unit,
      'metadata': instance.metadata,
    };

_$HistoricalDataSeriesImpl _$$HistoricalDataSeriesImplFromJson(
        Map<String, dynamic> json) =>
    _$HistoricalDataSeriesImpl(
      name: json['name'] as String,
      type: json['type'] as String,
      dataPoints: (json['dataPoints'] as List<dynamic>)
          .map((e) => HistoricalDataPoint.fromJson(e as Map<String, dynamic>))
          .toList(),
      unit: json['unit'] as String,
      color: json['color'] as String,
      metadata: json['metadata'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$$HistoricalDataSeriesImplToJson(
        _$HistoricalDataSeriesImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'type': instance.type,
      'dataPoints': instance.dataPoints,
      'unit': instance.unit,
      'color': instance.color,
      'metadata': instance.metadata,
    };

_$HistoricalDataSummaryImpl _$$HistoricalDataSummaryImplFromJson(
        Map<String, dynamic> json) =>
    _$HistoricalDataSummaryImpl(
      dataType: json['dataType'] as String,
      startDate: DateTime.parse(json['startDate'] as String),
      endDate: DateTime.parse(json['endDate'] as String),
      totalRecords: (json['totalRecords'] as num).toInt(),
      averageValue: (json['averageValue'] as num).toDouble(),
      minValue: (json['minValue'] as num).toDouble(),
      maxValue: (json['maxValue'] as num).toDouble(),
      standardDeviation: (json['standardDeviation'] as num).toDouble(),
      percentiles: (json['percentiles'] as Map<String, dynamic>).map(
        (k, e) => MapEntry(k, (e as num).toDouble()),
      ),
      trendData: (json['trendData'] as List<dynamic>)
          .map((e) => HistoricalDataPoint.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$HistoricalDataSummaryImplToJson(
        _$HistoricalDataSummaryImpl instance) =>
    <String, dynamic>{
      'dataType': instance.dataType,
      'startDate': instance.startDate.toIso8601String(),
      'endDate': instance.endDate.toIso8601String(),
      'totalRecords': instance.totalRecords,
      'averageValue': instance.averageValue,
      'minValue': instance.minValue,
      'maxValue': instance.maxValue,
      'standardDeviation': instance.standardDeviation,
      'percentiles': instance.percentiles,
      'trendData': instance.trendData,
    };
