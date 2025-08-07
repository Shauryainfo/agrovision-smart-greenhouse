// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ai_assistant_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CropAnalysisImpl _$$CropAnalysisImplFromJson(Map<String, dynamic> json) =>
    _$CropAnalysisImpl(
      id: json['id'] as String,
      cropName: json['cropName'] as String,
      greenhouseId: json['greenhouseId'] as String,
      greenhouseName: json['greenhouseName'] as String,
      analysisDate: DateTime.parse(json['analysisDate'] as String),
      healthScore: (json['healthScore'] as num).toDouble(),
      growthRate: (json['growthRate'] as num).toDouble(),
      nutrientLevel: (json['nutrientLevel'] as num).toDouble(),
      waterEfficiency: (json['waterEfficiency'] as num).toDouble(),
      recommendations: (json['recommendations'] as List<dynamic>)
          .map((e) => CropRecommendation.fromJson(e as Map<String, dynamic>))
          .toList(),
      issues: (json['issues'] as List<dynamic>)
          .map((e) => CropIssue.fromJson(e as Map<String, dynamic>))
          .toList(),
      sensorReadings: (json['sensorReadings'] as Map<String, dynamic>).map(
        (k, e) => MapEntry(k, (e as num).toDouble()),
      ),
    );

Map<String, dynamic> _$$CropAnalysisImplToJson(_$CropAnalysisImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'cropName': instance.cropName,
      'greenhouseId': instance.greenhouseId,
      'greenhouseName': instance.greenhouseName,
      'analysisDate': instance.analysisDate.toIso8601String(),
      'healthScore': instance.healthScore,
      'growthRate': instance.growthRate,
      'nutrientLevel': instance.nutrientLevel,
      'waterEfficiency': instance.waterEfficiency,
      'recommendations': instance.recommendations,
      'issues': instance.issues,
      'sensorReadings': instance.sensorReadings,
    };

_$CropRecommendationImpl _$$CropRecommendationImplFromJson(
        Map<String, dynamic> json) =>
    _$CropRecommendationImpl(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      type: $enumDecode(_$RecommendationTypeEnumMap, json['type']),
      priority: $enumDecode(_$RecommendationPriorityEnumMap, json['priority']),
      createdAt: DateTime.parse(json['createdAt'] as String),
      isImplemented: json['isImplemented'] as bool?,
      implementedAt: json['implementedAt'] == null
          ? null
          : DateTime.parse(json['implementedAt'] as String),
    );

Map<String, dynamic> _$$CropRecommendationImplToJson(
        _$CropRecommendationImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'type': _$RecommendationTypeEnumMap[instance.type]!,
      'priority': _$RecommendationPriorityEnumMap[instance.priority]!,
      'createdAt': instance.createdAt.toIso8601String(),
      'isImplemented': instance.isImplemented,
      'implementedAt': instance.implementedAt?.toIso8601String(),
    };

const _$RecommendationTypeEnumMap = {
  RecommendationType.watering: 'watering',
  RecommendationType.fertilization: 'fertilization',
  RecommendationType.temperature: 'temperature',
  RecommendationType.lighting: 'lighting',
  RecommendationType.pestControl: 'pest_control',
  RecommendationType.harvesting: 'harvesting',
};

const _$RecommendationPriorityEnumMap = {
  RecommendationPriority.low: 'low',
  RecommendationPriority.medium: 'medium',
  RecommendationPriority.high: 'high',
  RecommendationPriority.critical: 'critical',
};

