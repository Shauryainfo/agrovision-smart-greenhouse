import 'package:freezed_annotation/freezed_annotation.dart';
import 'analytics_model.dart';

part 'ai_assistant_model.freezed.dart';
part 'ai_assistant_model.g.dart';

@freezed
class CropAnalysis with _$CropAnalysis {
  const factory CropAnalysis({
    required String id,
    required String cropName,
    required String greenhouseId,
    required String greenhouseName,
    required DateTime analysisDate,
    required double healthScore,
    required double growthRate,
    required double nutrientLevel,
    required double waterEfficiency,
    required List<CropRecommendation> recommendations,
    required List<CropIssue> issues,
    required Map<String, double> sensorReadings,
  }) = _CropAnalysis;

  factory CropAnalysis.fromJson(Map<String, dynamic> json) => _$CropAnalysisFromJson(json);
}

@freezed
class CropRecommendation with _$CropRecommendation {
  const factory CropRecommendation({
    required String id,
    required String title,
    required String description,
    required RecommendationType type,
    required RecommendationPriority priority,
    required DateTime createdAt,
    bool? isImplemented,
    DateTime? implementedAt,
  }) = _CropRecommendation;

  factory CropRecommendation.fromJson(Map<String, dynamic> json) => _$CropRecommendationFromJson(json);
}

@freezed
class CropIssue with _$CropIssue {
  const factory CropIssue({
    required String id,
    required String title,
    required String description,
    required IssueSeverity severity,
    required IssueType type,
    required DateTime detectedAt,
    required double confidence,
    String? imageUrl,
    List<String>? symptoms,
    List<String>? solutions,
  }) = _CropIssue;

  factory CropIssue.fromJson(Map<String, dynamic> json) => _$CropIssueFromJson(json);
}

@freezed
class DiseaseDetection with _$DiseaseDetection {
  const factory DiseaseDetection({
    required String id,
    required String cropName,
    required String greenhouseId,
    required DateTime detectionDate,
    required List<DetectedDisease> detectedDiseases,
    required double overallHealthScore,
    required String imageUrl,
    required double confidence,
    required List<String> recommendations,
  }) = _DiseaseDetection;

  factory DiseaseDetection.fromJson(Map<String, dynamic> json) => _$DiseaseDetectionFromJson(json);
}

@freezed
class DetectedDisease with _$DetectedDisease {
  const factory DetectedDisease({
    required String name,
    required String scientificName,
    required double confidence,
    required DiseaseSeverity severity,
    required List<String> symptoms,
    required List<String> treatments,
    required String description,
    String? imageUrl,
  }) = _DetectedDisease;

  factory DetectedDisease.fromJson(Map<String, dynamic> json) => _$DetectedDiseaseFromJson(json);
}

@freezed
class YieldPrediction with _$YieldPrediction {
  const factory YieldPrediction({
    required String id,
    required String cropName,
    required String greenhouseId,
    required DateTime predictionDate,
    required DateTime harvestDate,
    required double predictedYield,
    required double confidence,
    required List<YieldFactor> factors,
    required List<DataPoint> historicalData,
    required List<DataPoint> predictedData,
    required YieldTrend trend,
  }) = _YieldPrediction;

  factory YieldPrediction.fromJson(Map<String, dynamic> json) => _$YieldPredictionFromJson(json);
}

@freezed
class YieldFactor with _$YieldFactor {
  const factory YieldFactor({
    required String name,
    required double impact,
    required FactorType type,
    required String description,
    required double currentValue,
    required double optimalValue,
    required String unit,
  }) = _YieldFactor;

  factory YieldFactor.fromJson(Map<String, dynamic> json) => _$YieldFactorFromJson(json);
}

@freezed
class SmartInsight with _$SmartInsight {
  const factory SmartInsight({
    required String id,
    required String title,
    required String description,
    required InsightType type,
    required InsightPriority priority,
    required DateTime createdAt,
    required double confidence,
    required List<String> affectedGreenhouses,
    required Map<String, dynamic> data,
    List<String>? actions,
    bool? isRead,
  }) = _SmartInsight;

  factory SmartInsight.fromJson(Map<String, dynamic> json) => _$SmartInsightFromJson(json);
}

@freezed
class AIAssistantState with _$AIAssistantState {
  const factory AIAssistantState({
    @Default([]) List<CropAnalysis> cropAnalyses,
    @Default([]) List<DiseaseDetection> diseaseDetections,
    @Default([]) List<YieldPrediction> yieldPredictions,
    @Default([]) List<SmartInsight> smartInsights,
    @Default(false) bool isLoading,
    String? error,
    @Default('all') String selectedFilter,
    String? selectedGreenhouseId,
  }) = _AIAssistantState;
}

enum RecommendationType {
  @JsonValue('watering')
  watering,
  @JsonValue('fertilization')
  fertilization,
  @JsonValue('temperature')
  temperature,
  @JsonValue('lighting')
  lighting,
  @JsonValue('pest_control')
  pestControl,
  @JsonValue('harvesting')
  harvesting,
}

enum RecommendationPriority {
  @JsonValue('low')
  low,
  @JsonValue('medium')
  medium,
  @JsonValue('high')
  high,
  @JsonValue('critical')
  critical,
}

enum IssueSeverity {
  @JsonValue('low')
  low,
  @JsonValue('medium')
  medium,
  @JsonValue('high')
  high,
  @JsonValue('critical')
  critical,
}

enum IssueType {
  @JsonValue('disease')
  disease,
  @JsonValue('pest')
  pest,
  @JsonValue('nutrient')
  nutrient,
  @JsonValue('environmental')
  environmental,
  @JsonValue('equipment')
  equipment,
}

enum DiseaseSeverity {
  @JsonValue('mild')
  mild,
  @JsonValue('moderate')
  moderate,
  @JsonValue('severe')
  severe,
  @JsonValue('critical')
  critical,
}

enum FactorType {
  @JsonValue('environmental')
  environmental,
  @JsonValue('nutrient')
  nutrient,
  @JsonValue('management')
  management,
  @JsonValue('external')
  external,
}

enum YieldTrend {
  @JsonValue('increasing')
  increasing,
  @JsonValue('decreasing')
  decreasing,
  @JsonValue('stable')
  stable,
  @JsonValue('fluctuating')
  fluctuating,
}

enum InsightType {
  @JsonValue('optimization')
  optimization,
  @JsonValue('alert')
  alert,
  @JsonValue('prediction')
  prediction,
  @JsonValue('recommendation')
  recommendation,
  @JsonValue('trend')
  trend,
}

enum InsightPriority {
  @JsonValue('info')
  info,
  @JsonValue('warning')
  warning,
  @JsonValue('alert')
  alert,
  @JsonValue('critical')
  critical,
} 