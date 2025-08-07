// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'analytics_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

AnalyticsData _$AnalyticsDataFromJson(Map<String, dynamic> json) {
  return _AnalyticsData.fromJson(json);
}

/// @nodoc
mixin _$AnalyticsData {
  String get id => throw _privateConstructorUsedError;
  DateTime get timestamp => throw _privateConstructorUsedError;
  String get greenhouseId => throw _privateConstructorUsedError;
  String get greenhouseName => throw _privateConstructorUsedError;
  double get temperature => throw _privateConstructorUsedError;
  double get humidity => throw _privateConstructorUsedError;
  double get lightLevel => throw _privateConstructorUsedError;
  double get soilMoisture => throw _privateConstructorUsedError;
  double? get ph => throw _privateConstructorUsedError;
  double? get co2 => throw _privateConstructorUsedError;
  double get energyConsumption => throw _privateConstructorUsedError;
  double get waterUsage => throw _privateConstructorUsedError;
  double get yield => throw _privateConstructorUsedError;
  List<SensorReading> get sensorReadings => throw _privateConstructorUsedError;

  /// Serializes this AnalyticsData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AnalyticsData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AnalyticsDataCopyWith<AnalyticsData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AnalyticsDataCopyWith<$Res> {
  factory $AnalyticsDataCopyWith(
          AnalyticsData value, $Res Function(AnalyticsData) then) =
      _$AnalyticsDataCopyWithImpl<$Res, AnalyticsData>;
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
      double? ph,
      double? co2,
      double energyConsumption,
      double waterUsage,
      double yield,
      List<SensorReading> sensorReadings});
}

/// @nodoc
class _$AnalyticsDataCopyWithImpl<$Res, $Val extends AnalyticsData>
    implements $AnalyticsDataCopyWith<$Res> {
  _$AnalyticsDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AnalyticsData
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
    Object? ph = freezed,
    Object? co2 = freezed,
    Object? energyConsumption = null,
    Object? waterUsage = null,
    Object? yield = null,
    Object? sensorReadings = null,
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
      ph: freezed == ph
          ? _value.ph
          : ph // ignore: cast_nullable_to_non_nullable
              as double?,
      co2: freezed == co2
          ? _value.co2
          : co2 // ignore: cast_nullable_to_non_nullable
              as double?,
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
              as List<SensorReading>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AnalyticsDataImplCopyWith<$Res>
    implements $AnalyticsDataCopyWith<$Res> {
  factory _$$AnalyticsDataImplCopyWith(
          _$AnalyticsDataImpl value, $Res Function(_$AnalyticsDataImpl) then) =
      __$$AnalyticsDataImplCopyWithImpl<$Res>;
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
      double? ph,
      double? co2,
      double energyConsumption,
      double waterUsage,
      double yield,
      List<SensorReading> sensorReadings});
}

/// @nodoc
class __$$AnalyticsDataImplCopyWithImpl<$Res>
    extends _$AnalyticsDataCopyWithImpl<$Res, _$AnalyticsDataImpl>
    implements _$$AnalyticsDataImplCopyWith<$Res> {
  __$$AnalyticsDataImplCopyWithImpl(
      _$AnalyticsDataImpl _value, $Res Function(_$AnalyticsDataImpl) _then)
      : super(_value, _then);

  /// Create a copy of AnalyticsData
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
    Object? ph = freezed,
    Object? co2 = freezed,
    Object? energyConsumption = null,
    Object? waterUsage = null,
    Object? yield = null,
    Object? sensorReadings = null,
  }) {
    return _then(_$AnalyticsDataImpl(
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
      ph: freezed == ph
          ? _value.ph
          : ph // ignore: cast_nullable_to_non_nullable
              as double?,
      co2: freezed == co2
          ? _value.co2
          : co2 // ignore: cast_nullable_to_non_nullable
              as double?,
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
              as List<SensorReading>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AnalyticsDataImpl implements _AnalyticsData {
  const _$AnalyticsDataImpl(
      {required this.id,
      required this.timestamp,
      required this.greenhouseId,
      required this.greenhouseName,
      required this.temperature,
      required this.humidity,
      required this.lightLevel,
      required this.soilMoisture,
      this.ph,
      this.co2,
      required this.energyConsumption,
      required this.waterUsage,
      required this.yield,
      required final List<SensorReading> sensorReadings})
      : _sensorReadings = sensorReadings;

  factory _$AnalyticsDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$AnalyticsDataImplFromJson(json);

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
  final double? ph;
  @override
  final double? co2;
  @override
  final double energyConsumption;
  @override
  final double waterUsage;
  @override
  final double yield;
  final List<SensorReading> _sensorReadings;
  @override
  List<SensorReading> get sensorReadings {
    if (_sensorReadings is EqualUnmodifiableListView) return _sensorReadings;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_sensorReadings);
  }

  @override
  String toString() {
    return 'AnalyticsData(id: $id, timestamp: $timestamp, greenhouseId: $greenhouseId, greenhouseName: $greenhouseName, temperature: $temperature, humidity: $humidity, lightLevel: $lightLevel, soilMoisture: $soilMoisture, ph: $ph, co2: $co2, energyConsumption: $energyConsumption, waterUsage: $waterUsage, yield: $yield, sensorReadings: $sensorReadings)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AnalyticsDataImpl &&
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
                .equals(other._sensorReadings, _sensorReadings));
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
      const DeepCollectionEquality().hash(_sensorReadings));

  /// Create a copy of AnalyticsData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AnalyticsDataImplCopyWith<_$AnalyticsDataImpl> get copyWith =>
      __$$AnalyticsDataImplCopyWithImpl<_$AnalyticsDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AnalyticsDataImplToJson(
      this,
    );
  }
}

abstract class _AnalyticsData implements AnalyticsData {
  const factory _AnalyticsData(
      {required final String id,
      required final DateTime timestamp,
      required final String greenhouseId,
      required final String greenhouseName,
      required final double temperature,
      required final double humidity,
      required final double lightLevel,
      required final double soilMoisture,
      final double? ph,
      final double? co2,
      required final double energyConsumption,
      required final double waterUsage,
      required final double yield,
      required final List<SensorReading> sensorReadings}) = _$AnalyticsDataImpl;

  factory _AnalyticsData.fromJson(Map<String, dynamic> json) =
      _$AnalyticsDataImpl.fromJson;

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
  double? get ph;
  @override
  double? get co2;
  @override
  double get energyConsumption;
  @override
  double get waterUsage;
  @override
  double get yield;
  @override
  List<SensorReading> get sensorReadings;

  /// Create a copy of AnalyticsData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AnalyticsDataImplCopyWith<_$AnalyticsDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SensorReading _$SensorReadingFromJson(Map<String, dynamic> json) {
  return _SensorReading.fromJson(json);
}

