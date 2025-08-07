// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'analytics_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AnalyticsDataImpl _$$AnalyticsDataImplFromJson(Map<String, dynamic> json) =>
    _$AnalyticsDataImpl(
      id: json['id'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
      greenhouseId: json['greenhouseId'] as String,
      greenhouseName: json['greenhouseName'] as String,
      temperature: (json['temperature'] as num).toDouble(),
      humidity: (json['humidity'] as num).toDouble(),
      lightLevel: (json['lightLevel'] as num).toDouble(),
      soilMoisture: (json['soilMoisture'] as num).toDouble(),
      ph: (json['ph'] as num?)?.toDouble(),
      co2: (json['co2'] as num?)?.toDouble(),
      energyConsumption: (json['energyConsumption'] as num).toDouble(),
      waterUsage: (json['waterUsage'] as num).toDouble(),
      yield: (json['yield'] as num).toDouble(),
      sensorReadings: (json['sensorReadings'] as List<dynamic>)
          .map((e) => SensorReading.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$AnalyticsDataImplToJson(_$AnalyticsDataImpl instance) =>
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
    };

_$SensorReadingImpl _$$SensorReadingImplFromJson(Map<String, dynamic> json) =>
    _$SensorReadingImpl(
      sensorId: json['sensorId'] as String,
      sensorName: json['sensorName'] as String,
      type: $enumDecode(_$SensorTypeEnumMap, json['type']),
      value: (json['value'] as num).toDouble(),
      unit: json['unit'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
    );

Map<String, dynamic> _$$SensorReadingImplToJson(_$SensorReadingImpl instance) =>
    <String, dynamic>{
      'sensorId': instance.sensorId,
      'sensorName': instance.sensorName,
      'type': _$SensorTypeEnumMap[instance.type]!,
      'value': instance.value,
      'unit': instance.unit,
      'timestamp': instance.timestamp.toIso8601String(),
    };

const _$SensorTypeEnumMap = {
  SensorType.temperature: 'temperature',
  SensorType.humidity: 'humidity',
  SensorType.light: 'light',
  SensorType.soilMoisture: 'soil_moisture',
  SensorType.ph: 'ph',
  SensorType.co2: 'co2',
};

_$PerformanceMetricsImpl _$$PerformanceMetricsImplFromJson(
        Map<String, dynamic> json) =>
    _$PerformanceMetricsImpl(
      greenhouseId: json['greenhouseId'] as String,
      greenhouseName: json['greenhouseName'] as String,
      efficiencyScore: (json['efficiencyScore'] as num).toDouble(),
      energyEfficiency: (json['energyEfficiency'] as num).toDouble(),
      waterEfficiency: (json['waterEfficiency'] as num).toDouble(),
      yieldEfficiency: (json['yieldEfficiency'] as num).toDouble(),
      uptimePercentage: (json['uptimePercentage'] as num).toDouble(),
      totalSensors: (json['totalSensors'] as num).toInt(),
      activeSensors: (json['activeSensors'] as num).toInt(),
      lastCalculated: DateTime.parse(json['lastCalculated'] as String),
      trends: (json['trends'] as List<dynamic>)
          .map((e) => MetricTrend.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$PerformanceMetricsImplToJson(
        _$PerformanceMetricsImpl instance) =>
    <String, dynamic>{
      'greenhouseId': instance.greenhouseId,
      'greenhouseName': instance.greenhouseName,
      'efficiencyScore': instance.efficiencyScore,
      'energyEfficiency': instance.energyEfficiency,
      'waterEfficiency': instance.waterEfficiency,
      'yieldEfficiency': instance.yieldEfficiency,
      'uptimePercentage': instance.uptimePercentage,
      'totalSensors': instance.totalSensors,
      'activeSensors': instance.activeSensors,
      'lastCalculated': instance.lastCalculated.toIso8601String(),
      'trends': instance.trends,
    };

_$MetricTrendImpl _$$MetricTrendImplFromJson(Map<String, dynamic> json) =>
    _$MetricTrendImpl(
      metricName: json['metricName'] as String,
      dataPoints: (json['dataPoints'] as List<dynamic>)
          .map((e) => DataPoint.fromJson(e as Map<String, dynamic>))
          .toList(),
      direction: $enumDecode(_$TrendDirectionEnumMap, json['direction']),
      changePercentage: (json['changePercentage'] as num).toDouble(),
      period: json['period'] as String,
    );

Map<String, dynamic> _$$MetricTrendImplToJson(_$MetricTrendImpl instance) =>
    <String, dynamic>{
      'metricName': instance.metricName,
      'dataPoints': instance.dataPoints,
      'direction': _$TrendDirectionEnumMap[instance.direction]!,
      'changePercentage': instance.changePercentage,
      'period': instance.period,
    };

const _$TrendDirectionEnumMap = {
  TrendDirection.up: 'up',
  TrendDirection.down: 'down',
  TrendDirection.stable: 'stable',
};

_$DataPointImpl _$$DataPointImplFromJson(Map<String, dynamic> json) =>
    _$DataPointImpl(
      timestamp: DateTime.parse(json['timestamp'] as String),
      value: (json['value'] as num).toDouble(),
      label: json['label'] as String?,
    );

Map<String, dynamic> _$$DataPointImplToJson(_$DataPointImpl instance) =>
    <String, dynamic>{
      'timestamp': instance.timestamp.toIso8601String(),
      'value': instance.value,
      'label': instance.label,
    };

_$ChartDataImpl _$$ChartDataImplFromJson(Map<String, dynamic> json) =>
    _$ChartDataImpl(
      title: json['title'] as String,
      type: json['type'] as String,
      dataPoints: (json['dataPoints'] as List<dynamic>)
          .map((e) => DataPoint.fromJson(e as Map<String, dynamic>))
          .toList(),
      unit: json['unit'] as String,
      colorScheme: $enumDecode(_$ChartColorSchemeEnumMap, json['colorScheme']),
      options: json['options'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$$ChartDataImplToJson(_$ChartDataImpl instance) =>
    <String, dynamic>{
      'title': instance.title,
      'type': instance.type,
      'dataPoints': instance.dataPoints,
      'unit': instance.unit,
      'colorScheme': _$ChartColorSchemeEnumMap[instance.colorScheme]!,
      'options': instance.options,
    };

const _$ChartColorSchemeEnumMap = {
  ChartColorScheme.green: 'green',
  ChartColorScheme.blue: 'blue',
  ChartColorScheme.orange: 'orange',
  ChartColorScheme.red: 'red',
  ChartColorScheme.purple: 'purple',
  ChartColorScheme.teal: 'teal',
};

_$AnalyticsSummaryImpl _$$AnalyticsSummaryImplFromJson(
        Map<String, dynamic> json) =>
    _$AnalyticsSummaryImpl(
      totalGreenhouses: (json['totalGreenhouses'] as num).toInt(),
      averageEfficiency: (json['averageEfficiency'] as num).toDouble(),
      totalEnergyConsumption:
          (json['totalEnergyConsumption'] as num).toDouble(),
      totalWaterUsage: (json['totalWaterUsage'] as num).toDouble(),
      totalYield: (json['totalYield'] as num).toDouble(),
      averageUptime: (json['averageUptime'] as num).toDouble(),
      charts: (json['charts'] as List<dynamic>)
          .map((e) => ChartData.fromJson(e as Map<String, dynamic>))
          .toList(),
      topPerformers: (json['topPerformers'] as List<dynamic>)
          .map((e) => PerformanceMetrics.fromJson(e as Map<String, dynamic>))
          .toList(),
      needsAttention: (json['needsAttention'] as List<dynamic>)
          .map((e) => PerformanceMetrics.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$AnalyticsSummaryImplToJson(
        _$AnalyticsSummaryImpl instance) =>
    <String, dynamic>{
      'totalGreenhouses': instance.totalGreenhouses,
      'averageEfficiency': instance.averageEfficiency,
      'totalEnergyConsumption': instance.totalEnergyConsumption,
      'totalWaterUsage': instance.totalWaterUsage,
      'totalYield': instance.totalYield,
      'averageUptime': instance.averageUptime,
      'charts': instance.charts,
      'topPerformers': instance.topPerformers,
      'needsAttention': instance.needsAttention,
    };
