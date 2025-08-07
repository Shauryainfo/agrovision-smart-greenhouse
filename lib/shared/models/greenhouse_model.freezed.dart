// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'greenhouse_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Greenhouse _$GreenhouseFromJson(Map<String, dynamic> json) {
  return _Greenhouse.fromJson(json);
}

/// @nodoc
mixin _$Greenhouse {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get location => throw _privateConstructorUsedError;
  GreenhouseStatus get status => throw _privateConstructorUsedError;
  double get temperature => throw _privateConstructorUsedError;
  double get humidity => throw _privateConstructorUsedError;
  double get lightLevel => throw _privateConstructorUsedError;
  double get soilMoisture => throw _privateConstructorUsedError;
  List<Sensor> get sensors => throw _privateConstructorUsedError;
  DateTime get lastUpdated => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  Map<String, dynamic>? get settings => throw _privateConstructorUsedError;

  /// Serializes this Greenhouse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Greenhouse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GreenhouseCopyWith<Greenhouse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GreenhouseCopyWith<$Res> {
  factory $GreenhouseCopyWith(
          Greenhouse value, $Res Function(Greenhouse) then) =
      _$GreenhouseCopyWithImpl<$Res, Greenhouse>;
  @useResult
  $Res call(
      {String id,
      String name,
      String location,
      GreenhouseStatus status,
      double temperature,
      double humidity,
      double lightLevel,
      double soilMoisture,
      List<Sensor> sensors,
      DateTime lastUpdated,
      String? description,
      Map<String, dynamic>? settings});
}

/// @nodoc
class _$GreenhouseCopyWithImpl<$Res, $Val extends Greenhouse>
    implements $GreenhouseCopyWith<$Res> {
  _$GreenhouseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Greenhouse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? location = null,
    Object? status = null,
    Object? temperature = null,
    Object? humidity = null,
    Object? lightLevel = null,
    Object? soilMoisture = null,
    Object? sensors = null,
    Object? lastUpdated = null,
    Object? description = freezed,
    Object? settings = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      location: null == location
          ? _value.location
          : location // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as GreenhouseStatus,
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
      sensors: null == sensors
          ? _value.sensors
          : sensors // ignore: cast_nullable_to_non_nullable
              as List<Sensor>,
      lastUpdated: null == lastUpdated
          ? _value.lastUpdated
          : lastUpdated // ignore: cast_nullable_to_non_nullable
              as DateTime,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      settings: freezed == settings
          ? _value.settings
          : settings // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$GreenhouseImplCopyWith<$Res>
    implements $GreenhouseCopyWith<$Res> {
  factory _$$GreenhouseImplCopyWith(
          _$GreenhouseImpl value, $Res Function(_$GreenhouseImpl) then) =
      __$$GreenhouseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String name,
      String location,
      GreenhouseStatus status,
      double temperature,
      double humidity,
      double lightLevel,
      double soilMoisture,
      List<Sensor> sensors,
      DateTime lastUpdated,
      String? description,
      Map<String, dynamic>? settings});
}

