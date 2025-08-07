import 'package:freezed_annotation/freezed_annotation.dart';

part 'historical_data_model.freezed.dart';
part 'historical_data_model.g.dart';

@freezed
class HistoricalWeatherData with _$HistoricalWeatherData {
  const factory HistoricalWeatherData({
    required String id,
    required DateTime timestamp,
    required String location,
    required double latitude,
    required double longitude,
    required double temperature,
    required int humidity,
    required String description,
    required String icon,
    required double feelsLike,
    required double pressure,
    required double windSpeed,
    required int windDirection,
    required double visibility,
    required double uvIndex,
    required double precipitation,
    required String weatherCondition,
  }) = _HistoricalWeatherData;

  factory HistoricalWeatherData.fromJson(Map<String, dynamic> json) =>
      _$HistoricalWeatherDataFromJson(json);
}

@freezed
class HistoricalGreenhouseData with _$HistoricalGreenhouseData {
  const factory HistoricalGreenhouseData({
    required String id,
    required DateTime timestamp,
    required String greenhouseId,
    required String greenhouseName,
    required double temperature,
    required double humidity,
    required double lightLevel,
    required double soilMoisture,
    required double ph,
    required double co2,
    required double energyConsumption,
    required double waterUsage,
    required double yield,
    required List<HistoricalSensorReading> sensorReadings,
    required String status,
  }) = _HistoricalGreenhouseData;

  factory HistoricalGreenhouseData.fromJson(Map<String, dynamic> json) =>
      _$HistoricalGreenhouseDataFromJson(json);
}

@freezed
class HistoricalSensorReading with _$HistoricalSensorReading {
  const factory HistoricalSensorReading({
    required String sensorId,
    required String sensorName,
    required String type,
    required double value,
    required String unit,
    required DateTime timestamp,
    required bool isActive,
  }) = _HistoricalSensorReading;

  factory HistoricalSensorReading.fromJson(Map<String, dynamic> json) =>
      _$HistoricalSensorReadingFromJson(json);
}

@freezed
class HistoricalAnalyticsData with _$HistoricalAnalyticsData {
  const factory HistoricalAnalyticsData({
    required String id,
    required DateTime timestamp,
    required String dataType, // 'weather', 'greenhouse', 'performance'
    required Map<String, dynamic> data,
    required String location,
    required String? greenhouseId,
    required String? greenhouseName,
  }) = _HistoricalAnalyticsData;

  factory HistoricalAnalyticsData.fromJson(Map<String, dynamic> json) =>
      _$HistoricalAnalyticsDataFromJson(json);
}

@freezed
class HistoricalDataQuery with _$HistoricalDataQuery {
  const factory HistoricalDataQuery({
    required DateTime startDate,
    required DateTime endDate,
    required String dataType,
    String? location,
    String? greenhouseId,
    String? aggregation, // 'hourly', 'daily', 'weekly', 'monthly'
  }) = _HistoricalDataQuery;

  factory HistoricalDataQuery.fromJson(Map<String, dynamic> json) =>
      _$HistoricalDataQueryFromJson(json);
}

@freezed
class HistoricalDataPoint with _$HistoricalDataPoint {
  const factory HistoricalDataPoint({
    required DateTime timestamp,
    required double value,
    required String label,
    required String unit,
    Map<String, dynamic>? metadata,
  }) = _HistoricalDataPoint;

  factory HistoricalDataPoint.fromJson(Map<String, dynamic> json) =>
      _$HistoricalDataPointFromJson(json);
}

@freezed
class HistoricalDataSeries with _$HistoricalDataSeries {
  const factory HistoricalDataSeries({
    required String name,
    required String type, // 'temperature', 'humidity', 'energy', etc.
    required List<HistoricalDataPoint> dataPoints,
    required String unit,
    required String color,
    Map<String, dynamic>? metadata,
  }) = _HistoricalDataSeries;

  factory HistoricalDataSeries.fromJson(Map<String, dynamic> json) =>
      _$HistoricalDataSeriesFromJson(json);
}

@freezed
class HistoricalDataSummary with _$HistoricalDataSummary {
  const factory HistoricalDataSummary({
    required String dataType,
    required DateTime startDate,
    required DateTime endDate,
    required int totalRecords,
    required double averageValue,
    required double minValue,
    required double maxValue,
    required double standardDeviation,
    required Map<String, double> percentiles,
    required List<HistoricalDataPoint> trendData,
  }) = _HistoricalDataSummary;

  factory HistoricalDataSummary.fromJson(Map<String, dynamic> json) =>
      _$HistoricalDataSummaryFromJson(json);
} 