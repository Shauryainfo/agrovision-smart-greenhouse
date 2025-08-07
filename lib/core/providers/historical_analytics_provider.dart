import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/historical_data_service.dart';
import '../../shared/models/analytics_model.dart';
import '../utils/logger.dart';

class HistoricalAnalyticsNotifier extends StateNotifier<AnalyticsState> {
  final HistoricalDataService _historicalDataService;

  HistoricalAnalyticsNotifier(this._historicalDataService) : super(const AnalyticsState());

  Future<void> loadAnalyticsData({String period = '7d', String? greenhouseId}) async {
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      // Calculate date range based on period
      final now = DateTime.now();
      DateTime startDate;
      
      switch (period) {
        case '1d':
          startDate = now.subtract(const Duration(days: 1));
          break;
        case '7d':
          startDate = now.subtract(const Duration(days: 7));
          break;
        case '30d':
          startDate = now.subtract(const Duration(days: 30));
          break;
        case '90d':
          startDate = now.subtract(const Duration(days: 90));
          break;
        default:
          startDate = now.subtract(const Duration(days: 7));
      }

      // Get historical data
      final weatherData = await _historicalDataService.getHistoricalWeatherData(
        startDate: startDate,
        endDate: now,
        location: 'default',
        aggregation: period == '1d' ? 'hourly' : 'daily',
      );

      final greenhouseData = await _historicalDataService.getHistoricalGreenhouseData(
        startDate: startDate,
        endDate: now,
        greenhouseId: greenhouseId,
        aggregation: period == '1d' ? 'hourly' : 'daily',
      );

      final summary = await _historicalDataService.getAnalyticsSummary(
        startDate: startDate,
        endDate: now,
        greenhouseId: greenhouseId,
        location: 'default',
      );

      // Convert to analytics models
      final analyticsData = _convertToAnalyticsData(weatherData, greenhouseData);
      final performanceMetrics = _generatePerformanceMetrics(summary);
      final charts = _generateCharts(weatherData, greenhouseData, period);

      state = state.copyWith(
        analyticsData: analyticsData,
        performanceMetrics: performanceMetrics,
        charts: charts,
        summary: _generateSummary(summary),
        isLoading: false,
        selectedPeriod: period,
        selectedGreenhouseId: greenhouseId,
      );

      Logger.info('Loaded historical analytics data for period: $period');
    } catch (e) {
      Logger.error('Error loading historical analytics data: $e');
      state = state.copyWith(
        isLoading: false,
        error: 'Failed to load analytics data: ${e.toString()}',
      );
    }
  }

  void updateSelectedPeriod(String period) {
    state = state.copyWith(selectedPeriod: period);
    loadAnalyticsData(period: period, greenhouseId: state.selectedGreenhouseId);
  }

  void updateSelectedGreenhouse(String? greenhouseId) {
    state = state.copyWith(selectedGreenhouseId: greenhouseId);
    loadAnalyticsData(period: state.selectedPeriod, greenhouseId: greenhouseId);
  }

  List<AnalyticsData> _convertToAnalyticsData(
    List<Map<String, dynamic>> weatherData,
    List<Map<String, dynamic>> greenhouseData,
  ) {
    final analyticsData = <AnalyticsData>[];
    
    // Convert weather data
    for (final weather in weatherData) {
      final timestamp = (weather['timestamp'] as dynamic).toDate();
      analyticsData.add(AnalyticsData(
        id: weather['id'] ?? 'weather_${timestamp.millisecondsSinceEpoch}',
        timestamp: timestamp,
        greenhouseId: 'weather',
        greenhouseName: 'Weather Data',
        temperature: (weather['temperature'] as num?)?.toDouble() ?? 0.0,
        humidity: (weather['humidity'] as num?)?.toDouble() ?? 0.0,
        lightLevel: 0.0, // Weather doesn't have light level
        soilMoisture: 0.0, // Weather doesn't have soil moisture
        ph: 0.0,
        co2: 0.0,
        energyConsumption: 0.0,
        waterUsage: 0.0,
        yield: 0.0,
        sensorReadings: [
          SensorReading(
            sensorId: 'weather_temp',
            sensorName: 'Weather Temperature',
            type: SensorType.temperature,
            value: (weather['temperature'] as num?)?.toDouble() ?? 0.0,
            unit: '°C',
            timestamp: timestamp,
          ),
          SensorReading(
            sensorId: 'weather_humidity',
            sensorName: 'Weather Humidity',
            type: SensorType.humidity,
            value: (weather['humidity'] as num?)?.toDouble() ?? 0.0,
            unit: '%',
            timestamp: timestamp,
          ),
        ],
      ));
    }

    // Convert greenhouse data
    for (final greenhouse in greenhouseData) {
      final timestamp = (greenhouse['timestamp'] as dynamic).toDate();
      final sensorReadings = (greenhouse['sensorReadings'] as List<dynamic>?)
          ?.map((sensor) => SensorReading(
                sensorId: sensor['sensorId'] ?? '',
                sensorName: sensor['sensorName'] ?? '',
                type: _parseSensorType(sensor['type'] ?? ''),
                value: (sensor['value'] as num?)?.toDouble() ?? 0.0,
                unit: sensor['unit'] ?? '',
                timestamp: (sensor['timestamp'] as dynamic)?.toDate() ?? timestamp,
              ))
          .toList() ?? [];

      analyticsData.add(AnalyticsData(
        id: greenhouse['id'] ?? 'greenhouse_${timestamp.millisecondsSinceEpoch}',
        timestamp: timestamp,
        greenhouseId: greenhouse['greenhouseId'] ?? '',
        greenhouseName: greenhouse['greenhouseName'] ?? '',
        temperature: (greenhouse['temperature'] as num?)?.toDouble() ?? 0.0,
        humidity: (greenhouse['humidity'] as num?)?.toDouble() ?? 0.0,
        lightLevel: (greenhouse['lightLevel'] as num?)?.toDouble() ?? 0.0,
        soilMoisture: (greenhouse['soilMoisture'] as num?)?.toDouble() ?? 0.0,
        ph: (greenhouse['ph'] as num?)?.toDouble() ?? 0.0,
        co2: (greenhouse['co2'] as num?)?.toDouble() ?? 0.0,
        energyConsumption: (greenhouse['energyConsumption'] as num?)?.toDouble() ?? 0.0,
        waterUsage: (greenhouse['waterUsage'] as num?)?.toDouble() ?? 0.0,
        yield: (greenhouse['cropYield'] as num?)?.toDouble() ?? 0.0,
        sensorReadings: sensorReadings,
      ));
    }

    // Sort by timestamp
    analyticsData.sort((a, b) => a.timestamp.compareTo(b.timestamp));
    return analyticsData;
  }

  SensorType _parseSensorType(String type) {
    switch (type.toLowerCase()) {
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

  List<PerformanceMetrics> _generatePerformanceMetrics(Map<String, dynamic> summary) {
    final weather = summary['weather'] as Map<String, dynamic>? ?? {};
    final greenhouse = summary['greenhouse'] as Map<String, dynamic>? ?? {};

    return [
      PerformanceMetrics(
        greenhouseId: 'overall',
        greenhouseName: 'Overall Performance',
        efficiencyScore: _calculateEfficiencyScore(weather, greenhouse),
        energyEfficiency: (greenhouse['energyConsumption']?['average'] as num?)?.toDouble() ?? 0.0,
        waterEfficiency: (greenhouse['waterUsage']?['average'] as num?)?.toDouble() ?? 0.0,
        yieldEfficiency: (greenhouse['cropYield'] as num?)?.toDouble() ?? 0.0,
        uptimePercentage: 95.0, // Mock value
        totalSensors: 8,
        activeSensors: 8,
        lastCalculated: DateTime.now(),
        trends: _generateTrends(summary),
      ),
    ];
  }

  double _calculateEfficiencyScore(Map<String, dynamic> weather, Map<String, dynamic> greenhouse) {
    double score = 0.0;
    int factors = 0;

    // Temperature efficiency (optimal range: 18-25°C)
    final temp = (greenhouse['temperature']?['average'] as num?)?.toDouble() ?? 0.0;
    if (temp > 0) {
      final tempScore = temp >= 18 && temp <= 25 ? 100.0 : 
                       temp >= 15 && temp <= 28 ? 80.0 : 
                       temp >= 10 && temp <= 30 ? 60.0 : 40.0;
      score += tempScore;
      factors++;
    }

    // Humidity efficiency (optimal range: 60-80%)
    final humidity = (greenhouse['humidity']?['average'] as num?)?.toDouble() ?? 0.0;
    if (humidity > 0) {
      final humidityScore = humidity >= 60 && humidity <= 80 ? 100.0 : 
                           humidity >= 50 && humidity <= 85 ? 80.0 : 
                           humidity >= 40 && humidity <= 90 ? 60.0 : 40.0;
      score += humidityScore;
      factors++;
    }

    return factors > 0 ? score / factors : 0.0;
  }

  List<MetricTrend> _generateTrends(Map<String, dynamic> summary) {
    return [
      MetricTrend(
        metricName: 'Temperature',
        dataPoints: _generateTrendDataPoints(
          (summary['greenhouse']?['temperature']?['average'] as num?)?.toDouble() ?? 0.0,
          2.0,
        ),
        direction: TrendDirection.up,
        changePercentage: 2.5,
        period: '7d',
      ),
      MetricTrend(
        metricName: 'Humidity',
        dataPoints: _generateTrendDataPoints(
          (summary['greenhouse']?['humidity']?['average'] as num?)?.toDouble() ?? 0.0,
          5.0,
        ),
        direction: TrendDirection.stable,
        changePercentage: 0.5,
        period: '7d',
      ),
    ];
  }

  List<DataPoint> _generateTrendDataPoints(double baseValue, double variation) {
    final dataPoints = <DataPoint>[];
    final now = DateTime.now();
    
    for (int i = 6; i >= 0; i--) {
      final date = now.subtract(Duration(days: i));
      final value = baseValue + (i % 3 == 0 ? variation : -variation * 0.5);
      dataPoints.add(DataPoint(
        timestamp: date,
        value: value,
        label: '${date.month}/${date.day}',
      ));
    }
    
    return dataPoints;
  }

  List<ChartData> _generateCharts(
    List<Map<String, dynamic>> weatherData,
    List<Map<String, dynamic>> greenhouseData,
    String period,
  ) {
    return [
      _generateTemperatureChart(weatherData, greenhouseData, period),
      _generateHumidityChart(weatherData, greenhouseData, period),
      _generateEnergyChart(greenhouseData, period),
      _generateYieldChart(greenhouseData, period),
    ];
  }

  ChartData _generateTemperatureChart(
    List<Map<String, dynamic>> weatherData,
    List<Map<String, dynamic>> greenhouseData,
    String period,
  ) {
    final dataPoints = <DataPoint>[];
    
    // Add weather temperature data
    for (final weather in weatherData) {
      final timestamp = (weather['timestamp'] as dynamic).toDate();
      dataPoints.add(DataPoint(
        timestamp: timestamp,
        value: (weather['temperature'] as num?)?.toDouble() ?? 0.0,
        label: _formatLabel(timestamp, period),
      ));
    }

    // Add greenhouse temperature data
    for (final greenhouse in greenhouseData) {
      final timestamp = (greenhouse['timestamp'] as dynamic).toDate();
      dataPoints.add(DataPoint(
        timestamp: timestamp,
        value: (greenhouse['temperature'] as num?)?.toDouble() ?? 0.0,
        label: _formatLabel(timestamp, period),
      ));
    }

    return ChartData(
      title: 'Temperature Trends',
      type: 'line',
      unit: '°C',
      colorScheme: ChartColorScheme.red,
      dataPoints: dataPoints,
    );
  }

  ChartData _generateHumidityChart(
    List<Map<String, dynamic>> weatherData,
    List<Map<String, dynamic>> greenhouseData,
    String period,
  ) {
    final dataPoints = <DataPoint>[];
    
    // Add weather humidity data
    for (final weather in weatherData) {
      final timestamp = (weather['timestamp'] as dynamic).toDate();
      dataPoints.add(DataPoint(
        timestamp: timestamp,
        value: (weather['humidity'] as num?)?.toDouble() ?? 0.0,
        label: _formatLabel(timestamp, period),
      ));
    }

    // Add greenhouse humidity data
    for (final greenhouse in greenhouseData) {
      final timestamp = (greenhouse['timestamp'] as dynamic).toDate();
      dataPoints.add(DataPoint(
        timestamp: timestamp,
        value: (greenhouse['humidity'] as num?)?.toDouble() ?? 0.0,
        label: _formatLabel(timestamp, period),
      ));
    }

    return ChartData(
      title: 'Humidity Trends',
      type: 'line',
      unit: '%',
      colorScheme: ChartColorScheme.blue,
      dataPoints: dataPoints,
    );
  }

  ChartData _generateEnergyChart(List<Map<String, dynamic>> greenhouseData, String period) {
    final dataPoints = <DataPoint>[];
    
    for (final greenhouse in greenhouseData) {
      final timestamp = (greenhouse['timestamp'] as dynamic).toDate();
      dataPoints.add(DataPoint(
        timestamp: timestamp,
        value: (greenhouse['energyConsumption'] as num?)?.toDouble() ?? 0.0,
        label: _formatLabel(timestamp, period),
      ));
    }

    return ChartData(
      title: 'Energy Consumption',
      type: 'bar',
      unit: 'kWh',
      colorScheme: ChartColorScheme.orange,
      dataPoints: dataPoints,
    );
  }

  ChartData _generateYieldChart(List<Map<String, dynamic>> greenhouseData, String period) {
    final dataPoints = <DataPoint>[];
    
    for (final greenhouse in greenhouseData) {
      final timestamp = (greenhouse['timestamp'] as dynamic).toDate();
      dataPoints.add(DataPoint(
        timestamp: timestamp,
        value: (greenhouse['cropYield'] as num?)?.toDouble() ?? 0.0,
        label: _formatLabel(timestamp, period),
      ));
    }

    return ChartData(
      title: 'Crop Yield',
      type: 'bar',
      unit: 'kg',
      colorScheme: ChartColorScheme.green,
      dataPoints: dataPoints,
    );
  }

  String _formatLabel(DateTime timestamp, String period) {
    switch (period) {
      case '1d':
        return '${timestamp.hour.toString().padLeft(2, '0')}:00';
      case '7d':
        return '${timestamp.month}/${timestamp.day}';
      case '30d':
        return '${timestamp.month}/${timestamp.day}';
      case '90d':
        return '${timestamp.month}/${timestamp.day}';
      default:
        return '${timestamp.month}/${timestamp.day}';
    }
  }

  AnalyticsSummary _generateSummary(Map<String, dynamic> summary) {
    final weather = summary['weather'] as Map<String, dynamic>? ?? {};
    final greenhouse = summary['greenhouse'] as Map<String, dynamic>? ?? {};

    return AnalyticsSummary(
      totalGreenhouses: 1,
      averageEfficiency: _calculateEfficiencyScore(weather, greenhouse),
      totalEnergyConsumption: (greenhouse['energyConsumption']?['total'] as num?)?.toDouble() ?? 0.0,
      totalWaterUsage: (greenhouse['waterUsage']?['total'] as num?)?.toDouble() ?? 0.0,
      totalYield: (greenhouse['cropYield'] as num?)?.toDouble() ?? 0.0,
      averageUptime: 95.0,
      charts: [],
      topPerformers: [],
      needsAttention: [],
    );
  }
}

// Provider
final historicalAnalyticsProvider = StateNotifierProvider<HistoricalAnalyticsNotifier, AnalyticsState>((ref) {
  final historicalDataService = ref.read(historicalDataServiceProvider);
  return HistoricalAnalyticsNotifier(historicalDataService);
}); 