/// @nodoc
mixin _$SensorReading {
  String get sensorId => throw _privateConstructorUsedError;
  String get sensorName => throw _privateConstructorUsedError;
  SensorType get type => throw _privateConstructorUsedError;
  double get value => throw _privateConstructorUsedError;
  String get unit => throw _privateConstructorUsedError;
  DateTime get timestamp => throw _privateConstructorUsedError;

  /// Serializes this SensorReading to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SensorReading
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SensorReadingCopyWith<SensorReading> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SensorReadingCopyWith<$Res> {
  factory $SensorReadingCopyWith(
          SensorReading value, $Res Function(SensorReading) then) =
      _$SensorReadingCopyWithImpl<$Res, SensorReading>;
  @useResult
  $Res call(
      {String sensorId,
      String sensorName,
      SensorType type,
      double value,
      String unit,
      DateTime timestamp});
}

/// @nodoc
class _$SensorReadingCopyWithImpl<$Res, $Val extends SensorReading>
    implements $SensorReadingCopyWith<$Res> {
  _$SensorReadingCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SensorReading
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
              as SensorType,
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
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SensorReadingImplCopyWith<$Res>
    implements $SensorReadingCopyWith<$Res> {
  factory _$$SensorReadingImplCopyWith(
          _$SensorReadingImpl value, $Res Function(_$SensorReadingImpl) then) =
      __$$SensorReadingImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String sensorId,
      String sensorName,
      SensorType type,
      double value,
      String unit,
      DateTime timestamp});
}

/// @nodoc
class __$$SensorReadingImplCopyWithImpl<$Res>
    extends _$SensorReadingCopyWithImpl<$Res, _$SensorReadingImpl>
    implements _$$SensorReadingImplCopyWith<$Res> {
  __$$SensorReadingImplCopyWithImpl(
      _$SensorReadingImpl _value, $Res Function(_$SensorReadingImpl) _then)
      : super(_value, _then);

  /// Create a copy of SensorReading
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
  }) {
    return _then(_$SensorReadingImpl(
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
              as SensorType,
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
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SensorReadingImpl implements _SensorReading {
  const _$SensorReadingImpl(
      {required this.sensorId,
      required this.sensorName,
      required this.type,
      required this.value,
      required this.unit,
      required this.timestamp});

  factory _$SensorReadingImpl.fromJson(Map<String, dynamic> json) =>
      _$$SensorReadingImplFromJson(json);

  @override
  final String sensorId;
  @override
  final String sensorName;
  @override
  final SensorType type;
  @override
  final double value;
  @override
  final String unit;
  @override
  final DateTime timestamp;

  @override
  String toString() {
    return 'SensorReading(sensorId: $sensorId, sensorName: $sensorName, type: $type, value: $value, unit: $unit, timestamp: $timestamp)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SensorReadingImpl &&
            (identical(other.sensorId, sensorId) ||
                other.sensorId == sensorId) &&
            (identical(other.sensorName, sensorName) ||
                other.sensorName == sensorName) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.value, value) || other.value == value) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, sensorId, sensorName, type, value, unit, timestamp);

  /// Create a copy of SensorReading
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SensorReadingImplCopyWith<_$SensorReadingImpl> get copyWith =>
      __$$SensorReadingImplCopyWithImpl<_$SensorReadingImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SensorReadingImplToJson(
      this,
    );
  }
}

abstract class _SensorReading implements SensorReading {
  const factory _SensorReading(
      {required final String sensorId,
      required final String sensorName,
      required final SensorType type,
      required final double value,
      required final String unit,
      required final DateTime timestamp}) = _$SensorReadingImpl;

  factory _SensorReading.fromJson(Map<String, dynamic> json) =
      _$SensorReadingImpl.fromJson;

  @override
  String get sensorId;
  @override
  String get sensorName;
  @override
  SensorType get type;
  @override
  double get value;
  @override
  String get unit;
  @override
  DateTime get timestamp;

