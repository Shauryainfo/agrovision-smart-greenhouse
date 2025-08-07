import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:state_notifier/state_notifier.dart';
import '../../shared/models/ai_assistant_model.dart';
import '../../shared/models/analytics_model.dart';

class AIAssistantNotifier extends StateNotifier<AIAssistantState> {
  AIAssistantNotifier() : super(const AIAssistantState());

  Future<void> loadAIAssistantData({String? greenhouseId}) async {
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      // Simulate API call delay
      await Future.delayed(const Duration(seconds: 1));
      
      // Mock AI Assistant data
      final cropAnalyses = _generateMockCropAnalyses(greenhouseId);
      final diseaseDetections = _generateMockDiseaseDetections(greenhouseId);
      final yieldPredictions = _generateMockYieldPredictions(greenhouseId);
      final smartInsights = _generateMockSmartInsights(greenhouseId);
      
      state = state.copyWith(
        cropAnalyses: cropAnalyses,
        diseaseDetections: diseaseDetections,
        yieldPredictions: yieldPredictions,
        smartInsights: smartInsights,
        isLoading: false,
        selectedGreenhouseId: greenhouseId,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Failed to load AI Assistant data: ${e.toString()}',
      );
    }
  }

  List<CropAnalysis> _generateMockCropAnalyses(String? greenhouseId) {
    return [
      CropAnalysis(
        id: 'ca-001',
        cropName: 'Tomatoes',
        greenhouseId: 'gh-001',
        greenhouseName: 'Main Production House',
        analysisDate: DateTime.now().subtract(const Duration(hours: 2)),
        healthScore: 87.5,
        growthRate: 92.3,
        nutrientLevel: 78.9,
        waterEfficiency: 94.2,
        recommendations: [
          CropRecommendation(
            id: 'rec-001',
            title: 'Increase Nitrogen Fertilization',
            description: 'Nitrogen levels are below optimal. Apply 25% more nitrogen fertilizer in the next watering cycle.',
            type: RecommendationType.fertilization,
            priority: RecommendationPriority.high,
            createdAt: DateTime.now().subtract(const Duration(hours: 1)),
          ),
          CropRecommendation(
            id: 'rec-002',
            title: 'Adjust Temperature Settings',
            description: 'Night temperatures are too low for optimal tomato growth. Increase minimum temperature by 2°C.',
            type: RecommendationType.temperature,
            priority: RecommendationPriority.medium,
            createdAt: DateTime.now().subtract(const Duration(hours: 30)),
          ),
        ],
        issues: [
          CropIssue(
            id: 'issue-001',
            title: 'Early Blight Detection',
            description: 'Early signs of Alternaria solani detected on lower leaves.',
            severity: IssueSeverity.medium,
            type: IssueType.disease,
            detectedAt: DateTime.now().subtract(const Duration(hours: 3)),
            confidence: 85.7,
            symptoms: ['Brown spots on leaves', 'Yellowing of lower leaves'],
            solutions: ['Remove affected leaves', 'Apply fungicide treatment', 'Improve air circulation'],
          ),
        ],
        sensorReadings: {
          'temperature': 24.5,
          'humidity': 68.2,
          'soil_moisture': 72.1,
          'light_level': 850.0,
          'ph': 6.8,
        },
      ),
      CropAnalysis(
        id: 'ca-002',
        cropName: 'Lettuce',
        greenhouseId: 'gh-002',
        greenhouseName: 'Seedling Nursery',
        analysisDate: DateTime.now().subtract(const Duration(hours: 1)),
        healthScore: 95.2,
        growthRate: 88.7,
        nutrientLevel: 91.3,
        waterEfficiency: 89.5,
        recommendations: [
          CropRecommendation(
            id: 'rec-003',
            title: 'Optimize Watering Schedule',
            description: 'Watering frequency can be reduced by 15% while maintaining optimal growth.',
            type: RecommendationType.watering,
            priority: RecommendationPriority.low,
            createdAt: DateTime.now().subtract(const Duration(minutes: 45)),
          ),
        ],
        issues: [],
        sensorReadings: {
          'temperature': 22.1,
          'humidity': 75.8,
          'soil_moisture': 78.3,
          'light_level': 720.0,
          'ph': 6.5,
        },
      ),
    ];
  }

  List<DiseaseDetection> _generateMockDiseaseDetections(String? greenhouseId) {
    return [
      DiseaseDetection(
        id: 'dd-001',
        cropName: 'Tomatoes',
        greenhouseId: 'gh-001',
        detectionDate: DateTime.now().subtract(const Duration(hours: 2)),
        detectedDiseases: [
          DetectedDisease(
            name: 'Early Blight',
            scientificName: 'Alternaria solani',
            confidence: 87.3,
            severity: DiseaseSeverity.moderate,
            symptoms: [
              'Dark brown spots with concentric rings',
              'Yellowing of leaves',
              'Defoliation starting from bottom',
            ],
            treatments: [
              'Remove and destroy infected leaves',
              'Apply copper-based fungicide',
              'Improve air circulation',
              'Avoid overhead watering',
            ],
            description: 'Early blight is a common fungal disease that affects tomato plants, causing dark spots on leaves and stems.',
          ),
        ],
        overallHealthScore: 82.5,
        imageUrl: 'assets/images/disease_detection_1.jpg',
        confidence: 87.3,
        recommendations: [
          'Immediate fungicide application recommended',
          'Monitor closely for disease spread',
          'Consider preventive measures for other plants',
        ],
      ),
      DiseaseDetection(
        id: 'dd-002',
        cropName: 'Peppers',
        greenhouseId: 'gh-003',
        detectionDate: DateTime.now().subtract(const Duration(hours: 4)),
        detectedDiseases: [
          DetectedDisease(
            name: 'Powdery Mildew',
            scientificName: 'Leveillula taurica',
            confidence: 92.1,
            severity: DiseaseSeverity.mild,
            symptoms: [
              'White powdery spots on leaves',
              'Slight leaf curling',
              'Reduced growth rate',
            ],
            treatments: [
              'Apply sulfur-based fungicide',
              'Increase air circulation',
              'Reduce humidity levels',
              'Remove severely infected leaves',
            ],
            description: 'Powdery mildew is a fungal disease that appears as white powdery spots on plant surfaces.',
          ),
        ],
        overallHealthScore: 91.8,
        imageUrl: 'assets/images/disease_detection_2.jpg',
        confidence: 92.1,
        recommendations: [
          'Apply preventive fungicide treatment',
          'Monitor humidity levels',
          'Ensure proper plant spacing',
        ],
      ),
    ];
  }

  List<YieldPrediction> _generateMockYieldPredictions(String? greenhouseId) {
    final now = DateTime.now();
    final harvestDate = now.add(const Duration(days: 45));
    
    return [
      YieldPrediction(
        id: 'yp-001',
        cropName: 'Tomatoes',
        greenhouseId: 'gh-001',
        predictionDate: now,
        harvestDate: harvestDate,
        predictedYield: 1250.5, // kg
        confidence: 89.2,
        factors: [
          YieldFactor(
            name: 'Temperature Control',
            impact: 0.85,
            type: FactorType.environmental,
            description: 'Optimal temperature range maintained',
            currentValue: 24.5,
            optimalValue: 25.0,
            unit: '°C',
          ),
          YieldFactor(
            name: 'Nutrient Levels',
            impact: 0.72,
            type: FactorType.nutrient,
            description: 'Nitrogen levels slightly below optimal',
            currentValue: 78.9,
            optimalValue: 85.0,
            unit: '%',
          ),
          YieldFactor(
            name: 'Water Efficiency',
            impact: 0.94,
            type: FactorType.management,
            description: 'Excellent water management',
            currentValue: 94.2,
            optimalValue: 90.0,
            unit: '%',
          ),
        ],
        historicalData: _generateHistoricalYieldData(1250.5, 0.05),
        predictedData: _generatePredictedYieldData(1250.5, 0.03),
        trend: YieldTrend.increasing,
      ),
      YieldPrediction(
        id: 'yp-002',
        cropName: 'Lettuce',
        greenhouseId: 'gh-002',
        predictionDate: now,
        harvestDate: now.add(const Duration(days: 15)),
        predictedYield: 320.8, // kg
        confidence: 94.7,
        factors: [
          YieldFactor(
            name: 'Growth Rate',
            impact: 0.91,
            type: FactorType.management,
            description: 'Excellent growth rate maintained',
            currentValue: 88.7,
            optimalValue: 85.0,
            unit: '%',
          ),
          YieldFactor(
            name: 'Light Exposure',
            impact: 0.87,
            type: FactorType.environmental,
            description: 'Optimal light conditions',
            currentValue: 720.0,
            optimalValue: 700.0,
            unit: 'lux',
          ),
        ],
        historicalData: _generateHistoricalYieldData(320.8, 0.02),
        predictedData: _generatePredictedYieldData(320.8, 0.01),
        trend: YieldTrend.stable,
      ),
    ];
  }

  List<DataPoint> _generateHistoricalYieldData(double baseYield, double variance) {
    final now = DateTime.now();
    final dataPoints = <DataPoint>[];
    
    for (int i = 30; i >= 0; i--) {
      final date = now.subtract(Duration(days: i));
      final varianceFactor = 1 + (variance * (i % 7 - 3) / 3);
      final value = baseYield * varianceFactor;
      
      dataPoints.add(DataPoint(
        timestamp: date,
        value: value,
        label: '${date.day}/${date.month}',
      ));
    }
    
    return dataPoints;
  }

  List<DataPoint> _generatePredictedYieldData(double baseYield, double growthRate) {
    final now = DateTime.now();
    final dataPoints = <DataPoint>[];
    
    for (int i = 1; i <= 45; i++) {
      final date = now.add(Duration(days: i));
      final growthFactor = 1 + (growthRate * i / 45);
      final value = baseYield * growthFactor;
      
      dataPoints.add(DataPoint(
        timestamp: date,
        value: value,
        label: '${date.day}/${date.month}',
      ));
    }
    
    return dataPoints;
  }

  List<SmartInsight> _generateMockSmartInsights(String? greenhouseId) {
    return [
      SmartInsight(
        id: 'si-001',
        title: 'Optimal Harvest Window Detected',
        description: 'AI analysis suggests the best harvest window for tomatoes in Greenhouse 1 is between 3-5 days from now.',
        type: InsightType.optimization,
        priority: InsightPriority.info,
        createdAt: DateTime.now().subtract(const Duration(hours: 1)),
        confidence: 94.2,
        affectedGreenhouses: ['gh-001'],
        data: {
          'crop': 'Tomatoes',
          'optimal_harvest_start': DateTime.now().add(const Duration(days: 3)).toIso8601String(),
          'optimal_harvest_end': DateTime.now().add(const Duration(days: 5)).toIso8601String(),
          'expected_quality': 95.8,
        },
        actions: [
          'Schedule harvest team',
          'Prepare storage facilities',
          'Update inventory systems',
        ],
      ),
      SmartInsight(
        id: 'si-002',
        title: 'Disease Risk Alert',
        description: 'High humidity conditions detected in Greenhouse 2 may increase risk of fungal diseases.',
        type: InsightType.alert,
        priority: InsightPriority.warning,
        createdAt: DateTime.now().subtract(const Duration(hours: 3)),
        confidence: 87.5,
        affectedGreenhouses: ['gh-002'],
        data: {
          'risk_factor': 'High humidity',
          'current_humidity': 85.2,
          'optimal_range': '60-75%',
          'risk_level': 'medium',
        },
        actions: [
          'Increase ventilation',
          'Monitor for disease symptoms',
          'Consider preventive fungicide',
        ],
      ),
      SmartInsight(
        id: 'si-003',
        title: 'Energy Optimization Opportunity',
        description: 'Analysis shows 15% energy savings possible by adjusting lighting schedules in all greenhouses.',
        type: InsightType.optimization,
        priority: InsightPriority.info,
        createdAt: DateTime.now().subtract(const Duration(hours: 6)),
        confidence: 91.3,
        affectedGreenhouses: ['gh-001', 'gh-002', 'gh-003'],
        data: {
          'potential_savings': 15.0,
          'current_consumption': 485.2,
          'optimized_consumption': 412.4,
          'implementation_cost': 'low',
        },
        actions: [
          'Review lighting schedules',
          'Implement gradual adjustments',
          'Monitor plant response',
        ],
      ),
      SmartInsight(
        id: 'si-004',
        title: 'Nutrient Deficiency Trend',
        description: 'Declining nutrient levels detected across multiple crops. Consider system-wide fertilization adjustment.',
        type: InsightType.trend,
        priority: InsightPriority.alert,
        createdAt: DateTime.now().subtract(const Duration(hours: 8)),
        confidence: 89.7,
        affectedGreenhouses: ['gh-001', 'gh-003'],
        data: {
          'trend_direction': 'declining',
          'affected_crops': ['Tomatoes', 'Peppers'],
          'average_decline': 8.5,
          'time_period': '7 days',
        },
        actions: [
          'Increase fertilization rates',
          'Check irrigation system',
          'Test soil samples',
        ],
      ),
    ];
  }

  void updateFilter(String filter) {
    state = state.copyWith(selectedFilter: filter);
  }

  void updateSelectedGreenhouse(String? greenhouseId) {
    state = state.copyWith(selectedGreenhouseId: greenhouseId);
    loadAIAssistantData(greenhouseId: greenhouseId);
  }

  void markInsightAsRead(String insightId) {
    final updatedInsights = state.smartInsights.map((insight) {
      if (insight.id == insightId) {
        return insight.copyWith(isRead: true);
      }
      return insight;
    }).toList();
    
    state = state.copyWith(smartInsights: updatedInsights);
  }

  void clearError() {
    state = state.copyWith(error: null);
  }
}

// Providers
final aiAssistantProvider = StateNotifierProvider<AIAssistantNotifier, AIAssistantState>((ref) {
  return AIAssistantNotifier();
});

final cropAnalysesProvider = Provider<List<CropAnalysis>>((ref) {
  return ref.watch(aiAssistantProvider).cropAnalyses;
});

final diseaseDetectionsProvider = Provider<List<DiseaseDetection>>((ref) {
  return ref.watch(aiAssistantProvider).diseaseDetections;
});

final yieldPredictionsProvider = Provider<List<YieldPrediction>>((ref) {
  return ref.watch(aiAssistantProvider).yieldPredictions;
});

final smartInsightsProvider = Provider<List<SmartInsight>>((ref) {
  return ref.watch(aiAssistantProvider).smartInsights;
});

final aiAssistantLoadingProvider = Provider<bool>((ref) {
  return ref.watch(aiAssistantProvider).isLoading;
});

final aiAssistantErrorProvider = Provider<String?>((ref) {
  return ref.watch(aiAssistantProvider).error;
}); 