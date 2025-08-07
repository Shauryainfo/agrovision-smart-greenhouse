import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../shared/models/greenhouse_model.dart';
import 'greenhouse_provider.dart';

class DashboardStats {
  final int activeGreenhouses;
  final int totalSensors;
  final int alertsToday;
  final double averageTemperature;
  final int maintenanceGreenhouses;
  final int offlineGreenhouses;
  final int errorGreenhouses;
  final DateTime lastUpdated;

  const DashboardStats({
    required this.activeGreenhouses,
    required this.totalSensors,
    required this.alertsToday,
    required this.averageTemperature,
    required this.maintenanceGreenhouses,
    required this.offlineGreenhouses,
    required this.errorGreenhouses,
    required this.lastUpdated,
  });

  DashboardStats copyWith({
    int? activeGreenhouses,
    int? totalSensors,
    int? alertsToday,
    double? averageTemperature,
    int? maintenanceGreenhouses,
    int? offlineGreenhouses,
    int? errorGreenhouses,
    DateTime? lastUpdated,
  }) {
    return DashboardStats(
      activeGreenhouses: activeGreenhouses ?? this.activeGreenhouses,
      totalSensors: totalSensors ?? this.totalSensors,
      alertsToday: alertsToday ?? this.alertsToday,
      averageTemperature: averageTemperature ?? this.averageTemperature,
      maintenanceGreenhouses: maintenanceGreenhouses ?? this.maintenanceGreenhouses,
      offlineGreenhouses: offlineGreenhouses ?? this.offlineGreenhouses,
      errorGreenhouses: errorGreenhouses ?? this.errorGreenhouses,
      lastUpdated: lastUpdated ?? this.lastUpdated,
    );
  }
}

class DashboardNotifier extends StateNotifier<DashboardStats> {
  DashboardNotifier() : super(DashboardStats(
    activeGreenhouses: 0,
    totalSensors: 0,
    alertsToday: 0,
    averageTemperature: 0.0,
    maintenanceGreenhouses: 0,
    offlineGreenhouses: 0,
    errorGreenhouses: 0,
    lastUpdated: DateTime.now(),
  ));

  void updateStats(List<Greenhouse> greenhouses) {
    // Calculate active greenhouses
    final activeGreenhouses = greenhouses.where((g) => g.status == GreenhouseStatus.active).length;
    
    // Calculate total sensors
    final totalSensors = greenhouses.fold<int>(0, (sum, g) => sum + g.sensors.length);
    
    // Calculate average temperature
    final temperatureSensors = greenhouses
        .expand((g) => g.sensors)
        .where((s) => s.type == SensorType.temperature && s.isActive)
        .toList();
    
    final averageTemperature = temperatureSensors.isEmpty 
        ? 0.0 
        : temperatureSensors.fold<double>(0.0, (sum, s) => sum + s.value) / temperatureSensors.length;
    
    // Calculate status counts
    final maintenanceGreenhouses = greenhouses.where((g) => g.status == GreenhouseStatus.maintenance).length;
    final offlineGreenhouses = greenhouses.where((g) => g.status == GreenhouseStatus.offline).length;
    final errorGreenhouses = greenhouses.where((g) => g.status == GreenhouseStatus.error).length;
    
    // Calculate alerts (simplified - could be enhanced with actual alert logic)
    final alertsToday = errorGreenhouses + maintenanceGreenhouses;
    
    state = DashboardStats(
      activeGreenhouses: activeGreenhouses,
      totalSensors: totalSensors,
      alertsToday: alertsToday,
      averageTemperature: averageTemperature,
      maintenanceGreenhouses: maintenanceGreenhouses,
      offlineGreenhouses: offlineGreenhouses,
      errorGreenhouses: errorGreenhouses,
      lastUpdated: DateTime.now(),
    );
  }
}

// Provider for real-time dashboard stats
final dashboardStatsProvider = StateNotifierProvider<DashboardNotifier, DashboardStats>((ref) {
  final notifier = DashboardNotifier();
  
  // Listen to real-time greenhouse updates
  ref.listen(greenhousesStreamProvider, (previous, next) {
    next.when(
      data: (greenhouses) => notifier.updateStats(greenhouses),
      loading: () => {}, // Keep current stats while loading
      error: (error, stack) => {}, // Keep current stats on error
    );
  });
  
  return notifier;
});

// Individual stat providers for easy access
final activeGreenhousesProvider = Provider<int>((ref) {
  return ref.watch(dashboardStatsProvider).activeGreenhouses;
});

final totalSensorsProvider = Provider<int>((ref) {
  return ref.watch(dashboardStatsProvider).totalSensors;
});

final alertsTodayProvider = Provider<int>((ref) {
  return ref.watch(dashboardStatsProvider).alertsToday;
});

final averageTemperatureProvider = Provider<double>((ref) {
  return ref.watch(dashboardStatsProvider).averageTemperature;
});

final dashboardLastUpdatedProvider = Provider<DateTime>((ref) {
  return ref.watch(dashboardStatsProvider).lastUpdated;
});

// Provider to check if dashboard data is real-time
final isDashboardRealTimeProvider = Provider<bool>((ref) {
  final lastUpdated = ref.watch(dashboardLastUpdatedProvider);
  final now = DateTime.now();
  final difference = now.difference(lastUpdated);
  // Consider data real-time if updated within last 30 seconds
  return difference.inSeconds < 30;
}); 