  /// Create a copy of SensorReading
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SensorReadingImplCopyWith<_$SensorReadingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PerformanceMetrics _$PerformanceMetricsFromJson(Map<String, dynamic> json) {
  return _PerformanceMetrics.fromJson(json);
}

/// @nodoc
mixin _$PerformanceMetrics {
  String get greenhouseId => throw _privateConstructorUsedError;
  String get greenhouseName => throw _privateConstructorUsedError;
  double get efficiencyScore => throw _privateConstructorUsedError;
  double get energyEfficiency => throw _privateConstructorUsedError;
  double get waterEfficiency => throw _privateConstructorUsedError;
  double get yieldEfficiency => throw _privateConstructorUsedError;
  double get uptimePercentage => throw _privateConstructorUsedError;
  int get totalSensors => throw _privateConstructorUsedError;
  int get activeSensors => throw _privateConstructorUsedError;
  DateTime get lastCalculated => throw _privateConstructorUsedError;
  List<MetricTrend> get trends => throw _privateConstructorUsedError;

  /// Serializes this PerformanceMetrics to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PerformanceMetrics
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PerformanceMetricsCopyWith<PerformanceMetrics> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PerformanceMetricsCopyWith<$Res> {
  factory $PerformanceMetricsCopyWith(
          PerformanceMetrics value, $Res Function(PerformanceMetrics) then) =
      _$PerformanceMetricsCopyWithImpl<$Res, PerformanceMetrics>;
  @useResult
  $Res call(
      {String greenhouseId,
      String greenhouseName,
      double efficiencyScore,
      double energyEfficiency,
      double waterEfficiency,
      double yieldEfficiency,
      double uptimePercentage,
      int totalSensors,
      int activeSensors,
      DateTime lastCalculated,
      List<MetricTrend> trends});
}

/// @nodoc
class _$PerformanceMetricsCopyWithImpl<$Res, $Val extends PerformanceMetrics>
    implements $PerformanceMetricsCopyWith<$Res> {
  _$PerformanceMetricsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PerformanceMetrics
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? greenhouseId = null,
    Object? greenhouseName = null,
    Object? efficiencyScore = null,
    Object? energyEfficiency = null,
    Object? waterEfficiency = null,
    Object? yieldEfficiency = null,
    Object? uptimePercentage = null,
    Object? totalSensors = null,
    Object? activeSensors = null,
    Object? lastCalculated = null,
    Object? trends = null,
  }) {
    return _then(_value.copyWith(
      greenhouseId: null == greenhouseId
          ? _value.greenhouseId
          : greenhouseId // ignore: cast_nullable_to_non_nullable
              as String,
      greenhouseName: null == greenhouseName
          ? _value.greenhouseName
          : greenhouseName // ignore: cast_nullable_to_non_nullable
              as String,
      efficiencyScore: null == efficiencyScore
          ? _value.efficiencyScore
          : efficiencyScore // ignore: cast_nullable_to_non_nullable
              as double,
      energyEfficiency: null == energyEfficiency
          ? _value.energyEfficiency
          : energyEfficiency // ignore: cast_nullable_to_non_nullable
              as double,
      waterEfficiency: null == waterEfficiency
          ? _value.waterEfficiency
          : waterEfficiency // ignore: cast_nullable_to_non_nullable
              as double,
      yieldEfficiency: null == yieldEfficiency
          ? _value.yieldEfficiency
          : yieldEfficiency // ignore: cast_nullable_to_non_nullable
              as double,
      uptimePercentage: null == uptimePercentage
          ? _value.uptimePercentage
          : uptimePercentage // ignore: cast_nullable_to_non_nullable
              as double,
      totalSensors: null == totalSensors
          ? _value.totalSensors
          : totalSensors // ignore: cast_nullable_to_non_nullable
              as int,
      activeSensors: null == activeSensors
          ? _value.activeSensors
          : activeSensors // ignore: cast_nullable_to_non_nullable
              as int,
      lastCalculated: null == lastCalculated
          ? _value.lastCalculated
          : lastCalculated // ignore: cast_nullable_to_non_nullable
              as DateTime,
      trends: null == trends
          ? _value.trends
          : trends // ignore: cast_nullable_to_non_nullable
              as List<MetricTrend>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PerformanceMetricsImplCopyWith<$Res>
    implements $PerformanceMetricsCopyWith<$Res> {
  factory _$$PerformanceMetricsImplCopyWith(_$PerformanceMetricsImpl value,
          $Res Function(_$PerformanceMetricsImpl) then) =
      __$$PerformanceMetricsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String greenhouseId,
      String greenhouseName,
      double efficiencyScore,
      double energyEfficiency,
      double waterEfficiency,
      double yieldEfficiency,
      double uptimePercentage,
      int totalSensors,
      int activeSensors,
      DateTime lastCalculated,
      List<MetricTrend> trends});
}

/// @nodoc
class __$$PerformanceMetricsImplCopyWithImpl<$Res>
    extends _$PerformanceMetricsCopyWithImpl<$Res, _$PerformanceMetricsImpl>
    implements _$$PerformanceMetricsImplCopyWith<$Res> {
  __$$PerformanceMetricsImplCopyWithImpl(_$PerformanceMetricsImpl _value,
      $Res Function(_$PerformanceMetricsImpl) _then)
      : super(_value, _then);

  /// Create a copy of PerformanceMetrics
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? greenhouseId = null,
    Object? greenhouseName = null,
    Object? efficiencyScore = null,
    Object? energyEfficiency = null,
    Object? waterEfficiency = null,
    Object? yieldEfficiency = null,
    Object? uptimePercentage = null,
    Object? totalSensors = null,
    Object? activeSensors = null,
    Object? lastCalculated = null,
    Object? trends = null,
  }) {
    return _then(_$PerformanceMetricsImpl(
      greenhouseId: null == greenhouseId
          ? _value.greenhouseId
          : greenhouseId // ignore: cast_nullable_to_non_nullable
              as String,
      greenhouseName: null == greenhouseName
          ? _value.greenhouseName
          : greenhouseName // ignore: cast_nullable_to_non_nullable
              as String,
      efficiencyScore: null == efficiencyScore
          ? _value.efficiencyScore
          : efficiencyScore // ignore: cast_nullable_to_non_nullable
              as double,
      energyEfficiency: null == energyEfficiency
          ? _value.energyEfficiency
          : energyEfficiency // ignore: cast_nullable_to_non_nullable
              as double,
      waterEfficiency: null == waterEfficiency
          ? _value.waterEfficiency
          : waterEfficiency // ignore: cast_nullable_to_non_nullable
              as double,
      yieldEfficiency: null == yieldEfficiency
          ? _value.yieldEfficiency
          : yieldEfficiency // ignore: cast_nullable_to_non_nullable
              as double,
      uptimePercentage: null == uptimePercentage
          ? _value.uptimePercentage
          : uptimePercentage // ignore: cast_nullable_to_non_nullable
              as double,
      totalSensors: null == totalSensors
          ? _value.totalSensors
          : totalSensors // ignore: cast_nullable_to_non_nullable
              as int,
      activeSensors: null == activeSensors
          ? _value.activeSensors
          : activeSensors // ignore: cast_nullable_to_non_nullable
              as int,
      lastCalculated: null == lastCalculated
          ? _value.lastCalculated
          : lastCalculated // ignore: cast_nullable_to_non_nullable
              as DateTime,
      trends: null == trends
          ? _value._trends
          : trends // ignore: cast_nullable_to_non_nullable
              as List<MetricTrend>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PerformanceMetricsImpl implements _PerformanceMetrics {
  const _$PerformanceMetricsImpl(
      {required this.greenhouseId,
      required this.greenhouseName,
      required this.efficiencyScore,
      required this.energyEfficiency,
      required this.waterEfficiency,
      required this.yieldEfficiency,
      required this.uptimePercentage,
      required this.totalSensors,
      required this.activeSensors,
      required this.lastCalculated,
      required final List<MetricTrend> trends})
      : _trends = trends;

  factory _$PerformanceMetricsImpl.fromJson(Map<String, dynamic> json) =>
      _$$PerformanceMetricsImplFromJson(json);

  @override
  final String greenhouseId;
  @override
  final String greenhouseName;
  @override
  final double efficiencyScore;
  @override
  final double energyEfficiency;
  @override
  final double waterEfficiency;
  @override
  final double yieldEfficiency;
  @override
  final double uptimePercentage;
  @override
  final int totalSensors;
  @override
  final int activeSensors;
  @override
  final DateTime lastCalculated;
  final List<MetricTrend> _trends;
  @override
  List<MetricTrend> get trends {
    if (_trends is EqualUnmodifiableListView) return _trends;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_trends);
  }

  @override
  String toString() {
    return 'PerformanceMetrics(greenhouseId: $greenhouseId, greenhouseName: $greenhouseName, efficiencyScore: $efficiencyScore, energyEfficiency: $energyEfficiency, waterEfficiency: $waterEfficiency, yieldEfficiency: $yieldEfficiency, uptimePercentage: $uptimePercentage, totalSensors: $totalSensors, activeSensors: $activeSensors, lastCalculated: $lastCalculated, trends: $trends)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PerformanceMetricsImpl &&
            (identical(other.greenhouseId, greenhouseId) ||
                other.greenhouseId == greenhouseId) &&
            (identical(other.greenhouseName, greenhouseName) ||
                other.greenhouseName == greenhouseName) &&
            (identical(other.efficiencyScore, efficiencyScore) ||
                other.efficiencyScore == efficiencyScore) &&
            (identical(other.energyEfficiency, energyEfficiency) ||
                other.energyEfficiency == energyEfficiency) &&
            (identical(other.waterEfficiency, waterEfficiency) ||
                other.waterEfficiency == waterEfficiency) &&
            (identical(other.yieldEfficiency, yieldEfficiency) ||
                other.yieldEfficiency == yieldEfficiency) &&
            (identical(other.uptimePercentage, uptimePercentage) ||
                other.uptimePercentage == uptimePercentage) &&
            (identical(other.totalSensors, totalSensors) ||
                other.totalSensors == totalSensors) &&
            (identical(other.activeSensors, activeSensors) ||
                other.activeSensors == activeSensors) &&
            (identical(other.lastCalculated, lastCalculated) ||
                other.lastCalculated == lastCalculated) &&
            const DeepCollectionEquality().equals(other._trends, _trends));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      greenhouseId,
      greenhouseName,
      efficiencyScore,
      energyEfficiency,
      waterEfficiency,
      yieldEfficiency,
      uptimePercentage,
      totalSensors,
      activeSensors,
      lastCalculated,
      const DeepCollectionEquality().hash(_trends));

  /// Create a copy of PerformanceMetrics
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PerformanceMetricsImplCopyWith<_$PerformanceMetricsImpl> get copyWith =>
      __$$PerformanceMetricsImplCopyWithImpl<_$PerformanceMetricsImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PerformanceMetricsImplToJson(
      this,
    );
  }
}

abstract class _PerformanceMetrics implements PerformanceMetrics {
  const factory _PerformanceMetrics(
      {required final String greenhouseId,
      required final String greenhouseName,
      required final double efficiencyScore,
      required final double energyEfficiency,
      required final double waterEfficiency,
      required final double yieldEfficiency,
      required final double uptimePercentage,
      required final int totalSensors,
      required final int activeSensors,
      required final DateTime lastCalculated,
      required final List<MetricTrend> trends}) = _$PerformanceMetricsImpl;

