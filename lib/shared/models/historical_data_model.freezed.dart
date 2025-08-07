// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'historical_data_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

HistoricalWeatherData _$HistoricalWeatherDataFromJson(
    Map<String, dynamic> json) {
  return _HistoricalWeatherData.fromJson(json);
}

/// @nodoc
mixin _$HistoricalWeatherData {
  String get id => throw _privateConstructorUsedError;
  DateTime get timestamp => throw _privateConstructorUsedError;
  String get location => throw _privateConstructorUsedError;
  double get latitude => throw _privateConstructorUsedError;
  double get longitude => throw _privateConstructorUsedError;
  double get temperature => throw _privateConstructorUsedError;
  int get humidity => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String get icon => throw _privateConstructorUsedError;
  double get feelsLike => throw _privateConstructorUsedError;
  double get pressure => throw _privateConstructorUsedError;
  double get windSpeed => throw _privateConstructorUsedError;
  int get windDirection => throw _privateConstructorUsedError;
  double get visibility => throw _privateConstructorUsedError;
  double get uvIndex => throw _privateConstructorUsedError;
  double get precipitation => throw _privateConstructorUsedError;
  String get weatherCondition => throw _privateConstructorUsedError;

  /// Serializes this HistoricalWeatherData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of HistoricalWeatherData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $HistoricalWeatherDataCopyWith<HistoricalWeatherData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HistoricalWeatherDataCopyWith<$Res> {
  factory $HistoricalWeatherDataCopyWith(HistoricalWeatherData value,
          $Res Function(HistoricalWeatherData) then) =
      _$HistoricalWeatherDataCopyWithImpl<$Res, HistoricalWeatherData>;
  @useResult
  $Res call(
      {String id,
      DateTime timestamp,
      String location,
      double latitude,
      double longitude,
      double temperature,
      int humidity,
      String description,
      String icon,
      double feelsLike,
      double pressure,
      double windSpeed,
      int windDirection,
      double visibility,
      double uvIndex,
      double precipitation,
      String weatherCondition});
}

/// @nodoc
class _$HistoricalWeatherDataCopyWithImpl<$Res,
        $Val extends HistoricalWeatherData>
    implements $HistoricalWeatherDataCopyWith<$Res> {
  _$HistoricalWeatherDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of HistoricalWeatherData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? timestamp = null,
    Object? location = null,
    Object? latitude = null,
    Object? longitude = null,
    Object? temperature = null,
    Object? humidity = null,
    Object? description = null,
    Object? icon = null,
    Object? feelsLike = null,
    Object? pressure = null,
    Object? windSpeed = null,
    Object? windDirection = null,
    Object? visibility = null,
    Object? uvIndex = null,
    Object? precipitation = null,
    Object? weatherCondition = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      location: null == location
          ? _value.location
          : location // ignore: cast_nullable_to_non_nullable
              as String,
      latitude: null == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double,
      longitude: null == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double,
      temperature: null == temperature
          ? _value.temperature
          : temperature // ignore: cast_nullable_to_non_nullable
              as double,
      humidity: null == humidity
          ? _value.humidity
          : humidity // ignore: cast_nullable_to_non_nullable
              as int,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      icon: null == icon
          ? _value.icon
          : icon // ignore: cast_nullable_to_non_nullable
              as String,
      feelsLike: null == feelsLike
          ? _value.feelsLike
          : feelsLike // ignore: cast_nullable_to_non_nullable
              as double,
      pressure: null == pressure
          ? _value.pressure
          : pressure // ignore: cast_nullable_to_non_nullable
              as double,
      windSpeed: null == windSpeed
          ? _value.windSpeed
          : windSpeed // ignore: cast_nullable_to_non_nullable
              as double,
      windDirection: null == windDirection
          ? _value.windDirection
          : windDirection // ignore: cast_nullable_to_non_nullable
              as int,
      visibility: null == visibility
          ? _value.visibility
          : visibility // ignore: cast_nullable_to_non_nullable
              as double,
      uvIndex: null == uvIndex
          ? _value.uvIndex
          : uvIndex // ignore: cast_nullable_to_non_nullable
              as double,
      precipitation: null == precipitation
          ? _value.precipitation
          : precipitation // ignore: cast_nullable_to_non_nullable
              as double,
      weatherCondition: null == weatherCondition
          ? _value.weatherCondition
          : weatherCondition // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$HistoricalWeatherDataImplCopyWith<$Res>
    implements $HistoricalWeatherDataCopyWith<$Res> {
  factory _$$HistoricalWeatherDataImplCopyWith(
          _$HistoricalWeatherDataImpl value,
          $Res Function(_$HistoricalWeatherDataImpl) then) =
      __$$HistoricalWeatherDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      DateTime timestamp,
      String location,
      double latitude,
      double longitude,
      double temperature,
      int humidity,
      String description,
      String icon,
      double feelsLike,
      double pressure,
      double windSpeed,
      int windDirection,
      double visibility,
      double uvIndex,
      double precipitation,
      String weatherCondition});
}

/// @nodoc
class __$$HistoricalWeatherDataImplCopyWithImpl<$Res>
    extends _$HistoricalWeatherDataCopyWithImpl<$Res,
        _$HistoricalWeatherDataImpl>
    implements _$$HistoricalWeatherDataImplCopyWith<$Res> {
  __$$HistoricalWeatherDataImplCopyWithImpl(_$HistoricalWeatherDataImpl _value,
      $Res Function(_$HistoricalWeatherDataImpl) _then)
      : super(_value, _then);

  /// Create a copy of HistoricalWeatherData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? timestamp = null,
    Object? location = null,
    Object? latitude = null,
    Object? longitude = null,
    Object? temperature = null,
    Object? humidity = null,
    Object? description = null,
    Object? icon = null,
    Object? feelsLike = null,
    Object? pressure = null,
    Object? windSpeed = null,
    Object? windDirection = null,
    Object? visibility = null,
    Object? uvIndex = null,
    Object? precipitation = null,
    Object? weatherCondition = null,
  }) {
    return _then(_$HistoricalWeatherDataImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      location: null == location
          ? _value.location
          : location // ignore: cast_nullable_to_non_nullable
              as String,
      latitude: null == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double,
      longitude: null == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double,
      temperature: null == temperature
          ? _value.temperature
          : temperature // ignore: cast_nullable_to_non_nullable
              as double,
      humidity: null == humidity
          ? _value.humidity
          : humidity // ignore: cast_nullable_to_non_nullable
              as int,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      icon: null == icon
          ? _value.icon
          : icon // ignore: cast_nullable_to_non_nullable
              as String,
      feelsLike: null == feelsLike
          ? _value.feelsLike
          : feelsLike // ignore: cast_nullable_to_non_nullable
              as double,
      pressure: null == pressure
          ? _value.pressure
          : pressure // ignore: cast_nullable_to_non_nullable
              as double,
      windSpeed: null == windSpeed
          ? _value.windSpeed
          : windSpeed // ignore: cast_nullable_to_non_nullable
              as double,
      windDirection: null == windDirection
          ? _value.windDirection
          : windDirection // ignore: cast_nullable_to_non_nullable
              as int,
      visibility: null == visibility
          ? _value.visibility
          : visibility // ignore: cast_nullable_to_non_nullable
              as double,
      uvIndex: null == uvIndex
          ? _value.uvIndex
          : uvIndex // ignore: cast_nullable_to_non_nullable
              as double,
      precipitation: null == precipitation
          ? _value.precipitation
          : precipitation // ignore: cast_nullable_to_non_nullable
              as double,
      weatherCondition: null == weatherCondition
          ? _value.weatherCondition
          : weatherCondition // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$HistoricalWeatherDataImpl implements _HistoricalWeatherData {
  const _$HistoricalWeatherDataImpl(
      {required this.id,
      required this.timestamp,
      required this.location,
      required this.latitude,
      required this.longitude,
      required this.temperature,
      required this.humidity,
      required this.description,
      required this.icon,
      required this.feelsLike,
      required this.pressure,
      required this.windSpeed,
      required this.windDirection,
      required this.visibility,
      required this.uvIndex,
      required this.precipitation,
      required this.weatherCondition});

  factory _$HistoricalWeatherDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$HistoricalWeatherDataImplFromJson(json);

  @override
  final String id;
  @override
  final DateTime timestamp;
  @override
  final String location;
  @override
  final double latitude;
  @override
  final double longitude;
  @override
  final double temperature;
  @override
  final int humidity;
  @override
  final String description;
  @override
  final String icon;
  @override
  final double feelsLike;
  @override
  final double pressure;
  @override
  final double windSpeed;
  @override
  final int windDirection;
  @override
  final double visibility;
  @override
  final double uvIndex;
  @override
  final double precipitation;
  @override
  final String weatherCondition;

  @override
  String toString() {
    return 'HistoricalWeatherData(id: $id, timestamp: $timestamp, location: $location, latitude: $latitude, longitude: $longitude, temperature: $temperature, humidity: $humidity, description: $description, icon: $icon, feelsLike: $feelsLike, pressure: $pressure, windSpeed: $windSpeed, windDirection: $windDirection, visibility: $visibility, uvIndex: $uvIndex, precipitation: $precipitation, weatherCondition: $weatherCondition)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HistoricalWeatherDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude) &&
            (identical(other.temperature, temperature) ||
                other.temperature == temperature) &&
            (identical(other.humidity, humidity) ||
                other.humidity == humidity) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.icon, icon) || other.icon == icon) &&
            (identical(other.feelsLike, feelsLike) ||
                other.feelsLike == feelsLike) &&
            (identical(other.pressure, pressure) ||
                other.pressure == pressure) &&
            (identical(other.windSpeed, windSpeed) ||
                other.windSpeed == windSpeed) &&
            (identical(other.windDirection, windDirection) ||
                other.windDirection == windDirection) &&
            (identical(other.visibility, visibility) ||
                other.visibility == visibility) &&
            (identical(other.uvIndex, uvIndex) || other.uvIndex == uvIndex) &&
            (identical(other.precipitation, precipitation) ||
                other.precipitation == precipitation) &&
            (identical(other.weatherCondition, weatherCondition) ||
                other.weatherCondition == weatherCondition));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      timestamp,
      location,
      latitude,
      longitude,
      temperature,
      humidity,
      description,
      icon,
      feelsLike,
      pressure,
      windSpeed,
      windDirection,
      visibility,
      uvIndex,
      precipitation,
      weatherCondition);

  /// Create a copy of HistoricalWeatherData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$HistoricalWeatherDataImplCopyWith<_$HistoricalWeatherDataImpl>
      get copyWith => __$$HistoricalWeatherDataImplCopyWithImpl<
          _$HistoricalWeatherDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$HistoricalWeatherDataImplToJson(
      this,
    );
  }
}

