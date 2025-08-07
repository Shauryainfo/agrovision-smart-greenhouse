import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../shared/models/greenhouse_model.dart';
import '../services/greenhouse_service.dart';

class GreenhouseNotifier extends AsyncNotifier<GreenhouseState> {
  late final GreenhouseService _greenhouseService;

  @override
  Future<GreenhouseState> build() async {
    _greenhouseService = ref.read(greenhouseServiceProvider);
    
    // Initialize default greenhouses if none exist
    await _greenhouseService.initializeDefaultGreenhouses();
    
    // Load initial greenhouses
    return await _loadGreenhouses();
  }

  Future<GreenhouseState> _loadGreenhouses() async {
    try {
      final greenhouses = await _greenhouseService.getGreenhouses();
      return GreenhouseState(
        greenhouses: greenhouses,
        isLoading: false,
        error: null,
        selectedGreenhouse: null,
      );
    } catch (e) {
      return const GreenhouseState(
        greenhouses: [],
        isLoading: false,
        error: 'Failed to load greenhouses',
        selectedGreenhouse: null,
      );
    }
  }

  Future<void> loadGreenhouses() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      return await _loadGreenhouses();
    });
  }

  void selectGreenhouse(Greenhouse greenhouse) {
    state = state.when(
      data: (data) => AsyncValue.data(data.copyWith(selectedGreenhouse: greenhouse)),
      loading: () => state,
      error: (error, stack) => state,
    );
  }

  Future<void> toggleGreenhouseStatus(String greenhouseId, GreenhouseStatus newStatus) async {
    try {
      await _greenhouseService.updateGreenhouseStatus(greenhouseId, newStatus);
      
      // Update local state
      state = state.when(
        data: (data) {
          final updatedGreenhouses = data.greenhouses.map((gh) {
            if (gh.id == greenhouseId) {
              return gh.copyWith(status: newStatus);
            }
            return gh;
          }).toList();
          
          return AsyncValue.data(data.copyWith(greenhouses: updatedGreenhouses));
        },
        loading: () => state,
        error: (error, stack) => state,
      );
    } catch (e) {
      state = state.when(
        data: (data) => AsyncValue.data(data.copyWith(error: 'Failed to update greenhouse status: ${e.toString()}')),
        loading: () => state,
        error: (error, stack) => state,
      );
    }
  }

  Future<void> updateGreenhouseSettings(String greenhouseId, Map<String, dynamic> newSettings) async {
    try {
      await _greenhouseService.updateGreenhouseSettings(greenhouseId, newSettings);
      
      // Update local state
      state = state.when(
        data: (data) {
          final updatedGreenhouses = data.greenhouses.map((gh) {
            if (gh.id == greenhouseId) {
              return gh.copyWith(settings: newSettings);
            }
            return gh;
          }).toList();
          
          return AsyncValue.data(data.copyWith(greenhouses: updatedGreenhouses));
        },
        loading: () => state,
        error: (error, stack) => state,
      );
    } catch (e) {
      state = state.when(
        data: (data) => AsyncValue.data(data.copyWith(error: 'Failed to update greenhouse settings: ${e.toString()}')),
        loading: () => state,
        error: (error, stack) => state,
      );
    }
  }

  Future<void> updateGreenhouse(String greenhouseId, Greenhouse updatedGreenhouse) async {
    try {
      await _greenhouseService.updateGreenhouse(greenhouseId, updatedGreenhouse);
      
      // Update local state
      state = state.when(
        data: (data) {
          final updatedGreenhouses = data.greenhouses.map((gh) {
            if (gh.id == greenhouseId) {
              return updatedGreenhouse;
            }
            return gh;
          }).toList();
          
          return AsyncValue.data(data.copyWith(greenhouses: updatedGreenhouses));
        },
        loading: () => state,
        error: (error, stack) => state,
      );
    } catch (e) {
      state = state.when(
        data: (data) => AsyncValue.data(data.copyWith(error: 'Failed to update greenhouse: ${e.toString()}')),
        loading: () => state,
        error: (error, stack) => state,
      );
    }
  }

  Future<void> addGreenhouse(Greenhouse greenhouse) async {
    try {
      final newId = await _greenhouseService.addGreenhouse(greenhouse);
      final newGreenhouse = greenhouse.copyWith(id: newId);
      
      // Update local state
      state = state.when(
        data: (data) {
          final updatedGreenhouses = [...data.greenhouses, newGreenhouse];
          return AsyncValue.data(data.copyWith(greenhouses: updatedGreenhouses));
        },
        loading: () => state,
        error: (error, stack) => state,
      );
    } catch (e) {
      state = state.when(
        data: (data) => AsyncValue.data(data.copyWith(error: 'Failed to add greenhouse: ${e.toString()}')),
        loading: () => state,
        error: (error, stack) => state,
      );
    }
  }

  Future<void> deleteGreenhouse(String greenhouseId) async {
    try {
      await _greenhouseService.deleteGreenhouse(greenhouseId);
      
      // Update local state
      state = state.when(
        data: (data) {
          final updatedGreenhouses = data.greenhouses.where((gh) => gh.id != greenhouseId).toList();
          return AsyncValue.data(data.copyWith(greenhouses: updatedGreenhouses));
        },
        loading: () => state,
        error: (error, stack) => state,
      );
    } catch (e) {
      state = state.when(
        data: (data) => AsyncValue.data(data.copyWith(error: 'Failed to delete greenhouse: ${e.toString()}')),
        loading: () => state,
        error: (error, stack) => state,
      );
    }
  }

  Future<void> updateSensorData(String greenhouseId, List<Sensor> sensors) async {
    try {
      await _greenhouseService.updateSensorData(greenhouseId, sensors);
      
      // Update local state
      state = state.when(
        data: (data) {
          final updatedGreenhouses = data.greenhouses.map((gh) {
            if (gh.id == greenhouseId) {
              // Calculate new average values
              final avgTemp = _getAverageSensorValue(sensors, SensorType.temperature);
              final avgHumidity = _getAverageSensorValue(sensors, SensorType.humidity);
              final avgLight = _getAverageSensorValue(sensors, SensorType.light);
              final avgSoil = _getAverageSensorValue(sensors, SensorType.soilMoisture);
              
              return gh.copyWith(
                sensors: sensors,
                temperature: avgTemp,
                humidity: avgHumidity,
                lightLevel: avgLight,
                soilMoisture: avgSoil,
                lastUpdated: DateTime.now(),
              );
            }
            return gh;
          }).toList();
          
          return AsyncValue.data(data.copyWith(greenhouses: updatedGreenhouses));
        },
        loading: () => state,
        error: (error, stack) => state,
      );
    } catch (e) {
      state = state.when(
        data: (data) => AsyncValue.data(data.copyWith(error: 'Failed to update sensor data: ${e.toString()}')),
        loading: () => state,
        error: (error, stack) => state,
      );
    }
  }

  void clearError() {
    state = state.when(
      data: (data) => AsyncValue.data(data.copyWith(error: null)),
      loading: () => state,
      error: (error, stack) => state,
    );
  }

  double _getAverageSensorValue(List<Sensor> sensors, SensorType type) {
    final typeSensors = sensors.where((sensor) => sensor.type == type && sensor.isActive).toList();
    if (typeSensors.isEmpty) return 0.0;
    
    final sum = typeSensors.fold<double>(0.0, (sum, sensor) => sum + sensor.value);
    return sum / typeSensors.length;
  }
}

