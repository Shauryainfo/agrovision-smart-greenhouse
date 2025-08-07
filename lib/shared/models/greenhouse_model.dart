import 'package:freezed_annotation/freezed_annotation.dart';

part 'greenhouse_model.freezed.dart';
part 'greenhouse_model.g.dart';

@freezed
class Greenhouse with _$Greenhouse {
  const factory Greenhouse({
    required String id,
    required String name,
    required String location,
    required GreenhouseStatus status,
    required double temperature,
    required double humidity,
    required double lightLevel,
    required double soilMoisture,
    required List<Sensor> sensors,
    required DateTime lastUpdated,
    String? description,
    Map<String, dynamic>? settings,
  }) = _Greenhouse;

  factory Greenhouse.fromJson(Map<String, dynamic> json) => _$GreenhouseFromJson(json);
}

@freezed
class Sensor with _$Sensor {
  const factory Sensor({
    required String id,
    required String name,
    required SensorType type,
    required double value,
    required String unit,
    required bool isActive,
    required DateTime lastReading,
    String? location,
  }) = _Sensor;

  factory Sensor.fromJson(Map<String, dynamic> json) => _$SensorFromJson(json);
}

enum GreenhouseStatus {
  @JsonValue('active')
  active,
  @JsonValue('maintenance')
  maintenance,
  @JsonValue('offline')
  offline,
  @JsonValue('error')
  error,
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
class GreenhouseState with _$GreenhouseState {
  const factory GreenhouseState({
    @Default([]) List<Greenhouse> greenhouses,
    @Default(false) bool isLoading,
    String? error,
    Greenhouse? selectedGreenhouse,
  }) = _GreenhouseState;
} 