  factory _PerformanceMetrics.fromJson(Map<String, dynamic> json) =
      _$PerformanceMetricsImpl.fromJson;

  @override
  String get greenhouseId;
  @override
  String get greenhouseName;
  @override
  double get efficiencyScore;
  @override
  double get energyEfficiency;
  @override
  double get waterEfficiency;
  @override
  double get yieldEfficiency;
  @override
  double get uptimePercentage;
  @override
  int get totalSensors;
  @override
  int get activeSensors;
  @override
  DateTime get lastCalculated;
  @override
  List<MetricTrend> get trends;

  /// Create a copy of PerformanceMetrics
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PerformanceMetricsImplCopyWith<_$PerformanceMetricsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MetricTrend _$MetricTrendFromJson(Map<String, dynamic> json) {
  return _MetricTrend.fromJson(json);
}

/// @nodoc
mixin _$MetricTrend {
  String get metricName => throw _privateConstructorUsedError;
  List<DataPoint> get dataPoints => throw _privateConstructorUsedError;
  TrendDirection get direction => throw _privateConstructorUsedError;
  double get changePercentage => throw _privateConstructorUsedError;
  String get period => throw _privateConstructorUsedError;

  /// Serializes this MetricTrend to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MetricTrend
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MetricTrendCopyWith<MetricTrend> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MetricTrendCopyWith<$Res> {
  factory $MetricTrendCopyWith(
          MetricTrend value, $Res Function(MetricTrend) then) =
      _$MetricTrendCopyWithImpl<$Res, MetricTrend>;
  @useResult
  $Res call(
      {String metricName,
      List<DataPoint> dataPoints,
      TrendDirection direction,
      double changePercentage,
      String period});
}

/// @nodoc
class _$MetricTrendCopyWithImpl<$Res, $Val extends MetricTrend>
    implements $MetricTrendCopyWith<$Res> {
  _$MetricTrendCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MetricTrend
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? metricName = null,
    Object? dataPoints = null,
    Object? direction = null,
    Object? changePercentage = null,
    Object? period = null,
  }) {
    return _then(_value.copyWith(
      metricName: null == metricName
          ? _value.metricName
          : metricName // ignore: cast_nullable_to_non_nullable
              as String,
      dataPoints: null == dataPoints
          ? _value.dataPoints
          : dataPoints // ignore: cast_nullable_to_non_nullable
              as List<DataPoint>,
      direction: null == direction
          ? _value.direction
          : direction // ignore: cast_nullable_to_non_nullable
              as TrendDirection,
      changePercentage: null == changePercentage
          ? _value.changePercentage
          : changePercentage // ignore: cast_nullable_to_non_nullable
              as double,
      period: null == period
          ? _value.period
          : period // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MetricTrendImplCopyWith<$Res>
    implements $MetricTrendCopyWith<$Res> {
  factory _$$MetricTrendImplCopyWith(
          _$MetricTrendImpl value, $Res Function(_$MetricTrendImpl) then) =
      __$$MetricTrendImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String metricName,
      List<DataPoint> dataPoints,
      TrendDirection direction,
      double changePercentage,
      String period});
}

/// @nodoc
class __$$MetricTrendImplCopyWithImpl<$Res>
    extends _$MetricTrendCopyWithImpl<$Res, _$MetricTrendImpl>
    implements _$$MetricTrendImplCopyWith<$Res> {
  __$$MetricTrendImplCopyWithImpl(
      _$MetricTrendImpl _value, $Res Function(_$MetricTrendImpl) _then)
      : super(_value, _then);

  /// Create a copy of MetricTrend
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? metricName = null,
    Object? dataPoints = null,
    Object? direction = null,
    Object? changePercentage = null,
    Object? period = null,
  }) {
    return _then(_$MetricTrendImpl(
      metricName: null == metricName
          ? _value.metricName
          : metricName // ignore: cast_nullable_to_non_nullable
              as String,
      dataPoints: null == dataPoints
          ? _value._dataPoints
          : dataPoints // ignore: cast_nullable_to_non_nullable
              as List<DataPoint>,
      direction: null == direction
          ? _value.direction
          : direction // ignore: cast_nullable_to_non_nullable
              as TrendDirection,
      changePercentage: null == changePercentage
          ? _value.changePercentage
          : changePercentage // ignore: cast_nullable_to_non_nullable
              as double,
      period: null == period
          ? _value.period
          : period // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MetricTrendImpl implements _MetricTrend {
  const _$MetricTrendImpl(
      {required this.metricName,
      required final List<DataPoint> dataPoints,
      required this.direction,
      required this.changePercentage,
      required this.period})
      : _dataPoints = dataPoints;

  factory _$MetricTrendImpl.fromJson(Map<String, dynamic> json) =>
      _$$MetricTrendImplFromJson(json);

  @override
  final String metricName;
  final List<DataPoint> _dataPoints;
  @override
  List<DataPoint> get dataPoints {
    if (_dataPoints is EqualUnmodifiableListView) return _dataPoints;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_dataPoints);
  }

  @override
  final TrendDirection direction;
  @override
  final double changePercentage;
  @override
  final String period;

  @override
  String toString() {
    return 'MetricTrend(metricName: $metricName, dataPoints: $dataPoints, direction: $direction, changePercentage: $changePercentage, period: $period)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MetricTrendImpl &&
            (identical(other.metricName, metricName) ||
                other.metricName == metricName) &&
            const DeepCollectionEquality()
                .equals(other._dataPoints, _dataPoints) &&
            (identical(other.direction, direction) ||
                other.direction == direction) &&
            (identical(other.changePercentage, changePercentage) ||
                other.changePercentage == changePercentage) &&
            (identical(other.period, period) || other.period == period));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      metricName,
      const DeepCollectionEquality().hash(_dataPoints),
      direction,
      changePercentage,
      period);

  /// Create a copy of MetricTrend
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MetricTrendImplCopyWith<_$MetricTrendImpl> get copyWith =>
      __$$MetricTrendImplCopyWithImpl<_$MetricTrendImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MetricTrendImplToJson(
      this,
    );
  }
}

abstract class _MetricTrend implements MetricTrend {
  const factory _MetricTrend(
      {required final String metricName,
      required final List<DataPoint> dataPoints,
      required final TrendDirection direction,
      required final double changePercentage,
      required final String period}) = _$MetricTrendImpl;

  factory _MetricTrend.fromJson(Map<String, dynamic> json) =
      _$MetricTrendImpl.fromJson;

  @override
  String get metricName;
  @override
  List<DataPoint> get dataPoints;
  @override
  TrendDirection get direction;
  @override
  double get changePercentage;
  @override
  String get period;

