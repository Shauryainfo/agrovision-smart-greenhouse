import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:state_notifier/state_notifier.dart';
import '../../shared/models/analytics_model.dart';

class AnalyticsNotifier extends StateNotifier<AnalyticsState> {
  AnalyticsNotifier() : super(const AnalyticsState());

  Future<void> loadAnalyticsData({String period = '7d', String? greenhouseId}) async {
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      // Simulate API call delay
      await Future.delayed(const Duration(seconds: 1));
      
      // Mock analytics data
      final analyticsData = _generateMockAnalyticsData(period, greenhouseId);
      final performanceMetrics = _generateMockPerformanceMetrics();
      final charts = _generateMockCharts(period, greenhouseId);
      final summary = _generateMockSummary();
      
      state = state.copyWith(
        analyticsData: analyticsData,
        performanceMetrics: performanceMetrics,
        charts: charts,
        summary: summary,
        isLoading: false,
        selectedPeriod: period,
        selectedGreenhouseId: greenhouseId,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Failed to load analytics data: ${e.toString()}',
      );
    }
  }

  List<AnalyticsData> _generateMockAnalyticsData(String period, String? greenhouseId) {
    final now = DateTime.now();
    final dataPoints = <AnalyticsData>[];
    
    // Generate data for the last 7 days
    for (int i = 6; i >= 0; i--) {
      final date = now.subtract(Duration(days: i));
      
      dataPoints.add(AnalyticsData(
        id: 'analytics-${date.millisecondsSinceEpoch}',
        timestamp: date,
        greenhouseId: 'gh-001',
        greenhouseName: 'Main Production House',
        temperature: 20 + (i * 0.8) + (i % 3 == 0 ? 2 : 0),
        humidity: 60 + (i * 1.2) + (i % 2 == 0 ? 5 : -3),
        lightLevel: 800 + (i * 50) + (i % 2 == 0 ? 100 : -50),
        soilMoisture: 75 + (i * 0.5) + (i % 2 == 0 ? 3 : -2),
        ph: 6.8 + (i * 0.1),
        co2: 450 + (i * 10),
        energyConsumption: 120 + (i * 5) + (i % 2 == 0 ? 10 : -5),
        waterUsage: 80 + (i * 3) + (i % 2 == 0 ? 8 : -4),
        yield: 95 + (i * 2) + (i % 2 == 0 ? 5 : -3),
        sensorReadings: [
          SensorReading(
            sensorId: 'temp-001',
            sensorName: 'Temperature Sensor',
            type: SensorType.temperature,
            value: 20 + (i * 0.8),
            unit: '°C',
            timestamp: date,
          ),
          SensorReading(
            sensorId: 'hum-001',
            sensorName: 'Humidity Sensor',
            type: SensorType.humidity,
            value: 60 + (i * 1.2),
            unit: '%',
            timestamp: date,
          ),
        ],
      ));
    }
    
    return dataPoints;
  }

  List<PerformanceMetrics> _generateMockPerformanceMetrics() {
    return [
      PerformanceMetrics(
        greenhouseId: 'gh-001',
        greenhouseName: 'Main Production House',
        efficiencyScore: 92.5,
        energyEfficiency: 88.3,
        waterEfficiency: 94.7,
        yieldEfficiency: 96.2,
        uptimePercentage: 99.1,
        totalSensors: 8,
        activeSensors: 8,
        lastCalculated: DateTime.now(),
        trends: [
          MetricTrend(
            metricName: 'Efficiency',
            dataPoints: _generateTrendDataPoints(92.5, 1.2),
            direction: TrendDirection.up,
            changePercentage: 1.2,
            period: '7d',
          ),
          MetricTrend(
            metricName: 'Energy',
            dataPoints: _generateTrendDataPoints(88.3, -0.8),
            direction: TrendDirection.down,
            changePercentage: -0.8,
            period: '7d',
          ),
        ],
      ),
      PerformanceMetrics(
        greenhouseId: 'gh-002',
        greenhouseName: 'Seedling Nursery',
        efficiencyScore: 87.2,
        energyEfficiency: 85.1,
        waterEfficiency: 89.3,
        yieldEfficiency: 91.8,
        uptimePercentage: 97.5,
        totalSensors: 6,
        activeSensors: 6,
        lastCalculated: DateTime.now(),
        trends: [
          MetricTrend(
            metricName: 'Efficiency',
            dataPoints: _generateTrendDataPoints(87.2, 2.1),
            direction: TrendDirection.up,
            changePercentage: 2.1,
            period: '7d',
          ),
        ],
      ),
      PerformanceMetrics(
        greenhouseId: 'gh-003',
        greenhouseName: 'Research Lab House',
        efficiencyScore: 95.8,
        energyEfficiency: 92.4,
        waterEfficiency: 96.1,
        yieldEfficiency: 98.3,
        uptimePercentage: 99.8,
        totalSensors: 10,
        activeSensors: 10,
        lastCalculated: DateTime.now(),
        trends: [
          MetricTrend(
            metricName: 'Efficiency',
            dataPoints: _generateTrendDataPoints(95.8, 0.5),
            direction: TrendDirection.up,
            changePercentage: 0.5,
            period: '7d',
          ),
        ],
      ),
    ];
  }

  List<DataPoint> _generateTrendDataPoints(double baseValue, double change) {
    final now = DateTime.now();
    final dataPoints = <DataPoint>[];
    
    for (int i = 6; i >= 0; i--) {
      final date = now.subtract(Duration(days: i));
      final value = baseValue + (change * (6 - i) / 6);
      dataPoints.add(DataPoint(
        timestamp: date,
        value: value,
        label: '${date.day}/${date.month}',
      ));
    }
    
    return dataPoints;
  }

  List<ChartData> _generateMockCharts(String period, String? greenhouseId) {
    return [
      ChartData(
        title: 'Temperature Trends',
        type: 'line',
        dataPoints: _generateChartDataPoints(20, 25, 7),
        unit: '°C',
        colorScheme: ChartColorScheme.blue,
      ),
      ChartData(
        title: 'Humidity Levels',
        type: 'line',
        dataPoints: _generateChartDataPoints(60, 75, 7),
        unit: '%',
        colorScheme: ChartColorScheme.green,
      ),
      ChartData(
        title: 'Energy Consumption',
        type: 'bar',
        dataPoints: _generateChartDataPoints(120, 140, 7),
        unit: 'kWh',
        colorScheme: ChartColorScheme.orange,
      ),
      ChartData(
        title: 'Water Usage',
        type: 'bar',
        dataPoints: _generateChartDataPoints(80, 95, 7),
        unit: 'L',
        colorScheme: ChartColorScheme.teal,
      ),
      ChartData(
        title: 'Yield Performance',
        type: 'line',
        dataPoints: _generateChartDataPoints(95, 105, 7),
        unit: '%',
        colorScheme: ChartColorScheme.purple,
      ),
    ];
  }

  List<DataPoint> _generateChartDataPoints(double min, double max, int count) {
    final now = DateTime.now();
    final dataPoints = <DataPoint>[];
    
    for (int i = count - 1; i >= 0; i--) {
      final date = now.subtract(Duration(days: i));
      final value = min + (max - min) * (i / (count - 1)) + (i % 2 == 0 ? 2 : -1);
      dataPoints.add(DataPoint(
        timestamp: date,
        value: value,
        label: '${date.day}/${date.month}',
      ));
    }
    
    return dataPoints;
  }

  AnalyticsSummary _generateMockSummary() {
    return AnalyticsSummary(
      totalGreenhouses: 4,
      averageEfficiency: 91.8,
      totalEnergyConsumption: 485.2,
      totalWaterUsage: 342.7,
      totalYield: 392.3,
      averageUptime: 98.8,
      charts: _generateMockCharts('7d', null),
      topPerformers: _generateMockPerformanceMetrics().take(2).toList(),
      needsAttention: _generateMockPerformanceMetrics().skip(2).take(1).toList(),
    );
  }

  void updateSelectedPeriod(String period) {
    state = state.copyWith(selectedPeriod: period);
    loadAnalyticsData(period: period, greenhouseId: state.selectedGreenhouseId);
  }

  void updateSelectedGreenhouse(String? greenhouseId) {
    state = state.copyWith(selectedGreenhouseId: greenhouseId);
    loadAnalyticsData(period: state.selectedPeriod, greenhouseId: greenhouseId);
  }

  void clearError() {
    state = state.copyWith(error: null);
  }
}

// Providers
final analyticsProvider = StateNotifierProvider<AnalyticsNotifier, AnalyticsState>((ref) {
  return AnalyticsNotifier();
});

final analyticsDataProvider = Provider<List<AnalyticsData>>((ref) {
  return ref.watch(analyticsProvider).analyticsData;
});

final performanceMetricsProvider = Provider<List<PerformanceMetrics>>((ref) {
  return ref.watch(analyticsProvider).performanceMetrics;
});

final chartsProvider = Provider<List<ChartData>>((ref) {
  return ref.watch(analyticsProvider).charts;
});

final analyticsSummaryProvider = Provider<AnalyticsSummary?>((ref) {
  return ref.watch(analyticsProvider).summary;
});

final analyticsLoadingProvider = Provider<bool>((ref) {
  return ref.watch(analyticsProvider).isLoading;
});

final analyticsErrorProvider = Provider<String?>((ref) {
  return ref.watch(analyticsProvider).error;
}); 