// Providers
final greenhouseProvider = AsyncNotifierProvider<GreenhouseNotifier, GreenhouseState>(() {
  return GreenhouseNotifier();
});

final greenhousesListProvider = Provider<List<Greenhouse>>((ref) {
  return ref.watch(greenhouseProvider).when(
    data: (state) => state.greenhouses,
    loading: () => [],
    error: (error, stack) => [],
  );
});

final selectedGreenhouseProvider = Provider<Greenhouse?>((ref) {
  return ref.watch(greenhouseProvider).when(
    data: (state) => state.selectedGreenhouse,
    loading: () => null,
    error: (error, stack) => null,
  );
});

final greenhouseLoadingProvider = Provider<bool>((ref) {
  return ref.watch(greenhouseProvider).when(
    data: (state) => state.isLoading,
    loading: () => true,
    error: (error, stack) => false,
  );
});

final greenhouseErrorProvider = Provider<String?>((ref) {
  return ref.watch(greenhouseProvider).when(
    data: (state) => state.error,
    loading: () => null,
    error: (error, stack) => error.toString(),
  );
});

// Stream providers for real-time updates
final greenhousesStreamProvider = StreamProvider<List<Greenhouse>>((ref) {
  final greenhouseService = ref.read(greenhouseServiceProvider);
  return greenhouseService.getGreenhousesStream();
});

final greenhouseStreamProvider = StreamProvider.family<Greenhouse?, String>((ref, id) {
  final greenhouseService = ref.read(greenhouseServiceProvider);
  return greenhouseService.getGreenhouseStream(id);
}); 