  /// Create a copy of MetricTrend
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MetricTrendImplCopyWith<_$MetricTrendImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DataPoint _$DataPointFromJson(Map<String, dynamic> json) {
  return _DataPoint.fromJson(json);
}

/// @nodoc
mixin _$DataPoint {
  DateTime get timestamp => throw _privateConstructorUsedError;
  double get value => throw _privateConstructorUsedError;
  String? get label => throw _privateConstructorUsedError;

  /// Serializes this DataPoint to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DataPoint
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DataPointCopyWith<DataPoint> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DataPointCopyWith<$Res> {
  factory $DataPointCopyWith(DataPoint value, $Res Function(DataPoint) then) =
      _$DataPointCopyWithImpl<$Res, DataPoint>;
  @useResult
  $Res call({DateTime timestamp, double value, String? label});
}

/// @nodoc
class _$DataPointCopyWithImpl<$Res, $Val extends DataPoint>
    implements $DataPointCopyWith<$Res> {
  _$DataPointCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DataPoint
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? timestamp = null,
    Object? value = null,
    Object? label = freezed,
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
      label: freezed == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DataPointImplCopyWith<$Res>
    implements $DataPointCopyWith<$Res> {
  factory _$$DataPointImplCopyWith(
          _$DataPointImpl value, $Res Function(_$DataPointImpl) then) =
      __$$DataPointImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({DateTime timestamp, double value, String? label});
}

/// @nodoc
class __$$DataPointImplCopyWithImpl<$Res>
    extends _$DataPointCopyWithImpl<$Res, _$DataPointImpl>
    implements _$$DataPointImplCopyWith<$Res> {
  __$$DataPointImplCopyWithImpl(
      _$DataPointImpl _value, $Res Function(_$DataPointImpl) _then)
      : super(_value, _then);

  /// Create a copy of DataPoint
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? timestamp = null,
    Object? value = null,
    Object? label = freezed,
  }) {
    return _then(_$DataPointImpl(
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      value: null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as double,
      label: freezed == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DataPointImpl implements _DataPoint {
  const _$DataPointImpl(
      {required this.timestamp, required this.value, this.label});

  factory _$DataPointImpl.fromJson(Map<String, dynamic> json) =>
      _$$DataPointImplFromJson(json);

  @override
  final DateTime timestamp;
  @override
  final double value;
  @override
  final String? label;

  @override
  String toString() {
    return 'DataPoint(timestamp: $timestamp, value: $value, label: $label)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DataPointImpl &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.value, value) || other.value == value) &&
            (identical(other.label, label) || other.label == label));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, timestamp, value, label);

  /// Create a copy of DataPoint
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DataPointImplCopyWith<_$DataPointImpl> get copyWith =>
      __$$DataPointImplCopyWithImpl<_$DataPointImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DataPointImplToJson(
      this,
    );
  }
}

abstract class _DataPoint implements DataPoint {
  const factory _DataPoint(
      {required final DateTime timestamp,
      required final double value,
      final String? label}) = _$DataPointImpl;

  factory _DataPoint.fromJson(Map<String, dynamic> json) =
      _$DataPointImpl.fromJson;

  @override
  DateTime get timestamp;
  @override
  double get value;
  @override
  String? get label;

  /// Create a copy of DataPoint
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DataPointImplCopyWith<_$DataPointImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ChartData _$ChartDataFromJson(Map<String, dynamic> json) {
  return _ChartData.fromJson(json);
}

/// @nodoc
mixin _$ChartData {
  String get title => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError;
  List<DataPoint> get dataPoints => throw _privateConstructorUsedError;
  String get unit => throw _privateConstructorUsedError;
  ChartColorScheme get colorScheme => throw _privateConstructorUsedError;
  Map<String, dynamic>? get options => throw _privateConstructorUsedError;

  /// Serializes this ChartData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ChartData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ChartDataCopyWith<ChartData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ChartDataCopyWith<$Res> {
  factory $ChartDataCopyWith(ChartData value, $Res Function(ChartData) then) =
      _$ChartDataCopyWithImpl<$Res, ChartData>;
  @useResult
  $Res call(
      {String title,
      String type,
      List<DataPoint> dataPoints,
      String unit,
      ChartColorScheme colorScheme,
      Map<String, dynamic>? options});
}

/// @nodoc
class _$ChartDataCopyWithImpl<$Res, $Val extends ChartData>
    implements $ChartDataCopyWith<$Res> {
  _$ChartDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ChartData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? type = null,
    Object? dataPoints = null,
    Object? unit = null,
    Object? colorScheme = null,
    Object? options = freezed,
  }) {
    return _then(_value.copyWith(
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      dataPoints: null == dataPoints
          ? _value.dataPoints
          : dataPoints // ignore: cast_nullable_to_non_nullable
              as List<DataPoint>,
      unit: null == unit
          ? _value.unit
          : unit // ignore: cast_nullable_to_non_nullable
              as String,
      colorScheme: null == colorScheme
          ? _value.colorScheme
          : colorScheme // ignore: cast_nullable_to_non_nullable
              as ChartColorScheme,
      options: freezed == options
          ? _value.options
          : options // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ChartDataImplCopyWith<$Res>
    implements $ChartDataCopyWith<$Res> {
  factory _$$ChartDataImplCopyWith(
          _$ChartDataImpl value, $Res Function(_$ChartDataImpl) then) =
      __$$ChartDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String title,
      String type,
      List<DataPoint> dataPoints,
      String unit,
      ChartColorScheme colorScheme,
      Map<String, dynamic>? options});
}

/// @nodoc
class __$$ChartDataImplCopyWithImpl<$Res>
    extends _$ChartDataCopyWithImpl<$Res, _$ChartDataImpl>
    implements _$$ChartDataImplCopyWith<$Res> {
  __$$ChartDataImplCopyWithImpl(
      _$ChartDataImpl _value, $Res Function(_$ChartDataImpl) _then)
      : super(_value, _then);

  /// Create a copy of ChartData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? type = null,
    Object? dataPoints = null,
    Object? unit = null,
    Object? colorScheme = null,
    Object? options = freezed,
  }) {
    return _then(_$ChartDataImpl(
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      dataPoints: null == dataPoints
          ? _value._dataPoints
          : dataPoints // ignore: cast_nullable_to_non_nullable
              as List<DataPoint>,
      unit: null == unit
          ? _value.unit
          : unit // ignore: cast_nullable_to_non_nullable
              as String,
      colorScheme: null == colorScheme
          ? _value.colorScheme
          : colorScheme // ignore: cast_nullable_to_non_nullable
              as ChartColorScheme,
      options: freezed == options
          ? _value._options
          : options // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ChartDataImpl implements _ChartData {
  const _$ChartDataImpl(
      {required this.title,
      required this.type,
      required final List<DataPoint> dataPoints,
      required this.unit,
      required this.colorScheme,
      final Map<String, dynamic>? options})
      : _dataPoints = dataPoints,
        _options = options;

  factory _$ChartDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$ChartDataImplFromJson(json);

  @override
  final String title;
  @override
  final String type;
  final List<DataPoint> _dataPoints;
  @override
  List<DataPoint> get dataPoints {
    if (_dataPoints is EqualUnmodifiableListView) return _dataPoints;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_dataPoints);
  }

  @override
  final String unit;
  @override
  final ChartColorScheme colorScheme;
  final Map<String, dynamic>? _options;
  @override
  Map<String, dynamic>? get options {
    final value = _options;
    if (value == null) return null;
    if (_options is EqualUnmodifiableMapView) return _options;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  String toString() {
    return 'ChartData(title: $title, type: $type, dataPoints: $dataPoints, unit: $unit, colorScheme: $colorScheme, options: $options)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ChartDataImpl &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.type, type) || other.type == type) &&
            const DeepCollectionEquality()
                .equals(other._dataPoints, _dataPoints) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.colorScheme, colorScheme) ||
                other.colorScheme == colorScheme) &&
            const DeepCollectionEquality().equals(other._options, _options));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      title,
      type,
      const DeepCollectionEquality().hash(_dataPoints),
      unit,
      colorScheme,
      const DeepCollectionEquality().hash(_options));

  /// Create a copy of ChartData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ChartDataImplCopyWith<_$ChartDataImpl> get copyWith =>
      __$$ChartDataImplCopyWithImpl<_$ChartDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ChartDataImplToJson(
      this,
    );
  }
}

abstract class _ChartData implements ChartData {
  const factory _ChartData(
      {required final String title,
      required final String type,
      required final List<DataPoint> dataPoints,
      required final String unit,
      required final ChartColorScheme colorScheme,
      final Map<String, dynamic>? options}) = _$ChartDataImpl;