abstract class _HistoricalWeatherData implements HistoricalWeatherData {
  const factory _HistoricalWeatherData(
      {required final String id,
      required final DateTime timestamp,
      required final String location,
      required final double latitude,
      required final double longitude,
      required final double temperature,
      required final int humidity,
      required final String description,
      required final String icon,
      required final double feelsLike,
      required final double pressure,
      required final double windSpeed,
      required final int windDirection,
      required final double visibility,
      required final double uvIndex,
      required final double precipitation,
      required final String weatherCondition}) = _$HistoricalWeatherDataImpl;

  factory _HistoricalWeatherData.fromJson(Map<String, dynamic> json) =
      _$HistoricalWeatherDataImpl.fromJson;

  @override
  String get id;
  @override
  DateTime get timestamp;
  @override
  String get location;
  @override
  double get latitude;
  @override
  double get longitude;
  @override
  double get temperature;
  @override
  int get humidity;
  @override
  String get description;
  @override
  String get icon;
  @override
  double get feelsLike;
  @override
  double get pressure;
  @override
  double get windSpeed;
  @override
  int get windDirection;
  @override
  double get visibility;
  @override
  double get uvIndex;
  @override
  double get precipitation;
  @override
  String get weatherCondition;

  /// Create a copy of HistoricalWeatherData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$HistoricalWeatherDataImplCopyWith<_$HistoricalWeatherDataImpl>
      get copyWith => throw _privateConstructorUsedError;
}

HistoricalGreenhouseData _$HistoricalGreenhouseDataFromJson(
    Map<String, dynamic> json) {
  return _HistoricalGreenhouseData.fromJson(json);
}

/// @nodoc
mixin _$HistoricalGreenhouseData {
  String get id => throw _privateConstructorUsedError;
  DateTime get timestamp => throw _privateConstructorUsedError;
  String get greenhouseId => throw _privateConstructorUsedError;
  String get greenhouseName => throw _privateConstructorUsedError;
  double get temperature => throw _privateConstructorUsedError;
  double get humidity => throw _privateConstructorUsedError;
  double get lightLevel => throw _privateConstructorUsedError;
  double get soilMoisture => throw _privateConstructorUsedError;
  double get ph => throw _privateConstructorUsedError;
  double get co2 => throw _privateConstructorUsedError;
  double get energyConsumption => throw _privateConstructorUsedError;
  double get waterUsage => throw _privateConstructorUsedError;
  double get yield => throw _privateConstructorUsedError;
  List<HistoricalSensorReading> get sensorReadings =>
      throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;

  /// Serializes this HistoricalGreenhouseData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of HistoricalGreenhouseData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $HistoricalGreenhouseDataCopyWith<HistoricalGreenhouseData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HistoricalGreenhouseDataCopyWith<$Res> {
  factory $HistoricalGreenhouseDataCopyWith(HistoricalGreenhouseData value,
          $Res Function(HistoricalGreenhouseData) then) =
      _$HistoricalGreenhouseDataCopyWithImpl<$Res, HistoricalGreenhouseData>;
  @useResult
  $Res call(
      {String id,
      DateTime timestamp,
      String greenhouseId,
      String greenhouseName,
      double temperature,
      double humidity,
      double lightLevel,
      double soilMoisture,
      double ph,
      double co2,
      double energyConsumption,
      double waterUsage,
      double yield,
      List<HistoricalSensorReading> sensorReadings,
      String status});
}

/// @nodoc
class _$HistoricalGreenhouseDataCopyWithImpl<$Res,
        $Val extends HistoricalGreenhouseData>
    implements $HistoricalGreenhouseDataCopyWith<$Res> {
  _$HistoricalGreenhouseDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of HistoricalGreenhouseData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? timestamp = null,
    Object? greenhouseId = null,
    Object? greenhouseName = null,
    Object? temperature = null,
    Object? humidity = null,
    Object? lightLevel = null,
    Object? soilMoisture = null,
    Object? ph = null,
    Object? co2 = null,
    Object? energyConsumption = null,
    Object? waterUsage = null,
    Object? yield = null,
    Object? sensorReadings = null,
    Object? status = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      greenhouseId: null == greenhouseId
          ? _value.greenhouseId
          : greenhouseId // ignore: cast_nullable_to_non_nullable
              as String,
      greenhouseName: null == greenhouseName
          ? _value.greenhouseName
          : greenhouseName // ignore: cast_nullable_to_non_nullable
              as String,
      temperature: null == temperature
          ? _value.temperature
          : temperature // ignore: cast_nullable_to_non_nullable
              as double,
      humidity: null == humidity
          ? _value.humidity
          : humidity // ignore: cast_nullable_to_non_nullable
              as double,
      lightLevel: null == lightLevel
          ? _value.lightLevel
          : lightLevel // ignore: cast_nullable_to_non_nullable
              as double,
      soilMoisture: null == soilMoisture
          ? _value.soilMoisture
          : soilMoisture // ignore: cast_nullable_to_non_nullable
              as double,
      ph: null == ph
          ? _value.ph
          : ph // ignore: cast_nullable_to_non_nullable
              as double,
      co2: null == co2
          ? _value.co2
          : co2 // ignore: cast_nullable_to_non_nullable
              as double,
      energyConsumption: null == energyConsumption
          ? _value.energyConsumption
          : energyConsumption // ignore: cast_nullable_to_non_nullable
              as double,
      waterUsage: null == waterUsage
          ? _value.waterUsage
          : waterUsage // ignore: cast_nullable_to_non_nullable
              as double,
      yield: null == yield
          ? _value.yield
          : yield // ignore: cast_nullable_to_non_nullable
              as double,
      sensorReadings: null == sensorReadings
          ? _value.sensorReadings
          : sensorReadings // ignore: cast_nullable_to_non_nullable
              as List<HistoricalSensorReading>,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$HistoricalGreenhouseDataImplCopyWith<$Res>
    implements $HistoricalGreenhouseDataCopyWith<$Res> {
  factory _$$HistoricalGreenhouseDataImplCopyWith(
          _$HistoricalGreenhouseDataImpl value,
          $Res Function(_$HistoricalGreenhouseDataImpl) then) =
      __$$HistoricalGreenhouseDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      DateTime timestamp,
      String greenhouseId,
      String greenhouseName,
      double temperature,
      double humidity,
      double lightLevel,
      double soilMoisture,
      double ph,
      double co2,
      double energyConsumption,
      double waterUsage,
      double yield,
      List<HistoricalSensorReading> sensorReadings,
      String status});
}