_$CropIssueImpl _$$CropIssueImplFromJson(Map<String, dynamic> json) =>
    _$CropIssueImpl(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      severity: $enumDecode(_$IssueSeverityEnumMap, json['severity']),
      type: $enumDecode(_$IssueTypeEnumMap, json['type']),
      detectedAt: DateTime.parse(json['detectedAt'] as String),
      confidence: (json['confidence'] as num).toDouble(),
      imageUrl: json['imageUrl'] as String?,
      symptoms: (json['symptoms'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      solutions: (json['solutions'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$$CropIssueImplToJson(_$CropIssueImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'severity': _$IssueSeverityEnumMap[instance.severity]!,
      'type': _$IssueTypeEnumMap[instance.type]!,
      'detectedAt': instance.detectedAt.toIso8601String(),
      'confidence': instance.confidence,
      'imageUrl': instance.imageUrl,
      'symptoms': instance.symptoms,
      'solutions': instance.solutions,
    };

const _$IssueSeverityEnumMap = {
  IssueSeverity.low: 'low',
  IssueSeverity.medium: 'medium',
  IssueSeverity.high: 'high',
  IssueSeverity.critical: 'critical',
};

const _$IssueTypeEnumMap = {
  IssueType.disease: 'disease',
  IssueType.pest: 'pest',
  IssueType.nutrient: 'nutrient',
  IssueType.environmental: 'environmental',
  IssueType.equipment: 'equipment',
};

_$DiseaseDetectionImpl _$$DiseaseDetectionImplFromJson(
        Map<String, dynamic> json) =>
    _$DiseaseDetectionImpl(
      id: json['id'] as String,
      cropName: json['cropName'] as String,
      greenhouseId: json['greenhouseId'] as String,
      detectionDate: DateTime.parse(json['detectionDate'] as String),
      detectedDiseases: (json['detectedDiseases'] as List<dynamic>)
          .map((e) => DetectedDisease.fromJson(e as Map<String, dynamic>))
          .toList(),
      overallHealthScore: (json['overallHealthScore'] as num).toDouble(),
      imageUrl: json['imageUrl'] as String,
      confidence: (json['confidence'] as num).toDouble(),
      recommendations: (json['recommendations'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$$DiseaseDetectionImplToJson(
        _$DiseaseDetectionImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'cropName': instance.cropName,
      'greenhouseId': instance.greenhouseId,
      'detectionDate': instance.detectionDate.toIso8601String(),
      'detectedDiseases': instance.detectedDiseases,
      'overallHealthScore': instance.overallHealthScore,
      'imageUrl': instance.imageUrl,
      'confidence': instance.confidence,
      'recommendations': instance.recommendations,
    };

_$DetectedDiseaseImpl _$$DetectedDiseaseImplFromJson(
        Map<String, dynamic> json) =>
    _$DetectedDiseaseImpl(
      name: json['name'] as String,
      scientificName: json['scientificName'] as String,
      confidence: (json['confidence'] as num).toDouble(),
      severity: $enumDecode(_$DiseaseSeverityEnumMap, json['severity']),
      symptoms:
          (json['symptoms'] as List<dynamic>).map((e) => e as String).toList(),
      treatments: (json['treatments'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      description: json['description'] as String,
      imageUrl: json['imageUrl'] as String?,
    );

Map<String, dynamic> _$$DetectedDiseaseImplToJson(
        _$DetectedDiseaseImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'scientificName': instance.scientificName,
      'confidence': instance.confidence,
      'severity': _$DiseaseSeverityEnumMap[instance.severity]!,
      'symptoms': instance.symptoms,
      'treatments': instance.treatments,
      'description': instance.description,
      'imageUrl': instance.imageUrl,
    };

const _$DiseaseSeverityEnumMap = {
  DiseaseSeverity.mild: 'mild',
  DiseaseSeverity.moderate: 'moderate',
  DiseaseSeverity.severe: 'severe',
  DiseaseSeverity.critical: 'critical',
};

_$YieldPredictionImpl _$$YieldPredictionImplFromJson(
        Map<String, dynamic> json) =>
    _$YieldPredictionImpl(
      id: json['id'] as String,
      cropName: json['cropName'] as String,
      greenhouseId: json['greenhouseId'] as String,
      predictionDate: DateTime.parse(json['predictionDate'] as String),
      harvestDate: DateTime.parse(json['harvestDate'] as String),
      predictedYield: (json['predictedYield'] as num).toDouble(),
      confidence: (json['confidence'] as num).toDouble(),
      factors: (json['factors'] as List<dynamic>)
          .map((e) => YieldFactor.fromJson(e as Map<String, dynamic>))
          .toList(),
      historicalData: (json['historicalData'] as List<dynamic>)
          .map((e) => DataPoint.fromJson(e as Map<String, dynamic>))
          .toList(),
      predictedData: (json['predictedData'] as List<dynamic>)
          .map((e) => DataPoint.fromJson(e as Map<String, dynamic>))
          .toList(),
      trend: $enumDecode(_$YieldTrendEnumMap, json['trend']),
    );

Map<String, dynamic> _$$YieldPredictionImplToJson(
        _$YieldPredictionImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'cropName': instance.cropName,
      'greenhouseId': instance.greenhouseId,
      'predictionDate': instance.predictionDate.toIso8601String(),
      'harvestDate': instance.harvestDate.toIso8601String(),
      'predictedYield': instance.predictedYield,
      'confidence': instance.confidence,
      'factors': instance.factors,
      'historicalData': instance.historicalData,
      'predictedData': instance.predictedData,
      'trend': _$YieldTrendEnumMap[instance.trend]!,
    };

const _$YieldTrendEnumMap = {
  YieldTrend.increasing: 'increasing',
  YieldTrend.decreasing: 'decreasing',
  YieldTrend.stable: 'stable',
  YieldTrend.fluctuating: 'fluctuating',
};

_$YieldFactorImpl _$$YieldFactorImplFromJson(Map<String, dynamic> json) =>
    _$YieldFactorImpl(
      name: json['name'] as String,
      impact: (json['impact'] as num).toDouble(),
      type: $enumDecode(_$FactorTypeEnumMap, json['type']),
      description: json['description'] as String,
      currentValue: (json['currentValue'] as num).toDouble(),
      optimalValue: (json['optimalValue'] as num).toDouble(),
      unit: json['unit'] as String,
    );

Map<String, dynamic> _$$YieldFactorImplToJson(_$YieldFactorImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'impact': instance.impact,
      'type': _$FactorTypeEnumMap[instance.type]!,
      'description': instance.description,
      'currentValue': instance.currentValue,
      'optimalValue': instance.optimalValue,
      'unit': instance.unit,
    };

const _$FactorTypeEnumMap = {
  FactorType.environmental: 'environmental',
  FactorType.nutrient: 'nutrient',
  FactorType.management: 'management',
  FactorType.external: 'external',
};

_$SmartInsightImpl _$$SmartInsightImplFromJson(Map<String, dynamic> json) =>
    _$SmartInsightImpl(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      type: $enumDecode(_$InsightTypeEnumMap, json['type']),
      priority: $enumDecode(_$InsightPriorityEnumMap, json['priority']),
      createdAt: DateTime.parse(json['createdAt'] as String),
      confidence: (json['confidence'] as num).toDouble(),
      affectedGreenhouses: (json['affectedGreenhouses'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      data: json['data'] as Map<String, dynamic>,
      actions:
          (json['actions'] as List<dynamic>?)?.map((e) => e as String).toList(),
      isRead: json['isRead'] as bool?,
    );

Map<String, dynamic> _$$SmartInsightImplToJson(_$SmartInsightImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'type': _$InsightTypeEnumMap[instance.type]!,
      'priority': _$InsightPriorityEnumMap[instance.priority]!,
      'createdAt': instance.createdAt.toIso8601String(),
      'confidence': instance.confidence,
      'affectedGreenhouses': instance.affectedGreenhouses,
      'data': instance.data,
      'actions': instance.actions,
      'isRead': instance.isRead,
    };

const _$InsightTypeEnumMap = {
  InsightType.optimization: 'optimization',
  InsightType.alert: 'alert',
  InsightType.prediction: 'prediction',
  InsightType.recommendation: 'recommendation',
  InsightType.trend: 'trend',
};

const _$InsightPriorityEnumMap = {
  InsightPriority.info: 'info',
  InsightPriority.warning: 'warning',
  InsightPriority.alert: 'alert',
  InsightPriority.critical: 'critical',
};