/// @nodoc
class __$$GreenhouseImplCopyWithImpl<$Res>
    extends _$GreenhouseCopyWithImpl<$Res, _$GreenhouseImpl>
    implements _$$GreenhouseImplCopyWith<$Res> {
  __$$GreenhouseImplCopyWithImpl(
      _$GreenhouseImpl _value, $Res Function(_$GreenhouseImpl) _then)
      : super(_value, _then);

  /// Create a copy of Greenhouse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? location = null,
    Object? status = null,
    Object? temperature = null,
    Object? humidity = null,
    Object? lightLevel = null,
    Object? soilMoisture = null,
    Object? sensors = null,
    Object? lastUpdated = null,
    Object? description = freezed,
    Object? settings = freezed,
  }) {
    return _then(_$GreenhouseImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      location: null == location
          ? _value.location
          : location // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as GreenhouseStatus,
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
      sensors: null == sensors
          ? _value._sensors
          : sensors // ignore: cast_nullable_to_non_nullable
              as List<Sensor>,
      lastUpdated: null == lastUpdated
          ? _value.lastUpdated
          : lastUpdated // ignore: cast_nullable_to_non_nullable
              as DateTime,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      settings: freezed == settings
          ? _value._settings
          : settings // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GreenhouseImpl implements _Greenhouse {
  const _$GreenhouseImpl(
      {required this.id,
      required this.name,
      required this.location,
      required this.status,
      required this.temperature,
      required this.humidity,
      required this.lightLevel,
      required this.soilMoisture,
      required final List<Sensor> sensors,
      required this.lastUpdated,
      this.description,
      final Map<String, dynamic>? settings})
      : _sensors = sensors,
        _settings = settings;

  factory _$GreenhouseImpl.fromJson(Map<String, dynamic> json) =>
      _$$GreenhouseImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String location;
  @override
  final GreenhouseStatus status;
  @override
  final double temperature;
  @override
  final double humidity;
  @override
  final double lightLevel;
  @override
  final double soilMoisture;
  final List<Sensor> _sensors;
  @override
  List<Sensor> get sensors {
    if (_sensors is EqualUnmodifiableListView) return _sensors;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_sensors);
  }

  @override
  final DateTime lastUpdated;
  @override
  final String? description;
  final Map<String, dynamic>? _settings;
  @override
  Map<String, dynamic>? get settings {
    final value = _settings;
    if (value == null) return null;
    if (_settings is EqualUnmodifiableMapView) return _settings;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  String toString() {
    return 'Greenhouse(id: $id, name: $name, location: $location, status: $status, temperature: $temperature, humidity: $humidity, lightLevel: $lightLevel, soilMoisture: $soilMoisture, sensors: $sensors, lastUpdated: $lastUpdated, description: $description, settings: $settings)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GreenhouseImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.temperature, temperature) ||
                other.temperature == temperature) &&
            (identical(other.humidity, humidity) ||
                other.humidity == humidity) &&
            (identical(other.lightLevel, lightLevel) ||
                other.lightLevel == lightLevel) &&
            (identical(other.soilMoisture, soilMoisture) ||
                other.soilMoisture == soilMoisture) &&
            const DeepCollectionEquality().equals(other._sensors, _sensors) &&
            (identical(other.lastUpdated, lastUpdated) ||
                other.lastUpdated == lastUpdated) &&
            (identical(other.description, description) ||
                other.description == description) &&
            const DeepCollectionEquality().equals(other._settings, _settings));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      name,
      location,
      status,
      temperature,
      humidity,
      lightLevel,
      soilMoisture,
      const DeepCollectionEquality().hash(_sensors),
      lastUpdated,
      description,
      const DeepCollectionEquality().hash(_settings));

  /// Create a copy of Greenhouse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GreenhouseImplCopyWith<_$GreenhouseImpl> get copyWith =>
      __$$GreenhouseImplCopyWithImpl<_$GreenhouseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GreenhouseImplToJson(
      this,
    );
  }
}

abstract class _Greenhouse implements Greenhouse {
  const factory _Greenhouse(
      {required final String id,
      required final String name,
      required final String location,
      required final GreenhouseStatus status,
      required final double temperature,
      required final double humidity,
      required final double lightLevel,
      required final double soilMoisture,
      required final List<Sensor> sensors,
      required final DateTime lastUpdated,
      final String? description,
      final Map<String, dynamic>? settings}) = _$GreenhouseImpl;

  factory _Greenhouse.fromJson(Map<String, dynamic> json) =
      _$GreenhouseImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get location;
  @override
  GreenhouseStatus get status;
  @override
  double get temperature;
  @override
  double get humidity;
  @override
  double get lightLevel;
  @override
  double get soilMoisture;
  @override
  List<Sensor> get sensors;
  @override
  DateTime get lastUpdated;
  @override
  String? get description;
  @override
  Map<String, dynamic>? get settings;

  /// Create a copy of Greenhouse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GreenhouseImplCopyWith<_$GreenhouseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Sensor _$SensorFromJson(Map<String, dynamic> json) {
  return _Sensor.fromJson(json);
}

/// @nodoc
mixin _$Sensor {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  SensorType get type => throw _privateConstructorUsedError;
  double get value => throw _privateConstructorUsedError;
  String get unit => throw _privateConstructorUsedError;
  bool get isActive => throw _privateConstructorUsedError;
  DateTime get lastReading => throw _privateConstructorUsedError;
  String? get location => throw _privateConstructorUsedError;

  /// Serializes this Sensor to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Sensor
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SensorCopyWith<Sensor> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SensorCopyWith<$Res> {
  factory $SensorCopyWith(Sensor value, $Res Function(Sensor) then) =
      _$SensorCopyWithImpl<$Res, Sensor>;
  @useResult
  $Res call(
      {String id,
      String name,
      SensorType type,
      double value,
      String unit,
      bool isActive,
      DateTime lastReading,
      String? location});
}

/// @nodoc
class _$SensorCopyWithImpl<$Res, $Val extends Sensor>
    implements $SensorCopyWith<$Res> {
  _$SensorCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Sensor
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? type = null,
    Object? value = null,
    Object? unit = null,
    Object? isActive = null,
    Object? lastReading = null,
    Object? location = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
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
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      lastReading: null == lastReading
          ? _value.lastReading
          : lastReading // ignore: cast_nullable_to_non_nullable
              as DateTime,
      location: freezed == location
          ? _value.location
          : location // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SensorImplCopyWith<$Res> implements $SensorCopyWith<$Res> {
  factory _$$SensorImplCopyWith(
          _$SensorImpl value, $Res Function(_$SensorImpl) then) =
      __$$SensorImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String name,
      SensorType type,
      double value,
      String unit,
      bool isActive,
      DateTime lastReading,
      String? location});
}