/// @nodoc
class __$$HistoricalGreenhouseDataImplCopyWithImpl<$Res>
    extends _$HistoricalGreenhouseDataCopyWithImpl<$Res,
        _$HistoricalGreenhouseDataImpl>
    implements _$$HistoricalGreenhouseDataImplCopyWith<$Res> {
  __$$HistoricalGreenhouseDataImplCopyWithImpl(
      _$HistoricalGreenhouseDataImpl _value,
      $Res Function(_$HistoricalGreenhouseDataImpl) _then)
      : super(_value, _then);

  /// Create a copy of HistoricalGreenhouseData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? timestamp = null,
    Object? greenhouseId = null,
    Object? greenhouseName = null,
    Object? temperature = null,
    Object? humidity = null,
    Object? lightLevel = null,
    Object? soilMoisture = null,
    Object? ph = null,
    Object? co2 = null,
    Object? energyConsumption = null,
    Object? waterUsage = null,
    Object? yield = null,
    Object? sensorReadings = null,
    Object? status = null,
  }) {
    return _then(_$HistoricalGreenhouseDataImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      greenhouseId: null == greenhouseId
          ? _value.greenhouseId
          : greenhouseId // ignore: cast_nullable_to_non_nullable
              as String,
      greenhouseName: null == greenhouseName
          ? _value.greenhouseName
          : greenhouseName // ignore: cast_nullable_to_non_nullable
              as String,
      temperature: null == temperature
          ? _value.temperature
          : temperature // ignore: cast_nullable_to_non_nullable
              as double,
      humidity: null == humidity
          ? _value.humidity
          : humidity // ignore: cast_nullable_to_non_nullable
              as double,
      lightLevel: null == lightLevel
          ? _value.lightLevel
          : lightLevel // ignore: cast_nullable_to_non_nullable
              as double,
      soilMoisture: null == soilMoisture
          ? _value.soilMoisture
          : soilMoisture // ignore: cast_nullable_to_non_nullable
              as double,
      ph: null == ph
          ? _value.ph
          : ph // ignore: cast_nullable_to_non_nullable
              as double,
      co2: null == co2
          ? _value.co2
          : co2 // ignore: cast_nullable_to_non_nullable
              as double,
      energyConsumption: null == energyConsumption
          ? _value.energyConsumption
          : energyConsumption // ignore: cast_nullable_to_non_nullable
              as double,
      waterUsage: null == waterUsage
          ? _value.waterUsage
          : waterUsage // ignore: cast_nullable_to_non_nullable
              as double,
      yield: null == yield
          ? _value.yield
          : yield // ignore: cast_nullable_to_non_nullable
              as double,
      sensorReadings: null == sensorReadings
          ? _value._sensorReadings
          : sensorReadings // ignore: cast_nullable_to_non_nullable
              as List<HistoricalSensorReading>,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$HistoricalGreenhouseDataImpl implements _HistoricalGreenhouseData {
  const _$HistoricalGreenhouseDataImpl(
      {required this.id,
      required this.timestamp,
      required this.greenhouseId,
      required this.greenhouseName,
      required this.temperature,
      required this.humidity,
      required this.lightLevel,
      required this.soilMoisture,
      required this.ph,
      required this.co2,
      required this.energyConsumption,
      required this.waterUsage,
      required this.yield,
      required final List<HistoricalSensorReading> sensorReadings,
      required this.status})
      : _sensorReadings = sensorReadings;

  factory _$HistoricalGreenhouseDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$HistoricalGreenhouseDataImplFromJson(json);

  @override
  final String id;
  @override
  final DateTime timestamp;
  @override
  final String greenhouseId;
  @override
  final String greenhouseName;
  @override
  final double temperature;
  @override
  final double humidity;
  @override
  final double lightLevel;
  @override
  final double soilMoisture;
  @override
  final double ph;
  @override
  final double co2;
  @override
  final double energyConsumption;
  @override
  final double waterUsage;
  @override
  final double yield;
  final List<HistoricalSensorReading> _sensorReadings;
  @override
  List<HistoricalSensorReading> get sensorReadings {
    if (_sensorReadings is EqualUnmodifiableListView) return _sensorReadings;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_sensorReadings);
  }

  @override
  final String status;

  @override
  String toString() {
    return 'HistoricalGreenhouseData(id: $id, timestamp: $timestamp, greenhouseId: $greenhouseId, greenhouseName: $greenhouseName, temperature: $temperature, humidity: $humidity, lightLevel: $lightLevel, soilMoisture: $soilMoisture, ph: $ph, co2: $co2, energyConsumption: $energyConsumption, waterUsage: $waterUsage, yield: $yield, sensorReadings: $sensorReadings, status: $status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HistoricalGreenhouseDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.greenhouseId, greenhouseId) ||
                other.greenhouseId == greenhouseId) &&
            (identical(other.greenhouseName, greenhouseName) ||
                other.greenhouseName == greenhouseName) &&
            (identical(other.temperature, temperature) ||
                other.temperature == temperature) &&
            (identical(other.humidity, humidity) ||
                other.humidity == humidity) &&
            (identical(other.lightLevel, lightLevel) ||
                other.lightLevel == lightLevel) &&
            (identical(other.soilMoisture, soilMoisture) ||
                other.soilMoisture == soilMoisture) &&
            (identical(other.ph, ph) || other.ph == ph) &&
            (identical(other.co2, co2) || other.co2 == co2) &&
            (identical(other.energyConsumption, energyConsumption) ||
                other.energyConsumption == energyConsumption) &&
            (identical(other.waterUsage, waterUsage) ||
                other.waterUsage == waterUsage) &&
            (identical(other.yield, yield) || other.yield == yield) &&
            const DeepCollectionEquality()
                .equals(other._sensorReadings, _sensorReadings) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      timestamp,
      greenhouseId,
      greenhouseName,
      temperature,
      humidity,
      lightLevel,
      soilMoisture,
      ph,
      co2,
      energyConsumption,
      waterUsage,
      yield,
      const DeepCollectionEquality().hash(_sensorReadings),
      status);

  /// Create a copy of HistoricalGreenhouseData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$HistoricalGreenhouseDataImplCopyWith<_$HistoricalGreenhouseDataImpl>
      get copyWith => __$$HistoricalGreenhouseDataImplCopyWithImpl<
          _$HistoricalGreenhouseDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$HistoricalGreenhouseDataImplToJson(
      this,
    );
  }
}

abstract class _HistoricalGreenhouseData implements HistoricalGreenhouseData {
  const factory _HistoricalGreenhouseData(
      {required final String id,
      required final DateTime timestamp,
      required final String greenhouseId,
      required final String greenhouseName,
      required final double temperature,
      required final double humidity,
      required final double lightLevel,
      required final double soilMoisture,
      required final double ph,
      required final double co2,
      required final double energyConsumption,
      required final double waterUsage,
      required final double yield,
      required final List<HistoricalSensorReading> sensorReadings,
      required final String status}) = _$HistoricalGreenhouseDataImpl;

  factory _HistoricalGreenhouseData.fromJson(Map<String, dynamic> json) =
      _$HistoricalGreenhouseDataImpl.fromJson;

  @override
  String get id;
  @override
  DateTime get timestamp;
  @override
  String get greenhouseId;
  @override
  String get greenhouseName;
  @override
  double get temperature;
  @override
  double get humidity;
  @override
  double get lightLevel;
  @override
  double get soilMoisture;
  @override
  double get ph;
  @override
  double get co2;
  @override
  double get energyConsumption;
  @override
  double get waterUsage;
  @override
  double get yield;
  @override
  List<HistoricalSensorReading> get sensorReadings;
  @override
  String get status;

  /// Create a copy of HistoricalGreenhouseData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$HistoricalGreenhouseDataImplCopyWith<_$HistoricalGreenhouseDataImpl>
      get copyWith => throw _privateConstructorUsedError;
}

HistoricalSensorReading _$HistoricalSensorReadingFromJson(
    Map<String, dynamic> json) {
  return _HistoricalSensorReading.fromJson(json);
}