  factory _ChartData.fromJson(Map<String, dynamic> json) =
      _$ChartDataImpl.fromJson;

  @override
  String get title;
  @override
  String get type;
  @override
  List<DataPoint> get dataPoints;
  @override
  String get unit;
  @override
  ChartColorScheme get colorScheme;
  @override
  Map<String, dynamic>? get options;

  /// Create a copy of ChartData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ChartDataImplCopyWith<_$ChartDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AnalyticsSummary _$AnalyticsSummaryFromJson(Map<String, dynamic> json) {
  return _AnalyticsSummary.fromJson(json);
}

/// @nodoc
mixin _$AnalyticsSummary {
  int get totalGreenhouses => throw _privateConstructorUsedError;
  double get averageEfficiency => throw _privateConstructorUsedError;
  double get totalEnergyConsumption => throw _privateConstructorUsedError;
  double get totalWaterUsage => throw _privateConstructorUsedError;
  double get totalYield => throw _privateConstructorUsedError;
  double get averageUptime => throw _privateConstructorUsedError;
  List<ChartData> get charts => throw _privateConstructorUsedError;
  List<PerformanceMetrics> get topPerformers =>
      throw _privateConstructorUsedError;
  List<PerformanceMetrics> get needsAttention =>
      throw _privateConstructorUsedError;

  /// Serializes this AnalyticsSummary to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AnalyticsSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AnalyticsSummaryCopyWith<AnalyticsSummary> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AnalyticsSummaryCopyWith<$Res> {
  factory $AnalyticsSummaryCopyWith(
          AnalyticsSummary value, $Res Function(AnalyticsSummary) then) =
      _$AnalyticsSummaryCopyWithImpl<$Res, AnalyticsSummary>;
  @useResult
  $Res call(
      {int totalGreenhouses,
      double averageEfficiency,
      double totalEnergyConsumption,
      double totalWaterUsage,
      double totalYield,
      double averageUptime,
      List<ChartData> charts,
      List<PerformanceMetrics> topPerformers,
      List<PerformanceMetrics> needsAttention});
}

/// @nodoc
class _$AnalyticsSummaryCopyWithImpl<$Res, $Val extends AnalyticsSummary>
    implements $AnalyticsSummaryCopyWith<$Res> {
  _$AnalyticsSummaryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AnalyticsSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalGreenhouses = null,
    Object? averageEfficiency = null,
    Object? totalEnergyConsumption = null,
    Object? totalWaterUsage = null,
    Object? totalYield = null,
    Object? averageUptime = null,
    Object? charts = null,
    Object? topPerformers = null,
    Object? needsAttention = null,
  }) {
    return _then(_value.copyWith(
      totalGreenhouses: null == totalGreenhouses
          ? _value.totalGreenhouses
          : totalGreenhouses // ignore: cast_nullable_to_non_nullable
              as int,
      averageEfficiency: null == averageEfficiency
          ? _value.averageEfficiency
          : averageEfficiency // ignore: cast_nullable_to_non_nullable
              as double,
      totalEnergyConsumption: null == totalEnergyConsumption
          ? _value.totalEnergyConsumption
          : totalEnergyConsumption // ignore: cast_nullable_to_non_nullable
              as double,
      totalWaterUsage: null == totalWaterUsage
          ? _value.totalWaterUsage
          : totalWaterUsage // ignore: cast_nullable_to_non_nullable
              as double,
      totalYield: null == totalYield
          ? _value.totalYield
          : totalYield // ignore: cast_nullable_to_non_nullable
              as double,
      averageUptime: null == averageUptime
          ? _value.averageUptime
          : averageUptime // ignore: cast_nullable_to_non_nullable
              as double,
      charts: null == charts
          ? _value.charts
          : charts // ignore: cast_nullable_to_non_nullable
              as List<ChartData>,
      topPerformers: null == topPerformers
          ? _value.topPerformers
          : topPerformers // ignore: cast_nullable_to_non_nullable
              as List<PerformanceMetrics>,
      needsAttention: null == needsAttention
          ? _value.needsAttention
          : needsAttention // ignore: cast_nullable_to_non_nullable
              as List<PerformanceMetrics>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AnalyticsSummaryImplCopyWith<$Res>
    implements $AnalyticsSummaryCopyWith<$Res> {
  factory _$$AnalyticsSummaryImplCopyWith(_$AnalyticsSummaryImpl value,
          $Res Function(_$AnalyticsSummaryImpl) then) =
      __$$AnalyticsSummaryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int totalGreenhouses,
      double averageEfficiency,
      double totalEnergyConsumption,
      double totalWaterUsage,
      double totalYield,
      double averageUptime,
      List<ChartData> charts,
      List<PerformanceMetrics> topPerformers,
      List<PerformanceMetrics> needsAttention});
}

/// @nodoc
class __$$AnalyticsSummaryImplCopyWithImpl<$Res>
    extends _$AnalyticsSummaryCopyWithImpl<$Res, _$AnalyticsSummaryImpl>
    implements _$$AnalyticsSummaryImplCopyWith<$Res> {
  __$$AnalyticsSummaryImplCopyWithImpl(_$AnalyticsSummaryImpl _value,
      $Res Function(_$AnalyticsSummaryImpl) _then)
      : super(_value, _then);

  /// Create a copy of AnalyticsSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalGreenhouses = null,
    Object? averageEfficiency = null,
    Object? totalEnergyConsumption = null,
    Object? totalWaterUsage = null,
    Object? totalYield = null,
    Object? averageUptime = null,
    Object? charts = null,
    Object? topPerformers = null,
    Object? needsAttention = null,
  }) {
    return _then(_$AnalyticsSummaryImpl(
      totalGreenhouses: null == totalGreenhouses
          ? _value.totalGreenhouses
          : totalGreenhouses // ignore: cast_nullable_to_non_nullable
              as int,
      averageEfficiency: null == averageEfficiency
          ? _value.averageEfficiency
          : averageEfficiency // ignore: cast_nullable_to_non_nullable
              as double,
      totalEnergyConsumption: null == totalEnergyConsumption
          ? _value.totalEnergyConsumption
          : totalEnergyConsumption // ignore: cast_nullable_to_non_nullable
              as double,
      totalWaterUsage: null == totalWaterUsage
          ? _value.totalWaterUsage
          : totalWaterUsage // ignore: cast_nullable_to_non_nullable
              as double,
      totalYield: null == totalYield
          ? _value.totalYield
          : totalYield // ignore: cast_nullable_to_non_nullable
              as double,
      averageUptime: null == averageUptime
          ? _value.averageUptime
          : averageUptime // ignore: cast_nullable_to_non_nullable
              as double,
      charts: null == charts
          ? _value._charts
          : charts // ignore: cast_nullable_to_non_nullable
              as List<ChartData>,
      topPerformers: null == topPerformers
          ? _value._topPerformers
          : topPerformers // ignore: cast_nullable_to_non_nullable
              as List<PerformanceMetrics>,
      needsAttention: null == needsAttention
          ? _value._needsAttention
          : needsAttention // ignore: cast_nullable_to_non_nullable
              as List<PerformanceMetrics>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AnalyticsSummaryImpl implements _AnalyticsSummary {
  const _$AnalyticsSummaryImpl(
      {required this.totalGreenhouses,
      required this.averageEfficiency,
      required this.totalEnergyConsumption,
      required this.totalWaterUsage,
      required this.totalYield,
      required this.averageUptime,
      required final List<ChartData> charts,
      required final List<PerformanceMetrics> topPerformers,
      required final List<PerformanceMetrics> needsAttention})
      : _charts = charts,
        _topPerformers = topPerformers,
        _needsAttention = needsAttention;

  factory _$AnalyticsSummaryImpl.fromJson(Map<String, dynamic> json) =>
      _$$AnalyticsSummaryImplFromJson(json);

  @override
  final int totalGreenhouses;
  @override
  final double averageEfficiency;
  @override
  final double totalEnergyConsumption;
  @override
  final double totalWaterUsage;
  @override
  final double totalYield;
  @override
  final double averageUptime;
  final List<ChartData> _charts;
  @override
  List<ChartData> get charts {
    if (_charts is EqualUnmodifiableListView) return _charts;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_charts);
  }

  final List<PerformanceMetrics> _topPerformers;
  @override
  List<PerformanceMetrics> get topPerformers {
    if (_topPerformers is EqualUnmodifiableListView) return _topPerformers;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_topPerformers);
  }

  final List<PerformanceMetrics> _needsAttention;
  @override
  List<PerformanceMetrics> get needsAttention {
    if (_needsAttention is EqualUnmodifiableListView) return _needsAttention;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_needsAttention);
  }

  @override
  String toString() {
    return 'AnalyticsSummary(totalGreenhouses: $totalGreenhouses, averageEfficiency: $averageEfficiency, totalEnergyConsumption: $totalEnergyConsumption, totalWaterUsage: $totalWaterUsage, totalYield: $totalYield, averageUptime: $averageUptime, charts: $charts, topPerformers: $topPerformers, needsAttention: $needsAttention)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AnalyticsSummaryImpl &&
            (identical(other.totalGreenhouses, totalGreenhouses) ||
                other.totalGreenhouses == totalGreenhouses) &&
            (identical(other.averageEfficiency, averageEfficiency) ||
                other.averageEfficiency == averageEfficiency) &&
            (identical(other.totalEnergyConsumption, totalEnergyConsumption) ||
                other.totalEnergyConsumption == totalEnergyConsumption) &&
            (identical(other.totalWaterUsage, totalWaterUsage) ||
                other.totalWaterUsage == totalWaterUsage) &&
            (identical(other.totalYield, totalYield) ||
                other.totalYield == totalYield) &&
            (identical(other.averageUptime, averageUptime) ||
                other.averageUptime == averageUptime) &&
            const DeepCollectionEquality().equals(other._charts, _charts) &&
            const DeepCollectionEquality()
                .equals(other._topPerformers, _topPerformers) &&
            const DeepCollectionEquality()
                .equals(other._needsAttention, _needsAttention));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      totalGreenhouses,
      averageEfficiency,
      totalEnergyConsumption,
      totalWaterUsage,
      totalYield,
      averageUptime,
      const DeepCollectionEquality().hash(_charts),
      const DeepCollectionEquality().hash(_topPerformers),
      const DeepCollectionEquality().hash(_needsAttention));