/// @nodoc
class __$$SensorImplCopyWithImpl<$Res>
    extends _$SensorCopyWithImpl<$Res, _$SensorImpl>
    implements _$$SensorImplCopyWith<$Res> {
  __$$SensorImplCopyWithImpl(
      _$SensorImpl _value, $Res Function(_$SensorImpl) _then)
      : super(_value, _then);

  /// Create a copy of Sensor
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? type = null,
    Object? value = null,
    Object? unit = null,
    Object? isActive = null,
    Object? lastReading = null,
    Object? location = freezed,
  }) {
    return _then(_$SensorImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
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
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      lastReading: null == lastReading
          ? _value.lastReading
          : lastReading // ignore: cast_nullable_to_non_nullable
              as DateTime,
      location: freezed == location
          ? _value.location
          : location // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SensorImpl implements _Sensor {
  const _$SensorImpl(
      {required this.id,
      required this.name,
      required this.type,
      required this.value,
      required this.unit,
      required this.isActive,
      required this.lastReading,
      this.location});

  factory _$SensorImpl.fromJson(Map<String, dynamic> json) =>
      _$$SensorImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final SensorType type;
  @override
  final double value;
  @override
  final String unit;
  @override
  final bool isActive;
  @override
  final DateTime lastReading;
  @override
  final String? location;

  @override
  String toString() {
    return 'Sensor(id: $id, name: $name, type: $type, value: $value, unit: $unit, isActive: $isActive, lastReading: $lastReading, location: $location)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SensorImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.value, value) || other.value == value) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.lastReading, lastReading) ||
                other.lastReading == lastReading) &&
            (identical(other.location, location) ||
                other.location == location));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, type, value, unit,
      isActive, lastReading, location);

  /// Create a copy of Sensor
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SensorImplCopyWith<_$SensorImpl> get copyWith =>
      __$$SensorImplCopyWithImpl<_$SensorImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SensorImplToJson(
      this,
    );
  }
}

abstract class _Sensor implements Sensor {
  const factory _Sensor(
      {required final String id,
      required final String name,
      required final SensorType type,
      required final double value,
      required final String unit,
      required final bool isActive,
      required final DateTime lastReading,
      final String? location}) = _$SensorImpl;

  factory _Sensor.fromJson(Map<String, dynamic> json) = _$SensorImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  SensorType get type;
  @override
  double get value;
  @override
  String get unit;
  @override
  bool get isActive;
  @override
  DateTime get lastReading;
  @override
  String? get location;