/// @nodoc
mixin _$HistoricalSensorReading {
  String get sensorId => throw _privateConstructorUsedError;
  String get sensorName => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError;
  double get value => throw _privateConstructorUsedError;
  String get unit => throw _privateConstructorUsedError;
  DateTime get timestamp => throw _privateConstructorUsedError;
  bool get isActive => throw _privateConstructorUsedError;

  /// Serializes this HistoricalSensorReading to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of HistoricalSensorReading
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $HistoricalSensorReadingCopyWith<HistoricalSensorReading> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HistoricalSensorReadingCopyWith<$Res> {
  factory $HistoricalSensorReadingCopyWith(HistoricalSensorReading value,
          $Res Function(HistoricalSensorReading) then) =
      _$HistoricalSensorReadingCopyWithImpl<$Res, HistoricalSensorReading>;
  @useResult
  $Res call(
      {String sensorId,
      String sensorName,
      String type,
      double value,
      String unit,
      DateTime timestamp,
      bool isActive});
}

/// @nodoc
class _$HistoricalSensorReadingCopyWithImpl<$Res,
        $Val extends HistoricalSensorReading>
    implements $HistoricalSensorReadingCopyWith<$Res> {
  _$HistoricalSensorReadingCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of HistoricalSensorReading
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sensorId = null,
    Object? sensorName = null,
    Object? type = null,
    Object? value = null,
    Object? unit = null,
    Object? timestamp = null,
    Object? isActive = null,
  }) {
    return _then(_value.copyWith(
      sensorId: null == sensorId
          ? _value.sensorId
          : sensorId // ignore: cast_nullable_to_non_nullable
              as String,
      sensorName: null == sensorName
          ? _value.sensorName
          : sensorName // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      value: null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as double,
      unit: null == unit
          ? _value.unit
          : unit // ignore: cast_nullable_to_non_nullable
              as String,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$HistoricalSensorReadingImplCopyWith<$Res>
    implements $HistoricalSensorReadingCopyWith<$Res> {
  factory _$$HistoricalSensorReadingImplCopyWith(
          _$HistoricalSensorReadingImpl value,
          $Res Function(_$HistoricalSensorReadingImpl) then) =
      __$$HistoricalSensorReadingImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String sensorId,
      String sensorName,
      String type,
      double value,
      String unit,
      DateTime timestamp,
      bool isActive});
}

/// @nodoc
class __$$HistoricalSensorReadingImplCopyWithImpl<$Res>
    extends _$HistoricalSensorReadingCopyWithImpl<$Res,
        _$HistoricalSensorReadingImpl>
    implements _$$HistoricalSensorReadingImplCopyWith<$Res> {
  __$$HistoricalSensorReadingImplCopyWithImpl(
      _$HistoricalSensorReadingImpl _value,
      $Res Function(_$HistoricalSensorReadingImpl) _then)
      : super(_value, _then);

  /// Create a copy of HistoricalSensorReading
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sensorId = null,
    Object? sensorName = null,
    Object? type = null,
    Object? value = null,
    Object? unit = null,
    Object? timestamp = null,
    Object? isActive = null,
  }) {
    return _then(_$HistoricalSensorReadingImpl(
      sensorId: null == sensorId
          ? _value.sensorId
          : sensorId // ignore: cast_nullable_to_non_nullable
              as String,
      sensorName: null == sensorName
          ? _value.sensorName
          : sensorName // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      value: null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as double,
      unit: null == unit
          ? _value.unit
          : unit // ignore: cast_nullable_to_non_nullable
              as String,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$HistoricalSensorReadingImpl implements _HistoricalSensorReading {
  const _$HistoricalSensorReadingImpl(
      {required this.sensorId,
      required this.sensorName,
      required this.type,
      required this.value,
      required this.unit,
      required this.timestamp,
      required this.isActive});

  factory _$HistoricalSensorReadingImpl.fromJson(Map<String, dynamic> json) =>
      _$$HistoricalSensorReadingImplFromJson(json);

  @override
  final String sensorId;
  @override
  final String sensorName;
  @override
  final String type;
  @override
  final double value;
  @override
  final String unit;
  @override
  final DateTime timestamp;
  @override
  final bool isActive;

  @override
  String toString() {
    return 'HistoricalSensorReading(sensorId: $sensorId, sensorName: $sensorName, type: $type, value: $value, unit: $unit, timestamp: $timestamp, isActive: $isActive)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HistoricalSensorReadingImpl &&
            (identical(other.sensorId, sensorId) ||
                other.sensorId == sensorId) &&
            (identical(other.sensorName, sensorName) ||
                other.sensorName == sensorName) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.value, value) || other.value == value) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, sensorId, sensorName, type,
      value, unit, timestamp, isActive);

  /// Create a copy of HistoricalSensorReading
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$HistoricalSensorReadingImplCopyWith<_$HistoricalSensorReadingImpl>
      get copyWith => __$$HistoricalSensorReadingImplCopyWithImpl<
          _$HistoricalSensorReadingImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$HistoricalSensorReadingImplToJson(
      this,
    );
  }
}

abstract class _HistoricalSensorReading implements HistoricalSensorReading {
  const factory _HistoricalSensorReading(
      {required final String sensorId,
      required final String sensorName,
      required final String type,
      required final double value,
      required final String unit,
      required final DateTime timestamp,
      required final bool isActive}) = _$HistoricalSensorReadingImpl;

  factory _HistoricalSensorReading.fromJson(Map<String, dynamic> json) =
      _$HistoricalSensorReadingImpl.fromJson;

  @override
  String get sensorId;
  @override
  String get sensorName;
  @override
  String get type;
  @override
  double get value;
  @override
  String get unit;
  @override
  DateTime get timestamp;
  @override
  bool get isActive;

  /// Create a copy of HistoricalSensorReading
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$HistoricalSensorReadingImplCopyWith<_$HistoricalSensorReadingImpl>
      get copyWith => throw _privateConstructorUsedError;
}

HistoricalAnalyticsData _$HistoricalAnalyticsDataFromJson(
    Map<String, dynamic> json) {
  return _HistoricalAnalyticsData.fromJson(json);
}

/// @nodoc
mixin _$HistoricalAnalyticsData {
  String get id => throw _privateConstructorUsedError;
  DateTime get timestamp => throw _privateConstructorUsedError;
  String get dataType =>
      throw _privateConstructorUsedError; // 'weather', 'greenhouse', 'performance'
  Map<String, dynamic> get data => throw _privateConstructorUsedError;
  String get location => throw _privateConstructorUsedError;
  String? get greenhouseId => throw _privateConstructorUsedError;
  String? get greenhouseName => throw _privateConstructorUsedError;

  /// Serializes this HistoricalAnalyticsData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of HistoricalAnalyticsData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $HistoricalAnalyticsDataCopyWith<HistoricalAnalyticsData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HistoricalAnalyticsDataCopyWith<$Res> {
  factory $HistoricalAnalyticsDataCopyWith(HistoricalAnalyticsData value,
          $Res Function(HistoricalAnalyticsData) then) =
      _$HistoricalAnalyticsDataCopyWithImpl<$Res, HistoricalAnalyticsData>;
  @useResult
  $Res call(
      {String id,
      DateTime timestamp,
      String dataType,
      Map<String, dynamic> data,
      String location,
      String? greenhouseId,
      String? greenhouseName});
}

/// @nodoc
class _$HistoricalAnalyticsDataCopyWithImpl<$Res,
        $Val extends HistoricalAnalyticsData>
    implements $HistoricalAnalyticsDataCopyWith<$Res> {
  _$HistoricalAnalyticsDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of HistoricalAnalyticsData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? timestamp = null,
    Object? dataType = null,
    Object? data = null,
    Object? location = null,
    Object? greenhouseId = freezed,
    Object? greenhouseName = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      dataType: null == dataType
          ? _value.dataType
          : dataType // ignore: cast_nullable_to_non_nullable
              as String,
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
      location: null == location
          ? _value.location
          : location // ignore: cast_nullable_to_non_nullable
              as String,
      greenhouseId: freezed == greenhouseId
          ? _value.greenhouseId
          : greenhouseId // ignore: cast_nullable_to_non_nullable
              as String?,
      greenhouseName: freezed == greenhouseName
          ? _value.greenhouseName
          : greenhouseName // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$HistoricalAnalyticsDataImplCopyWith<$Res>
    implements $HistoricalAnalyticsDataCopyWith<$Res> {
  factory _$$HistoricalAnalyticsDataImplCopyWith(
          _$HistoricalAnalyticsDataImpl value,
          $Res Function(_$HistoricalAnalyticsDataImpl) then) =
      __$$HistoricalAnalyticsDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      DateTime timestamp,
      String dataType,
      Map<String, dynamic> data,
      String location,
      String? greenhouseId,
      String? greenhouseName});
}