  /// Create a copy of AnalyticsSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AnalyticsSummaryImplCopyWith<_$AnalyticsSummaryImpl> get copyWith =>
      __$$AnalyticsSummaryImplCopyWithImpl<_$AnalyticsSummaryImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AnalyticsSummaryImplToJson(
      this,
    );
  }
}

abstract class _AnalyticsSummary implements AnalyticsSummary {
  const factory _AnalyticsSummary(
          {required final int totalGreenhouses,
          required final double averageEfficiency,
          required final double totalEnergyConsumption,
          required final double totalWaterUsage,
          required final double totalYield,
          required final double averageUptime,
          required final List<ChartData> charts,
          required final List<PerformanceMetrics> topPerformers,
          required final List<PerformanceMetrics> needsAttention}) =
      _$AnalyticsSummaryImpl;

  factory _AnalyticsSummary.fromJson(Map<String, dynamic> json) =
      _$AnalyticsSummaryImpl.fromJson;

  @override
  int get totalGreenhouses;
  @override
  double get averageEfficiency;
  @override
  double get totalEnergyConsumption;
  @override
  double get totalWaterUsage;
  @override
  double get totalYield;
  @override
  double get averageUptime;
  @override
  List<ChartData> get charts;
  @override
  List<PerformanceMetrics> get topPerformers;
  @override
  List<PerformanceMetrics> get needsAttention;

  /// Create a copy of AnalyticsSummary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AnalyticsSummaryImplCopyWith<_$AnalyticsSummaryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$AnalyticsState {
  List<AnalyticsData> get analyticsData => throw _privateConstructorUsedError;
  List<PerformanceMetrics> get performanceMetrics =>
      throw _privateConstructorUsedError;
  List<ChartData> get charts => throw _privateConstructorUsedError;
  AnalyticsSummary? get summary => throw _privateConstructorUsedError;
  bool get isLoading => throw _privateConstructorUsedError;
  String? get error => throw _privateConstructorUsedError;
  String get selectedPeriod => throw _privateConstructorUsedError;
  String? get selectedGreenhouseId => throw _privateConstructorUsedError;

  /// Create a copy of AnalyticsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AnalyticsStateCopyWith<AnalyticsState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AnalyticsStateCopyWith<$Res> {
  factory $AnalyticsStateCopyWith(
          AnalyticsState value, $Res Function(AnalyticsState) then) =
      _$AnalyticsStateCopyWithImpl<$Res, AnalyticsState>;
  @useResult
  $Res call(
      {List<AnalyticsData> analyticsData,
      List<PerformanceMetrics> performanceMetrics,
      List<ChartData> charts,
      AnalyticsSummary? summary,
      bool isLoading,
      String? error,
      String selectedPeriod,
      String? selectedGreenhouseId});

  $AnalyticsSummaryCopyWith<$Res>? get summary;
}