  /// Create a copy of Sensor
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SensorImplCopyWith<_$SensorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$GreenhouseState {
  List<Greenhouse> get greenhouses => throw _privateConstructorUsedError;
  bool get isLoading => throw _privateConstructorUsedError;
  String? get error => throw _privateConstructorUsedError;
  Greenhouse? get selectedGreenhouse => throw _privateConstructorUsedError;

  /// Create a copy of GreenhouseState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GreenhouseStateCopyWith<GreenhouseState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GreenhouseStateCopyWith<$Res> {
  factory $GreenhouseStateCopyWith(
          GreenhouseState value, $Res Function(GreenhouseState) then) =
      _$GreenhouseStateCopyWithImpl<$Res, GreenhouseState>;
  @useResult
  $Res call(
      {List<Greenhouse> greenhouses,
      bool isLoading,
      String? error,
      Greenhouse? selectedGreenhouse});

  $GreenhouseCopyWith<$Res>? get selectedGreenhouse;
}

/// @nodoc
class _$GreenhouseStateCopyWithImpl<$Res, $Val extends GreenhouseState>
    implements $GreenhouseStateCopyWith<$Res> {
  _$GreenhouseStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GreenhouseState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? greenhouses = null,
    Object? isLoading = null,
    Object? error = freezed,
    Object? selectedGreenhouse = freezed,
  }) {
    return _then(_value.copyWith(
      greenhouses: null == greenhouses
          ? _value.greenhouses
          : greenhouses // ignore: cast_nullable_to_non_nullable
              as List<Greenhouse>,
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
      selectedGreenhouse: freezed == selectedGreenhouse
          ? _value.selectedGreenhouse
          : selectedGreenhouse // ignore: cast_nullable_to_non_nullable
              as Greenhouse?,
    ) as $Val);
  }

  /// Create a copy of GreenhouseState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $GreenhouseCopyWith<$Res>? get selectedGreenhouse {
    if (_value.selectedGreenhouse == null) {
      return null;
    }

    return $GreenhouseCopyWith<$Res>(_value.selectedGreenhouse!, (value) {
      return _then(_value.copyWith(selectedGreenhouse: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$GreenhouseStateImplCopyWith<$Res>
    implements $GreenhouseStateCopyWith<$Res> {
  factory _$$GreenhouseStateImplCopyWith(_$GreenhouseStateImpl value,
          $Res Function(_$GreenhouseStateImpl) then) =
      __$$GreenhouseStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {List<Greenhouse> greenhouses,
      bool isLoading,
      String? error,
      Greenhouse? selectedGreenhouse});

  @override
  $GreenhouseCopyWith<$Res>? get selectedGreenhouse;
}

/// @nodoc
class __$$GreenhouseStateImplCopyWithImpl<$Res>
    extends _$GreenhouseStateCopyWithImpl<$Res, _$GreenhouseStateImpl>
    implements _$$GreenhouseStateImplCopyWith<$Res> {
  __$$GreenhouseStateImplCopyWithImpl(
      _$GreenhouseStateImpl _value, $Res Function(_$GreenhouseStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of GreenhouseState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? greenhouses = null,
    Object? isLoading = null,
    Object? error = freezed,
    Object? selectedGreenhouse = freezed,
  }) {
    return _then(_$GreenhouseStateImpl(
      greenhouses: null == greenhouses
          ? _value._greenhouses
          : greenhouses // ignore: cast_nullable_to_non_nullable
              as List<Greenhouse>,
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
      selectedGreenhouse: freezed == selectedGreenhouse
          ? _value.selectedGreenhouse
          : selectedGreenhouse // ignore: cast_nullable_to_non_nullable
              as Greenhouse?,
    ));
  }
}

/// @nodoc

class _$GreenhouseStateImpl implements _GreenhouseState {
  const _$GreenhouseStateImpl(
      {final List<Greenhouse> greenhouses = const [],
      this.isLoading = false,
      this.error,
      this.selectedGreenhouse})
      : _greenhouses = greenhouses;

  final List<Greenhouse> _greenhouses;
  @override
  @JsonKey()
  List<Greenhouse> get greenhouses {
    if (_greenhouses is EqualUnmodifiableListView) return _greenhouses;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_greenhouses);
  }

  @override
  @JsonKey()
  final bool isLoading;
  @override
  final String? error;
  @override
  final Greenhouse? selectedGreenhouse;

  @override
  String toString() {
    return 'GreenhouseState(greenhouses: $greenhouses, isLoading: $isLoading, error: $error, selectedGreenhouse: $selectedGreenhouse)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GreenhouseStateImpl &&
            const DeepCollectionEquality()
                .equals(other._greenhouses, _greenhouses) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.selectedGreenhouse, selectedGreenhouse) ||
                other.selectedGreenhouse == selectedGreenhouse));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_greenhouses),
      isLoading,
      error,
      selectedGreenhouse);

  /// Create a copy of GreenhouseState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GreenhouseStateImplCopyWith<_$GreenhouseStateImpl> get copyWith =>
      __$$GreenhouseStateImplCopyWithImpl<_$GreenhouseStateImpl>(
          this, _$identity);
}

abstract class _GreenhouseState implements GreenhouseState {
  const factory _GreenhouseState(
      {final List<Greenhouse> greenhouses,
      final bool isLoading,
      final String? error,
      final Greenhouse? selectedGreenhouse}) = _$GreenhouseStateImpl;

  @override
  List<Greenhouse> get greenhouses;
  @override
  bool get isLoading;
  @override
  String? get error;
  @override
  Greenhouse? get selectedGreenhouse;

  /// Create a copy of GreenhouseState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GreenhouseStateImplCopyWith<_$GreenhouseStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