/// @nodoc
class __$$HistoricalAnalyticsDataImplCopyWithImpl<$Res>
    extends _$HistoricalAnalyticsDataCopyWithImpl<$Res,
        _$HistoricalAnalyticsDataImpl>
    implements _$$HistoricalAnalyticsDataImplCopyWith<$Res> {
  __$$HistoricalAnalyticsDataImplCopyWithImpl(
      _$HistoricalAnalyticsDataImpl _value,
      $Res Function(_$HistoricalAnalyticsDataImpl) _then)
      : super(_value, _then);

  /// Create a copy of HistoricalAnalyticsData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? timestamp = null,
    Object? dataType = null,
    Object? data = null,
    Object? location = null,
    Object? greenhouseId = freezed,
    Object? greenhouseName = freezed,
  }) {
    return _then(_$HistoricalAnalyticsDataImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      dataType: null == dataType
          ? _value.dataType
          : dataType // ignore: cast_nullable_to_non_nullable
              as String,
      data: null == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
      location: null == location
          ? _value.location
          : location // ignore: cast_nullable_to_non_nullable
              as String,
      greenhouseId: freezed == greenhouseId
          ? _value.greenhouseId
          : greenhouseId // ignore: cast_nullable_to_non_nullable
              as String?,
      greenhouseName: freezed == greenhouseName
          ? _value.greenhouseName
          : greenhouseName // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$HistoricalAnalyticsDataImpl implements _HistoricalAnalyticsData {
  const _$HistoricalAnalyticsDataImpl(
      {required this.id,
      required this.timestamp,
      required this.dataType,
      required final Map<String, dynamic> data,
      required this.location,
      required this.greenhouseId,
      required this.greenhouseName})
      : _data = data;

  factory _$HistoricalAnalyticsDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$HistoricalAnalyticsDataImplFromJson(json);

  @override
  final String id;
  @override
  final DateTime timestamp;
  @override
  final String dataType;
// 'weather', 'greenhouse', 'performance'
  final Map<String, dynamic> _data;
// 'weather', 'greenhouse', 'performance'
  @override
  Map<String, dynamic> get data {
    if (_data is EqualUnmodifiableMapView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_data);
  }

  @override
  final String location;
  @override
  final String? greenhouseId;
  @override
  final String? greenhouseName;

  @override
  String toString() {
    return 'HistoricalAnalyticsData(id: $id, timestamp: $timestamp, dataType: $dataType, data: $data, location: $location, greenhouseId: $greenhouseId, greenhouseName: $greenhouseName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HistoricalAnalyticsDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.dataType, dataType) ||
                other.dataType == dataType) &&
            const DeepCollectionEquality().equals(other._data, _data) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.greenhouseId, greenhouseId) ||
                other.greenhouseId == greenhouseId) &&
            (identical(other.greenhouseName, greenhouseName) ||
                other.greenhouseName == greenhouseName));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      timestamp,
      dataType,
      const DeepCollectionEquality().hash(_data),
      location,
      greenhouseId,
      greenhouseName);

  /// Create a copy of HistoricalAnalyticsData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$HistoricalAnalyticsDataImplCopyWith<_$HistoricalAnalyticsDataImpl>
      get copyWith => __$$HistoricalAnalyticsDataImplCopyWithImpl<
          _$HistoricalAnalyticsDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$HistoricalAnalyticsDataImplToJson(
      this,
    );
  }
}

abstract class _HistoricalAnalyticsData implements HistoricalAnalyticsData {
  const factory _HistoricalAnalyticsData(
      {required final String id,
      required final DateTime timestamp,
      required final String dataType,
      required final Map<String, dynamic> data,
      required final String location,
      required final String? greenhouseId,
      required final String? greenhouseName}) = _$HistoricalAnalyticsDataImpl;

  factory _HistoricalAnalyticsData.fromJson(Map<String, dynamic> json) =
      _$HistoricalAnalyticsDataImpl.fromJson;

  @override
  String get id;
  @override
  DateTime get timestamp;
  @override
  String get dataType; // 'weather', 'greenhouse', 'performance'
  @override
  Map<String, dynamic> get data;
  @override
  String get location;
  @override
  String? get greenhouseId;
  @override
  String? get greenhouseName;

  /// Create a copy of HistoricalAnalyticsData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$HistoricalAnalyticsDataImplCopyWith<_$HistoricalAnalyticsDataImpl>
      get copyWith => throw _privateConstructorUsedError;
}

HistoricalDataQuery _$HistoricalDataQueryFromJson(Map<String, dynamic> json) {
  return _HistoricalDataQuery.fromJson(json);
}

/// @nodoc
mixin _$HistoricalDataQuery {
  DateTime get startDate => throw _privateConstructorUsedError;
  DateTime get endDate => throw _privateConstructorUsedError;
  String get dataType => throw _privateConstructorUsedError;
  String? get location => throw _privateConstructorUsedError;
  String? get greenhouseId => throw _privateConstructorUsedError;
  String? get aggregation => throw _privateConstructorUsedError;

  /// Serializes this HistoricalDataQuery to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of HistoricalDataQuery
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $HistoricalDataQueryCopyWith<HistoricalDataQuery> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HistoricalDataQueryCopyWith<$Res> {
  factory $HistoricalDataQueryCopyWith(
          HistoricalDataQuery value, $Res Function(HistoricalDataQuery) then) =
      _$HistoricalDataQueryCopyWithImpl<$Res, HistoricalDataQuery>;
  @useResult
  $Res call(
      {DateTime startDate,
      DateTime endDate,
      String dataType,
      String? location,
      String? greenhouseId,
      String? aggregation});
}

/// @nodoc
class _$HistoricalDataQueryCopyWithImpl<$Res, $Val extends HistoricalDataQuery>
    implements $HistoricalDataQueryCopyWith<$Res> {
  _$HistoricalDataQueryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of HistoricalDataQuery
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? startDate = null,
    Object? endDate = null,
    Object? dataType = null,
    Object? location = freezed,
    Object? greenhouseId = freezed,
    Object? aggregation = freezed,
  }) {
    return _then(_value.copyWith(
      startDate: null == startDate
          ? _value.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      endDate: null == endDate
          ? _value.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      dataType: null == dataType
          ? _value.dataType
          : dataType // ignore: cast_nullable_to_non_nullable
              as String,
      location: freezed == location
          ? _value.location
          : location // ignore: cast_nullable_to_non_nullable
              as String?,
      greenhouseId: freezed == greenhouseId
          ? _value.greenhouseId
          : greenhouseId // ignore: cast_nullable_to_non_nullable
              as String?,
      aggregation: freezed == aggregation
          ? _value.aggregation
          : aggregation // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$HistoricalDataQueryImplCopyWith<$Res>
    implements $HistoricalDataQueryCopyWith<$Res> {
  factory _$$HistoricalDataQueryImplCopyWith(_$HistoricalDataQueryImpl value,
          $Res Function(_$HistoricalDataQueryImpl) then) =
      __$$HistoricalDataQueryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {DateTime startDate,
      DateTime endDate,
      String dataType,
      String? location,
      String? greenhouseId,
      String? aggregation});
}

/// @nodoc
class __$$HistoricalDataQueryImplCopyWithImpl<$Res>
    extends _$HistoricalDataQueryCopyWithImpl<$Res, _$HistoricalDataQueryImpl>
    implements _$$HistoricalDataQueryImplCopyWith<$Res> {
  __$$HistoricalDataQueryImplCopyWithImpl(_$HistoricalDataQueryImpl _value,
      $Res Function(_$HistoricalDataQueryImpl) _then)
      : super(_value, _then);

  /// Create a copy of HistoricalDataQuery
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? startDate = null,
    Object? endDate = null,
    Object? dataType = null,
    Object? location = freezed,
    Object? greenhouseId = freezed,
    Object? aggregation = freezed,
  }) {
    return _then(_$HistoricalDataQueryImpl(
      startDate: null == startDate
          ? _value.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      endDate: null == endDate
          ? _value.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      dataType: null == dataType
          ? _value.dataType
          : dataType // ignore: cast_nullable_to_non_nullable
              as String,
      location: freezed == location
          ? _value.location
          : location // ignore: cast_nullable_to_non_nullable
              as String?,
      greenhouseId: freezed == greenhouseId
          ? _value.greenhouseId
          : greenhouseId // ignore: cast_nullable_to_non_nullable
              as String?,
      aggregation: freezed == aggregation
          ? _value.aggregation
          : aggregation // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$HistoricalDataQueryImpl implements _HistoricalDataQuery {
  const _$HistoricalDataQueryImpl(
      {required this.startDate,
      required this.endDate,
      required this.dataType,
      this.location,
      this.greenhouseId,
      this.aggregation});

  factory _$HistoricalDataQueryImpl.fromJson(Map<String, dynamic> json) =>
      _$$HistoricalDataQueryImplFromJson(json);

  @override
  final DateTime startDate;
  @override
  final DateTime endDate;
  @override
  final String dataType;
  @override
  final String? location;
  @override
  final String? greenhouseId;
  @override
  final String? aggregation;

  @override
  String toString() {
    return 'HistoricalDataQuery(startDate: $startDate, endDate: $endDate, dataType: $dataType, location: $location, greenhouseId: $greenhouseId, aggregation: $aggregation)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HistoricalDataQueryImpl &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
            (identical(other.dataType, dataType) ||
                other.dataType == dataType) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.greenhouseId, greenhouseId) ||
                other.greenhouseId == greenhouseId) &&
            (identical(other.aggregation, aggregation) ||
                other.aggregation == aggregation));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, startDate, endDate, dataType,
      location, greenhouseId, aggregation);

  /// Create a copy of HistoricalDataQuery
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$HistoricalDataQueryImplCopyWith<_$HistoricalDataQueryImpl> get copyWith =>
      __$$HistoricalDataQueryImplCopyWithImpl<_$HistoricalDataQueryImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$HistoricalDataQueryImplToJson(
      this,
    );
  }
}