/// @nodoc
class _$AnalyticsStateCopyWithImpl<$Res, $Val extends AnalyticsState>
    implements $AnalyticsStateCopyWith<$Res> {
  _$AnalyticsStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AnalyticsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? analyticsData = null,
    Object? performanceMetrics = null,
    Object? charts = null,
    Object? summary = freezed,
    Object? isLoading = null,
    Object? error = freezed,
    Object? selectedPeriod = null,
    Object? selectedGreenhouseId = freezed,
  }) {
    return _then(_value.copyWith(
      analyticsData: null == analyticsData
          ? _value.analyticsData
          : analyticsData // ignore: cast_nullable_to_non_nullable
              as List<AnalyticsData>,
      performanceMetrics: null == performanceMetrics
          ? _value.performanceMetrics
          : performanceMetrics // ignore: cast_nullable_to_non_nullable
              as List<PerformanceMetrics>,
      charts: null == charts
          ? _value.charts
          : charts // ignore: cast_nullable_to_non_nullable
              as List<ChartData>,
      summary: freezed == summary
          ? _value.summary
          : summary // ignore: cast_nullable_to_non_nullable
              as AnalyticsSummary?,
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
      selectedPeriod: null == selectedPeriod
          ? _value.selectedPeriod
          : selectedPeriod // ignore: cast_nullable_to_non_nullable
              as String,
      selectedGreenhouseId: freezed == selectedGreenhouseId
          ? _value.selectedGreenhouseId
          : selectedGreenhouseId // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }

  /// Create a copy of AnalyticsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AnalyticsSummaryCopyWith<$Res>? get summary {
    if (_value.summary == null) {
      return null;
    }

    return $AnalyticsSummaryCopyWith<$Res>(_value.summary!, (value) {
      return _then(_value.copyWith(summary: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$AnalyticsStateImplCopyWith<$Res>
    implements $AnalyticsStateCopyWith<$Res> {
  factory _$$AnalyticsStateImplCopyWith(_$AnalyticsStateImpl value,
          $Res Function(_$AnalyticsStateImpl) then) =
      __$$AnalyticsStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {List<AnalyticsData> analyticsData,
      List<PerformanceMetrics> performanceMetrics,
      List<ChartData> charts,
      AnalyticsSummary? summary,
      bool isLoading,
      String? error,
      String selectedPeriod,
      String? selectedGreenhouseId});

  @override
  $AnalyticsSummaryCopyWith<$Res>? get summary;
}

/// @nodoc
class __$$AnalyticsStateImplCopyWithImpl<$Res>
    extends _$AnalyticsStateCopyWithImpl<$Res, _$AnalyticsStateImpl>
    implements _$$AnalyticsStateImplCopyWith<$Res> {
  __$$AnalyticsStateImplCopyWithImpl(
      _$AnalyticsStateImpl _value, $Res Function(_$AnalyticsStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of AnalyticsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? analyticsData = null,
    Object? performanceMetrics = null,
    Object? charts = null,
    Object? summary = freezed,
    Object? isLoading = null,
    Object? error = freezed,
    Object? selectedPeriod = null,
    Object? selectedGreenhouseId = freezed,
  }) {
    return _then(_$AnalyticsStateImpl(
      analyticsData: null == analyticsData
          ? _value._analyticsData
          : analyticsData // ignore: cast_nullable_to_non_nullable
              as List<AnalyticsData>,
      performanceMetrics: null == performanceMetrics
          ? _value._performanceMetrics
          : performanceMetrics // ignore: cast_nullable_to_non_nullable
              as List<PerformanceMetrics>,
      charts: null == charts
          ? _value._charts
          : charts // ignore: cast_nullable_to_non_nullable
              as List<ChartData>,
      summary: freezed == summary
          ? _value.summary
          : summary // ignore: cast_nullable_to_non_nullable
              as AnalyticsSummary?,
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
      selectedPeriod: null == selectedPeriod
          ? _value.selectedPeriod
          : selectedPeriod // ignore: cast_nullable_to_non_nullable
              as String,
      selectedGreenhouseId: freezed == selectedGreenhouseId
          ? _value.selectedGreenhouseId
          : selectedGreenhouseId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$AnalyticsStateImpl implements _AnalyticsState {
  const _$AnalyticsStateImpl(
      {final List<AnalyticsData> analyticsData = const [],
      final List<PerformanceMetrics> performanceMetrics = const [],
      final List<ChartData> charts = const [],
      this.summary,
      this.isLoading = false,
      this.error,
      this.selectedPeriod = '7d',
      this.selectedGreenhouseId})
      : _analyticsData = analyticsData,
        _performanceMetrics = performanceMetrics,
        _charts = charts;

  final List<AnalyticsData> _analyticsData;
  @override
  @JsonKey()
  List<AnalyticsData> get analyticsData {
    if (_analyticsData is EqualUnmodifiableListView) return _analyticsData;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_analyticsData);
  }

  final List<PerformanceMetrics> _performanceMetrics;
  @override
  @JsonKey()
  List<PerformanceMetrics> get performanceMetrics {
    if (_performanceMetrics is EqualUnmodifiableListView)
      return _performanceMetrics;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_performanceMetrics);
  }

  final List<ChartData> _charts;
  @override
  @JsonKey()
  List<ChartData> get charts {
    if (_charts is EqualUnmodifiableListView) return _charts;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_charts);
  }

  @override
  final AnalyticsSummary? summary;
  @override
  @JsonKey()
  final bool isLoading;
  @override
  final String? error;
  @override
  @JsonKey()
  final String selectedPeriod;
  @override
  final String? selectedGreenhouseId;

  @override
  String toString() {
    return 'AnalyticsState(analyticsData: $analyticsData, performanceMetrics: $performanceMetrics, charts: $charts, summary: $summary, isLoading: $isLoading, error: $error, selectedPeriod: $selectedPeriod, selectedGreenhouseId: $selectedGreenhouseId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AnalyticsStateImpl &&
            const DeepCollectionEquality()
                .equals(other._analyticsData, _analyticsData) &&
            const DeepCollectionEquality()
                .equals(other._performanceMetrics, _performanceMetrics) &&
            const DeepCollectionEquality().equals(other._charts, _charts) &&
            (identical(other.summary, summary) || other.summary == summary) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.selectedPeriod, selectedPeriod) ||
                other.selectedPeriod == selectedPeriod) &&
            (identical(other.selectedGreenhouseId, selectedGreenhouseId) ||
                other.selectedGreenhouseId == selectedGreenhouseId));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_analyticsData),
      const DeepCollectionEquality().hash(_performanceMetrics),
      const DeepCollectionEquality().hash(_charts),
      summary,
      isLoading,
      error,
      selectedPeriod,
      selectedGreenhouseId);

  /// Create a copy of AnalyticsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AnalyticsStateImplCopyWith<_$AnalyticsStateImpl> get copyWith =>
      __$$AnalyticsStateImplCopyWithImpl<_$AnalyticsStateImpl>(
          this, _$identity);
}

abstract class _AnalyticsState implements AnalyticsState {
  const factory _AnalyticsState(
      {final List<AnalyticsData> analyticsData,
      final List<PerformanceMetrics> performanceMetrics,
      final List<ChartData> charts,
      final AnalyticsSummary? summary,
      final bool isLoading,
      final String? error,
      final String selectedPeriod,
      final String? selectedGreenhouseId}) = _$AnalyticsStateImpl;

  @override
  List<AnalyticsData> get analyticsData;
  @override
  List<PerformanceMetrics> get performanceMetrics;
  @override
  List<ChartData> get charts;
  @override
  AnalyticsSummary? get summary;
  @override
  bool get isLoading;
  @override
  String? get error;
  @override
  String get selectedPeriod;
  @override
  String? get selectedGreenhouseId;

  /// Create a copy of AnalyticsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AnalyticsStateImplCopyWith<_$AnalyticsStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
