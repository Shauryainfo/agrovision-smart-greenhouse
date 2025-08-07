import 'package:freezed_annotation/freezed_annotation.dart';

part 'analytics_model.freezed.dart';
part 'analytics_model.g.dart';

@freezed
class AnalyticsData with _$AnalyticsData {
  const factory AnalyticsData({
    required String id,
    required DateTime timestamp,
    required String greenhouseId,
    required String greenhouseName,
    required double temperature,
    required double humidity,
    required double lightLevel,
    required double soilMoisture,
    double? ph,
    double? co2,
    required double energyConsumption,
    required double waterUsage,
    required double yield,
    required List<SensorReading> sensorReadings,
  }) = _AnalyticsData;

  factory AnalyticsData.fromJson(Map<String, dynamic> json) => _$AnalyticsDataFromJson(json);
}

@freezed
class SensorReading with _$SensorReading {
  const factory SensorReading({
    required String sensorId,
    required String sensorName,
    required SensorType type,
    required double value,
    required String unit,
    required DateTime timestamp,
  }) = _SensorReading;

  factory SensorReading.fromJson(Map<String, dynamic> json) => _$SensorReadingFromJson(json);
}

@freezed
class PerformanceMetrics with _$PerformanceMetrics {
  const factory PerformanceMetrics({
    required String greenhouseId,
    required String greenhouseName,
    required double efficiencyScore,
    required double energyEfficiency,
    required double waterEfficiency,
    required double yieldEfficiency,
    required double uptimePercentage,
    required int totalSensors,
    required int activeSensors,
    required DateTime lastCalculated,
    required List<MetricTrend> trends,
  }) = _PerformanceMetrics;

  factory PerformanceMetrics.fromJson(Map<String, dynamic> json) => _$PerformanceMetricsFromJson(json);
}

@freezed
class MetricTrend with _$MetricTrend {
  const factory MetricTrend({
    required String metricName,
    required List<DataPoint> dataPoints,
    required TrendDirection direction,
    required double changePercentage,
    required String period,
  }) = _MetricTrend;

  factory MetricTrend.fromJson(Map<String, dynamic> json) => _$MetricTrendFromJson(json);
}

@freezed
class DataPoint with _$DataPoint {
  const factory DataPoint({
    required DateTime timestamp,
    required double value,
    String? label,
  }) = _DataPoint;

  factory DataPoint.fromJson(Map<String, dynamic> json) => _$DataPointFromJson(json);
}

@freezed
class ChartData with _$ChartData {
  const factory ChartData({
    required String title,
    required String type,
    required List<DataPoint> dataPoints,
    required String unit,
    required ChartColorScheme colorScheme,
    Map<String, dynamic>? options,
  }) = _ChartData;

  factory ChartData.fromJson(Map<String, dynamic> json) => _$ChartDataFromJson(json);
}

@freezed
class AnalyticsSummary with _$AnalyticsSummary {
  const factory AnalyticsSummary({
    required int totalGreenhouses,
    required double averageEfficiency,
    required double totalEnergyConsumption,
    required double totalWaterUsage,
    required double totalYield,
    required double averageUptime,
    required List<ChartData> charts,
    required List<PerformanceMetrics> topPerformers,
    required List<PerformanceMetrics> needsAttention,
  }) = _AnalyticsSummary;

  factory AnalyticsSummary.fromJson(Map<String, dynamic> json) => _$AnalyticsSummaryFromJson(json);
}

enum TrendDirection {
  @JsonValue('up')
  up,
  @JsonValue('down')
  down,
  @JsonValue('stable')
  stable,
}

enum ChartColorScheme {
  @JsonValue('green')
  green,
  @JsonValue('blue')
  blue,
  @JsonValue('orange')
  orange,
  @JsonValue('red')
  red,
  @JsonValue('purple')
  purple,
  @JsonValue('teal')
  teal,
}

enum SensorType {
  @JsonValue('temperature')
  temperature,
  @JsonValue('humidity')
  humidity,
  @JsonValue('light')
  light,
  @JsonValue('soil_moisture')
  soilMoisture,
  @JsonValue('ph')
  ph,
  @JsonValue('co2')
  co2,
}

@freezed
class AnalyticsState with _$AnalyticsState {
  const factory AnalyticsState({
    @Default([]) List<AnalyticsData> analyticsData,
    @Default([]) List<PerformanceMetrics> performanceMetrics,
    @Default([]) List<ChartData> charts,
    AnalyticsSummary? summary,
    @Default(false) bool isLoading,
    String? error,
    @Default('7d') String selectedPeriod,
    String? selectedGreenhouseId,
  }) = _AnalyticsState;
} 