abstract class _HistoricalDataQuery implements HistoricalDataQuery {
  const factory _HistoricalDataQuery(
      {required final DateTime startDate,
      required final DateTime endDate,
      required final String dataType,
      final String? location,
      final String? greenhouseId,
      final String? aggregation}) = _$HistoricalDataQueryImpl;

  factory _HistoricalDataQuery.fromJson(Map<String, dynamic> json) =
      _$HistoricalDataQueryImpl.fromJson;

  @override
  DateTime get startDate;
  @override
  DateTime get endDate;
  @override
  String get dataType;
  @override
  String? get location;
  @override
  String? get greenhouseId;
  @override
  String? get aggregation;

  /// Create a copy of HistoricalDataQuery
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$HistoricalDataQueryImplCopyWith<_$HistoricalDataQueryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

HistoricalDataPoint _$HistoricalDataPointFromJson(Map<String, dynamic> json) {
  return _HistoricalDataPoint.fromJson(json);
}

/// @nodoc
mixin _$HistoricalDataPoint {
  DateTime get timestamp => throw _privateConstructorUsedError;
  double get value => throw _privateConstructorUsedError;
  String get label => throw _privateConstructorUsedError;
  String get unit => throw _privateConstructorUsedError;
  Map<String, dynamic>? get metadata => throw _privateConstructorUsedError;

  /// Serializes this HistoricalDataPoint to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of HistoricalDataPoint
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $HistoricalDataPointCopyWith<HistoricalDataPoint> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HistoricalDataPointCopyWith<$Res> {
  factory $HistoricalDataPointCopyWith(
          HistoricalDataPoint value, $Res Function(HistoricalDataPoint) then) =
      _$HistoricalDataPointCopyWithImpl<$Res, HistoricalDataPoint>;
  @useResult
  $Res call(
      {DateTime timestamp,
      double value,
      String label,
      String unit,
      Map<String, dynamic>? metadata});
}

/// @nodoc
class _$HistoricalDataPointCopyWithImpl<$Res, $Val extends HistoricalDataPoint>
    implements $HistoricalDataPointCopyWith<$Res> {
  _$HistoricalDataPointCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of HistoricalDataPoint
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? timestamp = null,
    Object? value = null,
    Object? label = null,
    Object? unit = null,
    Object? metadata = freezed,
  }) {
    return _then(_value.copyWith(
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      value: null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as double,
      label: null == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as String,
      unit: null == unit
          ? _value.unit
          : unit // ignore: cast_nullable_to_non_nullable
              as String,
      metadata: freezed == metadata
          ? _value.metadata
          : metadata // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$HistoricalDataPointImplCopyWith<$Res>
    implements $HistoricalDataPointCopyWith<$Res> {
  factory _$$HistoricalDataPointImplCopyWith(_$HistoricalDataPointImpl value,
          $Res Function(_$HistoricalDataPointImpl) then) =
      __$$HistoricalDataPointImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {DateTime timestamp,
      double value,
      String label,
      String unit,
      Map<String, dynamic>? metadata});
}

/// @nodoc
class __$$HistoricalDataPointImplCopyWithImpl<$Res>
    extends _$HistoricalDataPointCopyWithImpl<$Res, _$HistoricalDataPointImpl>
    implements _$$HistoricalDataPointImplCopyWith<$Res> {
  __$$HistoricalDataPointImplCopyWithImpl(_$HistoricalDataPointImpl _value,
      $Res Function(_$HistoricalDataPointImpl) _then)
      : super(_value, _then);

  /// Create a copy of HistoricalDataPoint
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? timestamp = null,
    Object? value = null,
    Object? label = null,
    Object? unit = null,
    Object? metadata = freezed,
  }) {
    return _then(_$HistoricalDataPointImpl(
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      value: null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as double,
      label: null == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as String,
      unit: null == unit
          ? _value.unit
          : unit // ignore: cast_nullable_to_non_nullable
              as String,
      metadata: freezed == metadata
          ? _value._metadata
          : metadata // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$HistoricalDataPointImpl implements _HistoricalDataPoint {
  const _$HistoricalDataPointImpl(
      {required this.timestamp,
      required this.value,
      required this.label,
      required this.unit,
      final Map<String, dynamic>? metadata})
      : _metadata = metadata;

  factory _$HistoricalDataPointImpl.fromJson(Map<String, dynamic> json) =>
      _$$HistoricalDataPointImplFromJson(json);

  @override
  final DateTime timestamp;
  @override
  final double value;
  @override
  final String label;
  @override
  final String unit;
  final Map<String, dynamic>? _metadata;
  @override
  Map<String, dynamic>? get metadata {
    final value = _metadata;
    if (value == null) return null;
    if (_metadata is EqualUnmodifiableMapView) return _metadata;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  String toString() {
    return 'HistoricalDataPoint(timestamp: $timestamp, value: $value, label: $label, unit: $unit, metadata: $metadata)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HistoricalDataPointImpl &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.value, value) || other.value == value) &&
            (identical(other.label, label) || other.label == label) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            const DeepCollectionEquality().equals(other._metadata, _metadata));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, timestamp, value, label, unit,
      const DeepCollectionEquality().hash(_metadata));

  /// Create a copy of HistoricalDataPoint
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$HistoricalDataPointImplCopyWith<_$HistoricalDataPointImpl> get copyWith =>
      __$$HistoricalDataPointImplCopyWithImpl<_$HistoricalDataPointImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$HistoricalDataPointImplToJson(
      this,
    );
  }
}

abstract class _HistoricalDataPoint implements HistoricalDataPoint {
  const factory _HistoricalDataPoint(
      {required final DateTime timestamp,
      required final double value,
      required final String label,
      required final String unit,
      final Map<String, dynamic>? metadata}) = _$HistoricalDataPointImpl;

  factory _HistoricalDataPoint.fromJson(Map<String, dynamic> json) =
      _$HistoricalDataPointImpl.fromJson;

  @override
  DateTime get timestamp;
  @override
  double get value;
  @override
  String get label;
  @override
  String get unit;
  @override
  Map<String, dynamic>? get metadata;

  /// Create a copy of HistoricalDataPoint
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$HistoricalDataPointImplCopyWith<_$HistoricalDataPointImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

HistoricalDataSeries _$HistoricalDataSeriesFromJson(Map<String, dynamic> json) {
  return _HistoricalDataSeries.fromJson(json);
}

/// @nodoc
mixin _$HistoricalDataSeries {
  String get name => throw _privateConstructorUsedError;
  String get type =>
      throw _privateConstructorUsedError; // 'temperature', 'humidity', 'energy', etc.
  List<HistoricalDataPoint> get dataPoints =>
      throw _privateConstructorUsedError;
  String get unit => throw _privateConstructorUsedError;
  String get color => throw _privateConstructorUsedError;
  Map<String, dynamic>? get metadata => throw _privateConstructorUsedError;

  /// Serializes this HistoricalDataSeries to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of HistoricalDataSeries
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $HistoricalDataSeriesCopyWith<HistoricalDataSeries> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HistoricalDataSeriesCopyWith<$Res> {
  factory $HistoricalDataSeriesCopyWith(HistoricalDataSeries value,
          $Res Function(HistoricalDataSeries) then) =
      _$HistoricalDataSeriesCopyWithImpl<$Res, HistoricalDataSeries>;
  @useResult
  $Res call(
      {String name,
      String type,
      List<HistoricalDataPoint> dataPoints,
      String unit,
      String color,
      Map<String, dynamic>? metadata});
}

/// @nodoc
class _$HistoricalDataSeriesCopyWithImpl<$Res,
        $Val extends HistoricalDataSeries>
    implements $HistoricalDataSeriesCopyWith<$Res> {
  _$HistoricalDataSeriesCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of HistoricalDataSeries
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? type = null,
    Object? dataPoints = null,
    Object? unit = null,
    Object? color = null,
    Object? metadata = freezed,
  }) {
    return _then(_value.copyWith(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      dataPoints: null == dataPoints
          ? _value.dataPoints
          : dataPoints // ignore: cast_nullable_to_non_nullable
              as List<HistoricalDataPoint>,
      unit: null == unit
          ? _value.unit
          : unit // ignore: cast_nullable_to_non_nullable
              as String,
      color: null == color
          ? _value.color
          : color // ignore: cast_nullable_to_non_nullable
              as String,
      metadata: freezed == metadata
          ? _value.metadata
          : metadata // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$HistoricalDataSeriesImplCopyWith<$Res>
    implements $HistoricalDataSeriesCopyWith<$Res> {
  factory _$$HistoricalDataSeriesImplCopyWith(_$HistoricalDataSeriesImpl value,
          $Res Function(_$HistoricalDataSeriesImpl) then) =
      __$$HistoricalDataSeriesImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String name,
      String type,
      List<HistoricalDataPoint> dataPoints,
      String unit,
      String color,
      Map<String, dynamic>? metadata});
}

/// @nodoc
class __$$HistoricalDataSeriesImplCopyWithImpl<$Res>
    extends _$HistoricalDataSeriesCopyWithImpl<$Res, _$HistoricalDataSeriesImpl>
    implements _$$HistoricalDataSeriesImplCopyWith<$Res> {
  __$$HistoricalDataSeriesImplCopyWithImpl(_$HistoricalDataSeriesImpl _value,
      $Res Function(_$HistoricalDataSeriesImpl) _then)
      : super(_value, _then);

  /// Create a copy of HistoricalDataSeries
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? type = null,
    Object? dataPoints = null,
    Object? unit = null,
    Object? color = null,
    Object? metadata = freezed,
  }) {
    return _then(_$HistoricalDataSeriesImpl(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      dataPoints: null == dataPoints
          ? _value._dataPoints
          : dataPoints // ignore: cast_nullable_to_non_nullable
              as List<HistoricalDataPoint>,
      unit: null == unit
          ? _value.unit
          : unit // ignore: cast_nullable_to_non_nullable
              as String,
      color: null == color
          ? _value.color
          : color // ignore: cast_nullable_to_non_nullable
              as String,
      metadata: freezed == metadata
          ? _value._metadata
          : metadata // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$HistoricalDataSeriesImpl implements _HistoricalDataSeries {
  const _$HistoricalDataSeriesImpl(
      {required this.name,
      required this.type,
      required final List<HistoricalDataPoint> dataPoints,
      required this.unit,
      required this.color,
      final Map<String, dynamic>? metadata})
      : _dataPoints = dataPoints,
        _metadata = metadata;

  factory _$HistoricalDataSeriesImpl.fromJson(Map<String, dynamic> json) =>
      _$$HistoricalDataSeriesImplFromJson(json);

  @override
  final String name;
  @override
  final String type;
// 'temperature', 'humidity', 'energy', etc.
  final List<HistoricalDataPoint> _dataPoints;
// 'temperature', 'humidity', 'energy', etc.
  @override
  List<HistoricalDataPoint> get dataPoints {
    if (_dataPoints is EqualUnmodifiableListView) return _dataPoints;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_dataPoints);
  }

  @override
  final String unit;
  @override
  final String color;
  final Map<String, dynamic>? _metadata;
  @override
  Map<String, dynamic>? get metadata {
    final value = _metadata;
    if (value == null) return null;
    if (_metadata is EqualUnmodifiableMapView) return _metadata;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  String toString() {
    return 'HistoricalDataSeries(name: $name, type: $type, dataPoints: $dataPoints, unit: $unit, color: $color, metadata: $metadata)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HistoricalDataSeriesImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.type, type) || other.type == type) &&
            const DeepCollectionEquality()
                .equals(other._dataPoints, _dataPoints) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.color, color) || other.color == color) &&
            const DeepCollectionEquality().equals(other._metadata, _metadata));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      name,
      type,
      const DeepCollectionEquality().hash(_dataPoints),
      unit,
      color,
      const DeepCollectionEquality().hash(_metadata));

  /// Create a copy of HistoricalDataSeries
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$HistoricalDataSeriesImplCopyWith<_$HistoricalDataSeriesImpl>
      get copyWith =>
          __$$HistoricalDataSeriesImplCopyWithImpl<_$HistoricalDataSeriesImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$HistoricalDataSeriesImplToJson(
      this,
    );
  }
}

abstract class _HistoricalDataSeries implements HistoricalDataSeries {
  const factory _HistoricalDataSeries(
      {required final String name,
      required final String type,
      required final List<HistoricalDataPoint> dataPoints,
      required final String unit,
      required final String color,
      final Map<String, dynamic>? metadata}) = _$HistoricalDataSeriesImpl;

  factory _HistoricalDataSeries.fromJson(Map<String, dynamic> json) =
      _$HistoricalDataSeriesImpl.fromJson;

  @override
  String get name;
  @override
  String get type; // 'temperature', 'humidity', 'energy', etc.
  @override
  List<HistoricalDataPoint> get dataPoints;
  @override
  String get unit;
  @override
  String get color;
  @override
  Map<String, dynamic>? get metadata;

  /// Create a copy of HistoricalDataSeries
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$HistoricalDataSeriesImplCopyWith<_$HistoricalDataSeriesImpl>
      get copyWith => throw _privateConstructorUsedError;
}

HistoricalDataSummary _$HistoricalDataSummaryFromJson(
    Map<String, dynamic> json) {
  return _HistoricalDataSummary.fromJson(json);
}

/// @nodoc
mixin _$HistoricalDataSummary {
  String get dataType => throw _privateConstructorUsedError;
  DateTime get startDate => throw _privateConstructorUsedError;
  DateTime get endDate => throw _privateConstructorUsedError;
  int get totalRecords => throw _privateConstructorUsedError;
  double get averageValue => throw _privateConstructorUsedError;
  double get minValue => throw _privateConstructorUsedError;
  double get maxValue => throw _privateConstructorUsedError;
  double get standardDeviation => throw _privateConstructorUsedError;
  Map<String, double> get percentiles => throw _privateConstructorUsedError;
  List<HistoricalDataPoint> get trendData => throw _privateConstructorUsedError;

  /// Serializes this HistoricalDataSummary to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of HistoricalDataSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $HistoricalDataSummaryCopyWith<HistoricalDataSummary> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HistoricalDataSummaryCopyWith<$Res> {
  factory $HistoricalDataSummaryCopyWith(HistoricalDataSummary value,
          $Res Function(HistoricalDataSummary) then) =
      _$HistoricalDataSummaryCopyWithImpl<$Res, HistoricalDataSummary>;
  @useResult
  $Res call(
      {String dataType,
      DateTime startDate,
      DateTime endDate,
      int totalRecords,
      double averageValue,
      double minValue,
      double maxValue,
      double standardDeviation,
      Map<String, double> percentiles,
      List<HistoricalDataPoint> trendData});
}

/// @nodoc
class _$HistoricalDataSummaryCopyWithImpl<$Res,
        $Val extends HistoricalDataSummary>
    implements $HistoricalDataSummaryCopyWith<$Res> {
  _$HistoricalDataSummaryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of HistoricalDataSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dataType = null,
    Object? startDate = null,
    Object? endDate = null,
    Object? totalRecords = null,
    Object? averageValue = null,
    Object? minValue = null,
    Object? maxValue = null,
    Object? standardDeviation = null,
    Object? percentiles = null,
    Object? trendData = null,
  }) {
    return _then(_value.copyWith(
      dataType: null == dataType
          ? _value.dataType
          : dataType // ignore: cast_nullable_to_non_nullable
              as String,
      startDate: null == startDate
          ? _value.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      endDate: null == endDate
          ? _value.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      totalRecords: null == totalRecords
          ? _value.totalRecords
          : totalRecords // ignore: cast_nullable_to_non_nullable
              as int,
      averageValue: null == averageValue
          ? _value.averageValue
          : averageValue // ignore: cast_nullable_to_non_nullable
              as double,
      minValue: null == minValue
          ? _value.minValue
          : minValue // ignore: cast_nullable_to_non_nullable
              as double,
      maxValue: null == maxValue
          ? _value.maxValue
          : maxValue // ignore: cast_nullable_to_non_nullable
              as double,
      standardDeviation: null == standardDeviation
          ? _value.standardDeviation
          : standardDeviation // ignore: cast_nullable_to_non_nullable
              as double,
      percentiles: null == percentiles
          ? _value.percentiles
          : percentiles // ignore: cast_nullable_to_non_nullable
              as Map<String, double>,
      trendData: null == trendData
          ? _value.trendData
          : trendData // ignore: cast_nullable_to_non_nullable
              as List<HistoricalDataPoint>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$HistoricalDataSummaryImplCopyWith<$Res>
    implements $HistoricalDataSummaryCopyWith<$Res> {
  factory _$$HistoricalDataSummaryImplCopyWith(
          _$HistoricalDataSummaryImpl value,
          $Res Function(_$HistoricalDataSummaryImpl) then) =
      __$$HistoricalDataSummaryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String dataType,
      DateTime startDate,
      DateTime endDate,
      int totalRecords,
      double averageValue,
      double minValue,
      double maxValue,
      double standardDeviation,
      Map<String, double> percentiles,
      List<HistoricalDataPoint> trendData});
}

/// @nodoc
class __$$HistoricalDataSummaryImplCopyWithImpl<$Res>
    extends _$HistoricalDataSummaryCopyWithImpl<$Res,
        _$HistoricalDataSummaryImpl>
    implements _$$HistoricalDataSummaryImplCopyWith<$Res> {
  __$$HistoricalDataSummaryImplCopyWithImpl(_$HistoricalDataSummaryImpl _value,
      $Res Function(_$HistoricalDataSummaryImpl) _then)
      : super(_value, _then);

  /// Create a copy of HistoricalDataSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dataType = null,
    Object? startDate = null,
    Object? endDate = null,
    Object? totalRecords = null,
    Object? averageValue = null,
    Object? minValue = null,
    Object? maxValue = null,
    Object? standardDeviation = null,
    Object? percentiles = null,
    Object? trendData = null,
  }) {
    return _then(_$HistoricalDataSummaryImpl(
      dataType: null == dataType
          ? _value.dataType
          : dataType // ignore: cast_nullable_to_non_nullable
              as String,
      startDate: null == startDate
          ? _value.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      endDate: null == endDate
          ? _value.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      totalRecords: null == totalRecords
          ? _value.totalRecords
          : totalRecords // ignore: cast_nullable_to_non_nullable
              as int,
      averageValue: null == averageValue
          ? _value.averageValue
          : averageValue // ignore: cast_nullable_to_non_nullable
              as double,
      minValue: null == minValue
          ? _value.minValue
          : minValue // ignore: cast_nullable_to_non_nullable
              as double,
      maxValue: null == maxValue
          ? _value.maxValue
          : maxValue // ignore: cast_nullable_to_non_nullable
              as double,
      standardDeviation: null == standardDeviation
          ? _value.standardDeviation
          : standardDeviation // ignore: cast_nullable_to_non_nullable
              as double,
      percentiles: null == percentiles
          ? _value._percentiles
          : percentiles // ignore: cast_nullable_to_non_nullable
              as Map<String, double>,
      trendData: null == trendData
          ? _value._trendData
          : trendData // ignore: cast_nullable_to_non_nullable
              as List<HistoricalDataPoint>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$HistoricalDataSummaryImpl implements _HistoricalDataSummary {
  const _$HistoricalDataSummaryImpl(
      {required this.dataType,
      required this.startDate,
      required this.endDate,
      required this.totalRecords,
      required this.averageValue,
      required this.minValue,
      required this.maxValue,
      required this.standardDeviation,
      required final Map<String, double> percentiles,
      required final List<HistoricalDataPoint> trendData})
      : _percentiles = percentiles,
        _trendData = trendData;

  factory _$HistoricalDataSummaryImpl.fromJson(Map<String, dynamic> json) =>
      _$$HistoricalDataSummaryImplFromJson(json);

  @override
  final String dataType;
  @override
  final DateTime startDate;
  @override
  final DateTime endDate;
  @override
  final int totalRecords;
  @override
  final double averageValue;
  @override
  final double minValue;
  @override
  final double maxValue;
  @override
  final double standardDeviation;
  final Map<String, double> _percentiles;
  @override
  Map<String, double> get percentiles {
    if (_percentiles is EqualUnmodifiableMapView) return _percentiles;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_percentiles);
  }

  final List<HistoricalDataPoint> _trendData;
  @override
  List<HistoricalDataPoint> get trendData {
    if (_trendData is EqualUnmodifiableListView) return _trendData;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_trendData);
  }

  @override
  String toString() {
    return 'HistoricalDataSummary(dataType: $dataType, startDate: $startDate, endDate: $endDate, totalRecords: $totalRecords, averageValue: $averageValue, minValue: $minValue, maxValue: $maxValue, standardDeviation: $standardDeviation, percentiles: $percentiles, trendData: $trendData)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HistoricalDataSummaryImpl &&
            (identical(other.dataType, dataType) ||
                other.dataType == dataType) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
            (identical(other.totalRecords, totalRecords) ||
                other.totalRecords == totalRecords) &&
            (identical(other.averageValue, averageValue) ||
                other.averageValue == averageValue) &&
            (identical(other.minValue, minValue) ||
                other.minValue == minValue) &&
            (identical(other.maxValue, maxValue) ||
                other.maxValue == maxValue) &&
            (identical(other.standardDeviation, standardDeviation) ||
                other.standardDeviation == standardDeviation) &&
            const DeepCollectionEquality()
                .equals(other._percentiles, _percentiles) &&
            const DeepCollectionEquality()
                .equals(other._trendData, _trendData));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      dataType,
      startDate,
      endDate,
      totalRecords,
      averageValue,
      minValue,
      maxValue,
      standardDeviation,
      const DeepCollectionEquality().hash(_percentiles),
      const DeepCollectionEquality().hash(_trendData));

  /// Create a copy of HistoricalDataSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$HistoricalDataSummaryImplCopyWith<_$HistoricalDataSummaryImpl>
      get copyWith => __$$HistoricalDataSummaryImplCopyWithImpl<
          _$HistoricalDataSummaryImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$HistoricalDataSummaryImplToJson(
      this,
    );
  }
}

abstract class _HistoricalDataSummary implements HistoricalDataSummary {
  const factory _HistoricalDataSummary(
          {required final String dataType,
          required final DateTime startDate,
          required final DateTime endDate,
          required final int totalRecords,
          required final double averageValue,
          required final double minValue,
          required final double maxValue,
          required final double standardDeviation,
          required final Map<String, double> percentiles,
          required final List<HistoricalDataPoint> trendData}) =
      _$HistoricalDataSummaryImpl;

  factory _HistoricalDataSummary.fromJson(Map<String, dynamic> json) =
      _$HistoricalDataSummaryImpl.fromJson;

  @override
  String get dataType;
  @override
  DateTime get startDate;
  @override
  DateTime get endDate;
  @override
  int get totalRecords;
  @override
  double get averageValue;
  @override
  double get minValue;
  @override
  double get maxValue;
  @override
  double get standardDeviation;
  @override
  Map<String, double> get percentiles;
  @override
  List<HistoricalDataPoint> get trendData;

  /// Create a copy of HistoricalDataSummary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$HistoricalDataSummaryImplCopyWith<_$HistoricalDataSummaryImpl>
      get copyWith => throw _privateConstructorUsedError;
}
