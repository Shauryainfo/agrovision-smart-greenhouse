// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ai_assistant_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CropAnalysis _$CropAnalysisFromJson(Map<String, dynamic> json) {
  return _CropAnalysis.fromJson(json);
}

/// @nodoc
mixin _$CropAnalysis {
  String get id => throw _privateConstructorUsedError;
  String get cropName => throw _privateConstructorUsedError;
  String get greenhouseId => throw _privateConstructorUsedError;
  String get greenhouseName => throw _privateConstructorUsedError;
  DateTime get analysisDate => throw _privateConstructorUsedError;
  double get healthScore => throw _privateConstructorUsedError;
  double get growthRate => throw _privateConstructorUsedError;
  double get nutrientLevel => throw _privateConstructorUsedError;
  double get waterEfficiency => throw _privateConstructorUsedError;
  List<CropRecommendation> get recommendations =>
      throw _privateConstructorUsedError;
  List<CropIssue> get issues => throw _privateConstructorUsedError;
  Map<String, double> get sensorReadings => throw _privateConstructorUsedError;

  /// Serializes this CropAnalysis to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CropAnalysis
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CropAnalysisCopyWith<CropAnalysis> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CropAnalysisCopyWith<$Res> {
  factory $CropAnalysisCopyWith(
          CropAnalysis value, $Res Function(CropAnalysis) then) =
      _$CropAnalysisCopyWithImpl<$Res, CropAnalysis>;
  @useResult
  $Res call(
      {String id,
      String cropName,
      String greenhouseId,
      String greenhouseName,
      DateTime analysisDate,
      double healthScore,
      double growthRate,
      double nutrientLevel,
      double waterEfficiency,
      List<CropRecommendation> recommendations,
      List<CropIssue> issues,
      Map<String, double> sensorReadings});
}

/// @nodoc
class _$CropAnalysisCopyWithImpl<$Res, $Val extends CropAnalysis>
    implements $CropAnalysisCopyWith<$Res> {
  _$CropAnalysisCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CropAnalysis
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? cropName = null,
    Object? greenhouseId = null,
    Object? greenhouseName = null,
    Object? analysisDate = null,
    Object? healthScore = null,
    Object? growthRate = null,
    Object? nutrientLevel = null,
    Object? waterEfficiency = null,
    Object? recommendations = null,
    Object? issues = null,
    Object? sensorReadings = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      cropName: null == cropName
          ? _value.cropName
          : cropName // ignore: cast_nullable_to_non_nullable
              as String,
      greenhouseId: null == greenhouseId
          ? _value.greenhouseId
          : greenhouseId // ignore: cast_nullable_to_non_nullable
              as String,
      greenhouseName: null == greenhouseName
          ? _value.greenhouseName
          : greenhouseName // ignore: cast_nullable_to_non_nullable
              as String,
      analysisDate: null == analysisDate
          ? _value.analysisDate
          : analysisDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      healthScore: null == healthScore
          ? _value.healthScore
          : healthScore // ignore: cast_nullable_to_non_nullable
              as double,
      growthRate: null == growthRate
          ? _value.growthRate
          : growthRate // ignore: cast_nullable_to_non_nullable
              as double,
      nutrientLevel: null == nutrientLevel
          ? _value.nutrientLevel
          : nutrientLevel // ignore: cast_nullable_to_non_nullable
              as double,
      waterEfficiency: null == waterEfficiency
          ? _value.waterEfficiency
          : waterEfficiency // ignore: cast_nullable_to_non_nullable
              as double,
      recommendations: null == recommendations
          ? _value.recommendations
          : recommendations // ignore: cast_nullable_to_non_nullable
              as List<CropRecommendation>,
      issues: null == issues
          ? _value.issues
          : issues // ignore: cast_nullable_to_non_nullable
              as List<CropIssue>,
      sensorReadings: null == sensorReadings
          ? _value.sensorReadings
          : sensorReadings // ignore: cast_nullable_to_non_nullable
              as Map<String, double>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CropAnalysisImplCopyWith<$Res>
    implements $CropAnalysisCopyWith<$Res> {
  factory _$$CropAnalysisImplCopyWith(
          _$CropAnalysisImpl value, $Res Function(_$CropAnalysisImpl) then) =
      __$$CropAnalysisImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String cropName,
      String greenhouseId,
      String greenhouseName,
      DateTime analysisDate,
      double healthScore,
      double growthRate,
      double nutrientLevel,
      double waterEfficiency,
      List<CropRecommendation> recommendations,
      List<CropIssue> issues,
      Map<String, double> sensorReadings});
}

/// @nodoc
class __$$CropAnalysisImplCopyWithImpl<$Res>
    extends _$CropAnalysisCopyWithImpl<$Res, _$CropAnalysisImpl>
    implements _$$CropAnalysisImplCopyWith<$Res> {
  __$$CropAnalysisImplCopyWithImpl(
      _$CropAnalysisImpl _value, $Res Function(_$CropAnalysisImpl) _then)
      : super(_value, _then);

  /// Create a copy of CropAnalysis
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? cropName = null,
    Object? greenhouseId = null,
    Object? greenhouseName = null,
    Object? analysisDate = null,
    Object? healthScore = null,
    Object? growthRate = null,
    Object? nutrientLevel = null,
    Object? waterEfficiency = null,
    Object? recommendations = null,
    Object? issues = null,
    Object? sensorReadings = null,
  }) {
    return _then(_$CropAnalysisImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      cropName: null == cropName
          ? _value.cropName
          : cropName // ignore: cast_nullable_to_non_nullable
              as String,
      greenhouseId: null == greenhouseId
          ? _value.greenhouseId
          : greenhouseId // ignore: cast_nullable_to_non_nullable
              as String,
      greenhouseName: null == greenhouseName
          ? _value.greenhouseName
          : greenhouseName // ignore: cast_nullable_to_non_nullable
              as String,
      analysisDate: null == analysisDate
          ? _value.analysisDate
          : analysisDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      healthScore: null == healthScore
          ? _value.healthScore
          : healthScore // ignore: cast_nullable_to_non_nullable
              as double,
      growthRate: null == growthRate
          ? _value.growthRate
          : growthRate // ignore: cast_nullable_to_non_nullable
              as double,
      nutrientLevel: null == nutrientLevel
          ? _value.nutrientLevel
          : nutrientLevel // ignore: cast_nullable_to_non_nullable
              as double,
      waterEfficiency: null == waterEfficiency
          ? _value.waterEfficiency
          : waterEfficiency // ignore: cast_nullable_to_non_nullable
              as double,
      recommendations: null == recommendations
          ? _value._recommendations
          : recommendations // ignore: cast_nullable_to_non_nullable
              as List<CropRecommendation>,
      issues: null == issues
          ? _value._issues
          : issues // ignore: cast_nullable_to_non_nullable
              as List<CropIssue>,
      sensorReadings: null == sensorReadings
          ? _value._sensorReadings
          : sensorReadings // ignore: cast_nullable_to_non_nullable
              as Map<String, double>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CropAnalysisImpl implements _CropAnalysis {
  const _$CropAnalysisImpl(
      {required this.id,
      required this.cropName,
      required this.greenhouseId,
      required this.greenhouseName,
      required this.analysisDate,
      required this.healthScore,
      required this.growthRate,
      required this.nutrientLevel,
      required this.waterEfficiency,
      required final List<CropRecommendation> recommendations,
      required final List<CropIssue> issues,
      required final Map<String, double> sensorReadings})
      : _recommendations = recommendations,
        _issues = issues,
        _sensorReadings = sensorReadings;

  factory _$CropAnalysisImpl.fromJson(Map<String, dynamic> json) =>
      _$$CropAnalysisImplFromJson(json);

  @override
  final String id;
  @override
  final String cropName;
  @override
  final String greenhouseId;
  @override
  final String greenhouseName;
  @override
  final DateTime analysisDate;
  @override
  final double healthScore;
  @override
  final double growthRate;
  @override
  final double nutrientLevel;
  @override
  final double waterEfficiency;
  final List<CropRecommendation> _recommendations;
  @override
  List<CropRecommendation> get recommendations {
    if (_recommendations is EqualUnmodifiableListView) return _recommendations;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_recommendations);
  }

  final List<CropIssue> _issues;
  @override
  List<CropIssue> get issues {
    if (_issues is EqualUnmodifiableListView) return _issues;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_issues);
  }

  final Map<String, double> _sensorReadings;
  @override
  Map<String, double> get sensorReadings {
    if (_sensorReadings is EqualUnmodifiableMapView) return _sensorReadings;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_sensorReadings);
  }

  @override
  String toString() {
    return 'CropAnalysis(id: $id, cropName: $cropName, greenhouseId: $greenhouseId, greenhouseName: $greenhouseName, analysisDate: $analysisDate, healthScore: $healthScore, growthRate: $growthRate, nutrientLevel: $nutrientLevel, waterEfficiency: $waterEfficiency, recommendations: $recommendations, issues: $issues, sensorReadings: $sensorReadings)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CropAnalysisImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.cropName, cropName) ||
                other.cropName == cropName) &&
            (identical(other.greenhouseId, greenhouseId) ||
                other.greenhouseId == greenhouseId) &&
            (identical(other.greenhouseName, greenhouseName) ||
                other.greenhouseName == greenhouseName) &&
            (identical(other.analysisDate, analysisDate) ||
                other.analysisDate == analysisDate) &&
            (identical(other.healthScore, healthScore) ||
                other.healthScore == healthScore) &&
            (identical(other.growthRate, growthRate) ||
                other.growthRate == growthRate) &&
            (identical(other.nutrientLevel, nutrientLevel) ||
                other.nutrientLevel == nutrientLevel) &&
            (identical(other.waterEfficiency, waterEfficiency) ||
                other.waterEfficiency == waterEfficiency) &&
            const DeepCollectionEquality()
                .equals(other._recommendations, _recommendations) &&
            const DeepCollectionEquality().equals(other._issues, _issues) &&
            const DeepCollectionEquality()
                .equals(other._sensorReadings, _sensorReadings));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      cropName,
      greenhouseId,
      greenhouseName,
      analysisDate,
      healthScore,
      growthRate,
      nutrientLevel,
      waterEfficiency,
      const DeepCollectionEquality().hash(_recommendations),
      const DeepCollectionEquality().hash(_issues),
      const DeepCollectionEquality().hash(_sensorReadings));

  /// Create a copy of CropAnalysis
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CropAnalysisImplCopyWith<_$CropAnalysisImpl> get copyWith =>
      __$$CropAnalysisImplCopyWithImpl<_$CropAnalysisImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CropAnalysisImplToJson(
      this,
    );
  }
}

abstract class _CropAnalysis implements CropAnalysis {
  const factory _CropAnalysis(
      {required final String id,
      required final String cropName,
      required final String greenhouseId,
      required final String greenhouseName,
      required final DateTime analysisDate,
      required final double healthScore,
      required final double growthRate,
      required final double nutrientLevel,
      required final double waterEfficiency,
      required final List<CropRecommendation> recommendations,
      required final List<CropIssue> issues,
      required final Map<String, double> sensorReadings}) = _$CropAnalysisImpl;

  factory _CropAnalysis.fromJson(Map<String, dynamic> json) =
      _$CropAnalysisImpl.fromJson;

  @override
  String get id;
  @override
  String get cropName;
  @override
  String get greenhouseId;
  @override
  String get greenhouseName;
  @override
  DateTime get analysisDate;
  @override
  double get healthScore;
  @override
  double get growthRate;
  @override
  double get nutrientLevel;
  @override
  double get waterEfficiency;
  @override
  List<CropRecommendation> get recommendations;
  @override
  List<CropIssue> get issues;
  @override
  Map<String, double> get sensorReadings;

  /// Create a copy of CropAnalysis
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CropAnalysisImplCopyWith<_$CropAnalysisImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CropRecommendation _$CropRecommendationFromJson(Map<String, dynamic> json) {
  return _CropRecommendation.fromJson(json);
}

/// @nodoc
mixin _$CropRecommendation {
  String get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  RecommendationType get type => throw _privateConstructorUsedError;
  RecommendationPriority get priority => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  bool? get isImplemented => throw _privateConstructorUsedError;
  DateTime? get implementedAt => throw _privateConstructorUsedError;

  /// Serializes this CropRecommendation to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CropRecommendation
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CropRecommendationCopyWith<CropRecommendation> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CropRecommendationCopyWith<$Res> {
  factory $CropRecommendationCopyWith(
          CropRecommendation value, $Res Function(CropRecommendation) then) =
      _$CropRecommendationCopyWithImpl<$Res, CropRecommendation>;
  @useResult
  $Res call(
      {String id,
      String title,
      String description,
      RecommendationType type,
      RecommendationPriority priority,
      DateTime createdAt,
      bool? isImplemented,
      DateTime? implementedAt});
}

/// @nodoc
class _$CropRecommendationCopyWithImpl<$Res, $Val extends CropRecommendation>
    implements $CropRecommendationCopyWith<$Res> {
  _$CropRecommendationCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CropRecommendation
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? description = null,
    Object? type = null,
    Object? priority = null,
    Object? createdAt = null,
    Object? isImplemented = freezed,
    Object? implementedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as RecommendationType,
      priority: null == priority
          ? _value.priority
          : priority // ignore: cast_nullable_to_non_nullable
              as RecommendationPriority,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      isImplemented: freezed == isImplemented
          ? _value.isImplemented
          : isImplemented // ignore: cast_nullable_to_non_nullable
              as bool?,
      implementedAt: freezed == implementedAt
          ? _value.implementedAt
          : implementedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CropRecommendationImplCopyWith<$Res>
    implements $CropRecommendationCopyWith<$Res> {
  factory _$$CropRecommendationImplCopyWith(_$CropRecommendationImpl value,
          $Res Function(_$CropRecommendationImpl) then) =
      __$$CropRecommendationImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String title,
      String description,
      RecommendationType type,
      RecommendationPriority priority,
      DateTime createdAt,
      bool? isImplemented,
      DateTime? implementedAt});
}

/// @nodoc
class __$$CropRecommendationImplCopyWithImpl<$Res>
    extends _$CropRecommendationCopyWithImpl<$Res, _$CropRecommendationImpl>
    implements _$$CropRecommendationImplCopyWith<$Res> {
  __$$CropRecommendationImplCopyWithImpl(_$CropRecommendationImpl _value,
      $Res Function(_$CropRecommendationImpl) _then)
      : super(_value, _then);

  /// Create a copy of CropRecommendation
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? description = null,
    Object? type = null,
    Object? priority = null,
    Object? createdAt = null,
    Object? isImplemented = freezed,
    Object? implementedAt = freezed,
  }) {
    return _then(_$CropRecommendationImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as RecommendationType,
      priority: null == priority
          ? _value.priority
          : priority // ignore: cast_nullable_to_non_nullable
              as RecommendationPriority,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      isImplemented: freezed == isImplemented
          ? _value.isImplemented
          : isImplemented // ignore: cast_nullable_to_non_nullable
              as bool?,
      implementedAt: freezed == implementedAt
          ? _value.implementedAt
          : implementedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CropRecommendationImpl implements _CropRecommendation {
  const _$CropRecommendationImpl(
      {required this.id,
      required this.title,
      required this.description,
      required this.type,
      required this.priority,
      required this.createdAt,
      this.isImplemented,
      this.implementedAt});

  factory _$CropRecommendationImpl.fromJson(Map<String, dynamic> json) =>
      _$$CropRecommendationImplFromJson(json);

  @override
  final String id;
  @override
  final String title;
  @override
  final String description;
  @override
  final RecommendationType type;
  @override
  final RecommendationPriority priority;
  @override
  final DateTime createdAt;
  @override
  final bool? isImplemented;
  @override
  final DateTime? implementedAt;

  @override
  String toString() {
    return 'CropRecommendation(id: $id, title: $title, description: $description, type: $type, priority: $priority, createdAt: $createdAt, isImplemented: $isImplemented, implementedAt: $implementedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CropRecommendationImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.priority, priority) ||
                other.priority == priority) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.isImplemented, isImplemented) ||
                other.isImplemented == isImplemented) &&
            (identical(other.implementedAt, implementedAt) ||
                other.implementedAt == implementedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, title, description, type,
      priority, createdAt, isImplemented, implementedAt);

  /// Create a copy of CropRecommendation
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CropRecommendationImplCopyWith<_$CropRecommendationImpl> get copyWith =>
      __$$CropRecommendationImplCopyWithImpl<_$CropRecommendationImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CropRecommendationImplToJson(
      this,
    );
  }
}

abstract class _CropRecommendation implements CropRecommendation {
  const factory _CropRecommendation(
      {required final String id,
      required final String title,
      required final String description,
      required final RecommendationType type,
      required final RecommendationPriority priority,
      required final DateTime createdAt,
      final bool? isImplemented,
      final DateTime? implementedAt}) = _$CropRecommendationImpl;

  factory _CropRecommendation.fromJson(Map<String, dynamic> json) =
      _$CropRecommendationImpl.fromJson;

  @override
  String get id;
  @override
  String get title;
  @override
  String get description;
  @override
  RecommendationType get type;
  @override
  RecommendationPriority get priority;
  @override
  DateTime get createdAt;
  @override
  bool? get isImplemented;
  @override
  DateTime? get implementedAt;

  /// Create a copy of CropRecommendation
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CropRecommendationImplCopyWith<_$CropRecommendationImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CropIssue _$CropIssueFromJson(Map<String, dynamic> json) {
  return _CropIssue.fromJson(json);
}

/// @nodoc
mixin _$CropIssue {
  String get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  IssueSeverity get severity => throw _privateConstructorUsedError;
  IssueType get type => throw _privateConstructorUsedError;
  DateTime get detectedAt => throw _privateConstructorUsedError;
  double get confidence => throw _privateConstructorUsedError;
  String? get imageUrl => throw _privateConstructorUsedError;
  List<String>? get symptoms => throw _privateConstructorUsedError;
  List<String>? get solutions => throw _privateConstructorUsedError;

  /// Serializes this CropIssue to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CropIssue
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CropIssueCopyWith<CropIssue> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CropIssueCopyWith<$Res> {
  factory $CropIssueCopyWith(CropIssue value, $Res Function(CropIssue) then) =
      _$CropIssueCopyWithImpl<$Res, CropIssue>;
  @useResult
  $Res call(
      {String id,
      String title,
      String description,
      IssueSeverity severity,
      IssueType type,
      DateTime detectedAt,
      double confidence,
      String? imageUrl,
      List<String>? symptoms,
      List<String>? solutions});
}

/// @nodoc
class _$CropIssueCopyWithImpl<$Res, $Val extends CropIssue>
    implements $CropIssueCopyWith<$Res> {
  _$CropIssueCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CropIssue
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? description = null,
    Object? severity = null,
    Object? type = null,
    Object? detectedAt = null,
    Object? confidence = null,
    Object? imageUrl = freezed,
    Object? symptoms = freezed,
    Object? solutions = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      severity: null == severity
          ? _value.severity
          : severity // ignore: cast_nullable_to_non_nullable
              as IssueSeverity,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as IssueType,
      detectedAt: null == detectedAt
          ? _value.detectedAt
          : detectedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      confidence: null == confidence
          ? _value.confidence
          : confidence // ignore: cast_nullable_to_non_nullable
              as double,
      imageUrl: freezed == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      symptoms: freezed == symptoms
          ? _value.symptoms
          : symptoms // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      solutions: freezed == solutions
          ? _value.solutions
          : solutions // ignore: cast_nullable_to_non_nullable
              as List<String>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CropIssueImplCopyWith<$Res>
    implements $CropIssueCopyWith<$Res> {
  factory _$$CropIssueImplCopyWith(
          _$CropIssueImpl value, $Res Function(_$CropIssueImpl) then) =
      __$$CropIssueImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String title,
      String description,
      IssueSeverity severity,
      IssueType type,
      DateTime detectedAt,
      double confidence,
      String? imageUrl,
      List<String>? symptoms,
      List<String>? solutions});
}

/// @nodoc
class __$$CropIssueImplCopyWithImpl<$Res>
    extends _$CropIssueCopyWithImpl<$Res, _$CropIssueImpl>
    implements _$$CropIssueImplCopyWith<$Res> {
  __$$CropIssueImplCopyWithImpl(
      _$CropIssueImpl _value, $Res Function(_$CropIssueImpl) _then)
      : super(_value, _then);

  /// Create a copy of CropIssue
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? description = null,
    Object? severity = null,
    Object? type = null,
    Object? detectedAt = null,
    Object? confidence = null,
    Object? imageUrl = freezed,
    Object? symptoms = freezed,
    Object? solutions = freezed,
  }) {
    return _then(_$CropIssueImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      severity: null == severity
          ? _value.severity
          : severity // ignore: cast_nullable_to_non_nullable
              as IssueSeverity,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as IssueType,
      detectedAt: null == detectedAt
          ? _value.detectedAt
          : detectedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      confidence: null == confidence
          ? _value.confidence
          : confidence // ignore: cast_nullable_to_non_nullable
              as double,
      imageUrl: freezed == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      symptoms: freezed == symptoms
          ? _value._symptoms
          : symptoms // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      solutions: freezed == solutions
          ? _value._solutions
          : solutions // ignore: cast_nullable_to_non_nullable
              as List<String>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CropIssueImpl implements _CropIssue {
  const _$CropIssueImpl(
      {required this.id,
      required this.title,
      required this.description,
      required this.severity,
      required this.type,
      required this.detectedAt,
      required this.confidence,
      this.imageUrl,
      final List<String>? symptoms,
      final List<String>? solutions})
      : _symptoms = symptoms,
        _solutions = solutions;

  factory _$CropIssueImpl.fromJson(Map<String, dynamic> json) =>
      _$$CropIssueImplFromJson(json);

  @override
  final String id;
  @override
  final String title;
  @override
  final String description;
  @override
  final IssueSeverity severity;
  @override
  final IssueType type;
  @override
  final DateTime detectedAt;
  @override
  final double confidence;
  @override
  final String? imageUrl;
  final List<String>? _symptoms;
  @override
  List<String>? get symptoms {
    final value = _symptoms;
    if (value == null) return null;
    if (_symptoms is EqualUnmodifiableListView) return _symptoms;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<String>? _solutions;
  @override
  List<String>? get solutions {
    final value = _solutions;
    if (value == null) return null;
    if (_solutions is EqualUnmodifiableListView) return _solutions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'CropIssue(id: $id, title: $title, description: $description, severity: $severity, type: $type, detectedAt: $detectedAt, confidence: $confidence, imageUrl: $imageUrl, symptoms: $symptoms, solutions: $solutions)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CropIssueImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.severity, severity) ||
                other.severity == severity) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.detectedAt, detectedAt) ||
                other.detectedAt == detectedAt) &&
            (identical(other.confidence, confidence) ||
                other.confidence == confidence) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            const DeepCollectionEquality().equals(other._symptoms, _symptoms) &&
            const DeepCollectionEquality()
                .equals(other._solutions, _solutions));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      title,
      description,
      severity,
      type,
      detectedAt,
      confidence,
      imageUrl,
      const DeepCollectionEquality().hash(_symptoms),
      const DeepCollectionEquality().hash(_solutions));

  /// Create a copy of CropIssue
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CropIssueImplCopyWith<_$CropIssueImpl> get copyWith =>
      __$$CropIssueImplCopyWithImpl<_$CropIssueImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CropIssueImplToJson(
      this,
    );
  }
}

abstract class _CropIssue implements CropIssue {
  const factory _CropIssue(
      {required final String id,
      required final String title,
      required final String description,
      required final IssueSeverity severity,
      required final IssueType type,
      required final DateTime detectedAt,
      required final double confidence,
      final String? imageUrl,
      final List<String>? symptoms,
      final List<String>? solutions}) = _$CropIssueImpl;

  factory _CropIssue.fromJson(Map<String, dynamic> json) =
      _$CropIssueImpl.fromJson;

  @override
  String get id;
  @override
  String get title;
  @override
  String get description;
  @override
  IssueSeverity get severity;
  @override
  IssueType get type;
  @override
  DateTime get detectedAt;
  @override
  double get confidence;
  @override
  String? get imageUrl;
  @override
  List<String>? get symptoms;
  @override
  List<String>? get solutions;

  /// Create a copy of CropIssue
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CropIssueImplCopyWith<_$CropIssueImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DiseaseDetection _$DiseaseDetectionFromJson(Map<String, dynamic> json) {
  return _DiseaseDetection.fromJson(json);
}

/// @nodoc
mixin _$DiseaseDetection {
  String get id => throw _privateConstructorUsedError;
  String get cropName => throw _privateConstructorUsedError;
  String get greenhouseId => throw _privateConstructorUsedError;
  DateTime get detectionDate => throw _privateConstructorUsedError;
  List<DetectedDisease> get detectedDiseases =>
      throw _privateConstructorUsedError;
  double get overallHealthScore => throw _privateConstructorUsedError;
  String get imageUrl => throw _privateConstructorUsedError;
  double get confidence => throw _privateConstructorUsedError;
  List<String> get recommendations => throw _privateConstructorUsedError;

  /// Serializes this DiseaseDetection to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DiseaseDetection
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DiseaseDetectionCopyWith<DiseaseDetection> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DiseaseDetectionCopyWith<$Res> {
  factory $DiseaseDetectionCopyWith(
          DiseaseDetection value, $Res Function(DiseaseDetection) then) =
      _$DiseaseDetectionCopyWithImpl<$Res, DiseaseDetection>;
  @useResult
  $Res call(
      {String id,
      String cropName,
      String greenhouseId,
      DateTime detectionDate,
      List<DetectedDisease> detectedDiseases,
      double overallHealthScore,
      String imageUrl,
      double confidence,
      List<String> recommendations});
}

/// @nodoc
class _$DiseaseDetectionCopyWithImpl<$Res, $Val extends DiseaseDetection>
    implements $DiseaseDetectionCopyWith<$Res> {
  _$DiseaseDetectionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DiseaseDetection
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? cropName = null,
    Object? greenhouseId = null,
    Object? detectionDate = null,
    Object? detectedDiseases = null,
    Object? overallHealthScore = null,
    Object? imageUrl = null,
    Object? confidence = null,
    Object? recommendations = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      cropName: null == cropName
          ? _value.cropName
          : cropName // ignore: cast_nullable_to_non_nullable
              as String,
      greenhouseId: null == greenhouseId
          ? _value.greenhouseId
          : greenhouseId // ignore: cast_nullable_to_non_nullable
              as String,
      detectionDate: null == detectionDate
          ? _value.detectionDate
          : detectionDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      detectedDiseases: null == detectedDiseases
          ? _value.detectedDiseases
          : detectedDiseases // ignore: cast_nullable_to_non_nullable
              as List<DetectedDisease>,
      overallHealthScore: null == overallHealthScore
          ? _value.overallHealthScore
          : overallHealthScore // ignore: cast_nullable_to_non_nullable
              as double,
      imageUrl: null == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String,
      confidence: null == confidence
          ? _value.confidence
          : confidence // ignore: cast_nullable_to_non_nullable
              as double,
      recommendations: null == recommendations
          ? _value.recommendations
          : recommendations // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DiseaseDetectionImplCopyWith<$Res>
    implements $DiseaseDetectionCopyWith<$Res> {
  factory _$$DiseaseDetectionImplCopyWith(_$DiseaseDetectionImpl value,
          $Res Function(_$DiseaseDetectionImpl) then) =
      __$$DiseaseDetectionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String cropName,
      String greenhouseId,
      DateTime detectionDate,
      List<DetectedDisease> detectedDiseases,
      double overallHealthScore,
      String imageUrl,
      double confidence,
      List<String> recommendations});
}

/// @nodoc
class __$$DiseaseDetectionImplCopyWithImpl<$Res>
    extends _$DiseaseDetectionCopyWithImpl<$Res, _$DiseaseDetectionImpl>
    implements _$$DiseaseDetectionImplCopyWith<$Res> {
  __$$DiseaseDetectionImplCopyWithImpl(_$DiseaseDetectionImpl _value,
      $Res Function(_$DiseaseDetectionImpl) _then)
      : super(_value, _then);

  /// Create a copy of DiseaseDetection
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? cropName = null,
    Object? greenhouseId = null,
    Object? detectionDate = null,
    Object? detectedDiseases = null,
    Object? overallHealthScore = null,
    Object? imageUrl = null,
    Object? confidence = null,
    Object? recommendations = null,
  }) {
    return _then(_$DiseaseDetectionImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      cropName: null == cropName
          ? _value.cropName
          : cropName // ignore: cast_nullable_to_non_nullable
              as String,
      greenhouseId: null == greenhouseId
          ? _value.greenhouseId
          : greenhouseId // ignore: cast_nullable_to_non_nullable
              as String,
      detectionDate: null == detectionDate
          ? _value.detectionDate
          : detectionDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      detectedDiseases: null == detectedDiseases
          ? _value._detectedDiseases
          : detectedDiseases // ignore: cast_nullable_to_non_nullable
              as List<DetectedDisease>,
      overallHealthScore: null == overallHealthScore
          ? _value.overallHealthScore
          : overallHealthScore // ignore: cast_nullable_to_non_nullable
              as double,
      imageUrl: null == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String,
      confidence: null == confidence
          ? _value.confidence
          : confidence // ignore: cast_nullable_to_non_nullable
              as double,
      recommendations: null == recommendations
          ? _value._recommendations
          : recommendations // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DiseaseDetectionImpl implements _DiseaseDetection {
  const _$DiseaseDetectionImpl(
      {required this.id,
      required this.cropName,
      required this.greenhouseId,
      required this.detectionDate,
      required final List<DetectedDisease> detectedDiseases,
      required this.overallHealthScore,
      required this.imageUrl,
      required this.confidence,
      required final List<String> recommendations})
      : _detectedDiseases = detectedDiseases,
        _recommendations = recommendations;

  factory _$DiseaseDetectionImpl.fromJson(Map<String, dynamic> json) =>
      _$$DiseaseDetectionImplFromJson(json);

  @override
  final String id;
  @override
  final String cropName;
  @override
  final String greenhouseId;
  @override
  final DateTime detectionDate;
  final List<DetectedDisease> _detectedDiseases;
  @override
  List<DetectedDisease> get detectedDiseases {
    if (_detectedDiseases is EqualUnmodifiableListView)
      return _detectedDiseases;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_detectedDiseases);
  }

  @override
  final double overallHealthScore;
  @override
  final String imageUrl;
  @override
  final double confidence;
  final List<String> _recommendations;
  @override
  List<String> get recommendations {
    if (_recommendations is EqualUnmodifiableListView) return _recommendations;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_recommendations);
  }

  @override
  String toString() {
    return 'DiseaseDetection(id: $id, cropName: $cropName, greenhouseId: $greenhouseId, detectionDate: $detectionDate, detectedDiseases: $detectedDiseases, overallHealthScore: $overallHealthScore, imageUrl: $imageUrl, confidence: $confidence, recommendations: $recommendations)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DiseaseDetectionImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.cropName, cropName) ||
                other.cropName == cropName) &&
            (identical(other.greenhouseId, greenhouseId) ||
                other.greenhouseId == greenhouseId) &&
            (identical(other.detectionDate, detectionDate) ||
                other.detectionDate == detectionDate) &&
            const DeepCollectionEquality()
                .equals(other._detectedDiseases, _detectedDiseases) &&
            (identical(other.overallHealthScore, overallHealthScore) ||
                other.overallHealthScore == overallHealthScore) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            (identical(other.confidence, confidence) ||
                other.confidence == confidence) &&
            const DeepCollectionEquality()
                .equals(other._recommendations, _recommendations));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      cropName,
      greenhouseId,
      detectionDate,
      const DeepCollectionEquality().hash(_detectedDiseases),
      overallHealthScore,
      imageUrl,
      confidence,
      const DeepCollectionEquality().hash(_recommendations));

  /// Create a copy of DiseaseDetection
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DiseaseDetectionImplCopyWith<_$DiseaseDetectionImpl> get copyWith =>
      __$$DiseaseDetectionImplCopyWithImpl<_$DiseaseDetectionImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DiseaseDetectionImplToJson(
      this,
    );
  }
}

abstract class _DiseaseDetection implements DiseaseDetection {
  const factory _DiseaseDetection(
      {required final String id,
      required final String cropName,
      required final String greenhouseId,
      required final DateTime detectionDate,
      required final List<DetectedDisease> detectedDiseases,
      required final double overallHealthScore,
      required final String imageUrl,
      required final double confidence,
      required final List<String> recommendations}) = _$DiseaseDetectionImpl;

  factory _DiseaseDetection.fromJson(Map<String, dynamic> json) =
      _$DiseaseDetectionImpl.fromJson;

  @override
  String get id;
  @override
  String get cropName;
  @override
  String get greenhouseId;
  @override
  DateTime get detectionDate;
  @override
  List<DetectedDisease> get detectedDiseases;
  @override
  double get overallHealthScore;
  @override
  String get imageUrl;
  @override
  double get confidence;
  @override
  List<String> get recommendations;

  /// Create a copy of DiseaseDetection
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DiseaseDetectionImplCopyWith<_$DiseaseDetectionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DetectedDisease _$DetectedDiseaseFromJson(Map<String, dynamic> json) {
  return _DetectedDisease.fromJson(json);
}

/// @nodoc
mixin _$DetectedDisease {
  String get name => throw _privateConstructorUsedError;
  String get scientificName => throw _privateConstructorUsedError;
  double get confidence => throw _privateConstructorUsedError;
  DiseaseSeverity get severity => throw _privateConstructorUsedError;
  List<String> get symptoms => throw _privateConstructorUsedError;
  List<String> get treatments => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String? get imageUrl => throw _privateConstructorUsedError;

  /// Serializes this DetectedDisease to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DetectedDisease
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DetectedDiseaseCopyWith<DetectedDisease> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DetectedDiseaseCopyWith<$Res> {
  factory $DetectedDiseaseCopyWith(
          DetectedDisease value, $Res Function(DetectedDisease) then) =
      _$DetectedDiseaseCopyWithImpl<$Res, DetectedDisease>;
  @useResult
  $Res call(
      {String name,
      String scientificName,
      double confidence,
      DiseaseSeverity severity,
      List<String> symptoms,
      List<String> treatments,
      String description,
      String? imageUrl});
}

/// @nodoc
class _$DetectedDiseaseCopyWithImpl<$Res, $Val extends DetectedDisease>
    implements $DetectedDiseaseCopyWith<$Res> {
  _$DetectedDiseaseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DetectedDisease
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? scientificName = null,
    Object? confidence = null,
    Object? severity = null,
    Object? symptoms = null,
    Object? treatments = null,
    Object? description = null,
    Object? imageUrl = freezed,
  }) {
    return _then(_value.copyWith(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      scientificName: null == scientificName
          ? _value.scientificName
          : scientificName // ignore: cast_nullable_to_non_nullable
              as String,
      confidence: null == confidence
          ? _value.confidence
          : confidence // ignore: cast_nullable_to_non_nullable
              as double,
      severity: null == severity
          ? _value.severity
          : severity // ignore: cast_nullable_to_non_nullable
              as DiseaseSeverity,
      symptoms: null == symptoms
          ? _value.symptoms
          : symptoms // ignore: cast_nullable_to_non_nullable
              as List<String>,
      treatments: null == treatments
          ? _value.treatments
          : treatments // ignore: cast_nullable_to_non_nullable
              as List<String>,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      imageUrl: freezed == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DetectedDiseaseImplCopyWith<$Res>
    implements $DetectedDiseaseCopyWith<$Res> {
  factory _$$DetectedDiseaseImplCopyWith(_$DetectedDiseaseImpl value,
          $Res Function(_$DetectedDiseaseImpl) then) =
      __$$DetectedDiseaseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String name,
      String scientificName,
      double confidence,
      DiseaseSeverity severity,
      List<String> symptoms,
      List<String> treatments,
      String description,
      String? imageUrl});
}

/// @nodoc
class __$$DetectedDiseaseImplCopyWithImpl<$Res>
    extends _$DetectedDiseaseCopyWithImpl<$Res, _$DetectedDiseaseImpl>
    implements _$$DetectedDiseaseImplCopyWith<$Res> {
  __$$DetectedDiseaseImplCopyWithImpl(
      _$DetectedDiseaseImpl _value, $Res Function(_$DetectedDiseaseImpl) _then)
      : super(_value, _then);

  /// Create a copy of DetectedDisease
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? scientificName = null,
    Object? confidence = null,
    Object? severity = null,
    Object? symptoms = null,
    Object? treatments = null,
    Object? description = null,
    Object? imageUrl = freezed,
  }) {
    return _then(_$DetectedDiseaseImpl(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      scientificName: null == scientificName
          ? _value.scientificName
          : scientificName // ignore: cast_nullable_to_non_nullable
              as String,
      confidence: null == confidence
          ? _value.confidence
          : confidence // ignore: cast_nullable_to_non_nullable
              as double,
      severity: null == severity
          ? _value.severity
          : severity // ignore: cast_nullable_to_non_nullable
              as DiseaseSeverity,
      symptoms: null == symptoms
          ? _value._symptoms
          : symptoms // ignore: cast_nullable_to_non_nullable
              as List<String>,
      treatments: null == treatments
          ? _value._treatments
          : treatments // ignore: cast_nullable_to_non_nullable
              as List<String>,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      imageUrl: freezed == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DetectedDiseaseImpl implements _DetectedDisease {
  const _$DetectedDiseaseImpl(
      {required this.name,
      required this.scientificName,
      required this.confidence,
      required this.severity,
      required final List<String> symptoms,
      required final List<String> treatments,
      required this.description,
      this.imageUrl})
      : _symptoms = symptoms,
        _treatments = treatments;

  factory _$DetectedDiseaseImpl.fromJson(Map<String, dynamic> json) =>
      _$$DetectedDiseaseImplFromJson(json);

  @override
  final String name;
  @override
  final String scientificName;
  @override
  final double confidence;
  @override
  final DiseaseSeverity severity;
  final List<String> _symptoms;
  @override
  List<String> get symptoms {
    if (_symptoms is EqualUnmodifiableListView) return _symptoms;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_symptoms);
  }

  final List<String> _treatments;
  @override
  List<String> get treatments {
    if (_treatments is EqualUnmodifiableListView) return _treatments;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_treatments);
  }

  @override
  final String description;
  @override
  final String? imageUrl;

  @override
  String toString() {
    return 'DetectedDisease(name: $name, scientificName: $scientificName, confidence: $confidence, severity: $severity, symptoms: $symptoms, treatments: $treatments, description: $description, imageUrl: $imageUrl)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DetectedDiseaseImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.scientificName, scientificName) ||
                other.scientificName == scientificName) &&
            (identical(other.confidence, confidence) ||
                other.confidence == confidence) &&
            (identical(other.severity, severity) ||
                other.severity == severity) &&
            const DeepCollectionEquality().equals(other._symptoms, _symptoms) &&
            const DeepCollectionEquality()
                .equals(other._treatments, _treatments) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      name,
      scientificName,
      confidence,
      severity,
      const DeepCollectionEquality().hash(_symptoms),
      const DeepCollectionEquality().hash(_treatments),
      description,
      imageUrl);

  /// Create a copy of DetectedDisease
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DetectedDiseaseImplCopyWith<_$DetectedDiseaseImpl> get copyWith =>
      __$$DetectedDiseaseImplCopyWithImpl<_$DetectedDiseaseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DetectedDiseaseImplToJson(
      this,
    );
  }
}

abstract class _DetectedDisease implements DetectedDisease {
  const factory _DetectedDisease(
      {required final String name,
      required final String scientificName,
      required final double confidence,
      required final DiseaseSeverity severity,
      required final List<String> symptoms,
      required final List<String> treatments,
      required final String description,
      final String? imageUrl}) = _$DetectedDiseaseImpl;

  factory _DetectedDisease.fromJson(Map<String, dynamic> json) =
      _$DetectedDiseaseImpl.fromJson;

  @override
  String get name;
  @override
  String get scientificName;
  @override
  double get confidence;
  @override
  DiseaseSeverity get severity;
  @override
  List<String> get symptoms;
  @override
  List<String> get treatments;
  @override
  String get description;
  @override
  String? get imageUrl;

  /// Create a copy of DetectedDisease
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DetectedDiseaseImplCopyWith<_$DetectedDiseaseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

YieldPrediction _$YieldPredictionFromJson(Map<String, dynamic> json) {
  return _YieldPrediction.fromJson(json);
}

/// @nodoc
mixin _$YieldPrediction {
  String get id => throw _privateConstructorUsedError;
  String get cropName => throw _privateConstructorUsedError;
  String get greenhouseId => throw _privateConstructorUsedError;
  DateTime get predictionDate => throw _privateConstructorUsedError;
  DateTime get harvestDate => throw _privateConstructorUsedError;
  double get predictedYield => throw _privateConstructorUsedError;
  double get confidence => throw _privateConstructorUsedError;
  List<YieldFactor> get factors => throw _privateConstructorUsedError;
  List<DataPoint> get historicalData => throw _privateConstructorUsedError;
  List<DataPoint> get predictedData => throw _privateConstructorUsedError;
  YieldTrend get trend => throw _privateConstructorUsedError;

  /// Serializes this YieldPrediction to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of YieldPrediction
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $YieldPredictionCopyWith<YieldPrediction> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $YieldPredictionCopyWith<$Res> {
  factory $YieldPredictionCopyWith(
          YieldPrediction value, $Res Function(YieldPrediction) then) =
      _$YieldPredictionCopyWithImpl<$Res, YieldPrediction>;
  @useResult
  $Res call(
      {String id,
      String cropName,
      String greenhouseId,
      DateTime predictionDate,
      DateTime harvestDate,
      double predictedYield,
      double confidence,
      List<YieldFactor> factors,
      List<DataPoint> historicalData,
      List<DataPoint> predictedData,
      YieldTrend trend});
}

/// @nodoc
class _$YieldPredictionCopyWithImpl<$Res, $Val extends YieldPrediction>
    implements $YieldPredictionCopyWith<$Res> {
  _$YieldPredictionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of YieldPrediction
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? cropName = null,
    Object? greenhouseId = null,
    Object? predictionDate = null,
    Object? harvestDate = null,
    Object? predictedYield = null,
    Object? confidence = null,
    Object? factors = null,
    Object? historicalData = null,
    Object? predictedData = null,
    Object? trend = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      cropName: null == cropName
          ? _value.cropName
          : cropName // ignore: cast_nullable_to_non_nullable
              as String,
      greenhouseId: null == greenhouseId
          ? _value.greenhouseId
          : greenhouseId // ignore: cast_nullable_to_non_nullable
              as String,
      predictionDate: null == predictionDate
          ? _value.predictionDate
          : predictionDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      harvestDate: null == harvestDate
          ? _value.harvestDate
          : harvestDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      predictedYield: null == predictedYield
          ? _value.predictedYield
          : predictedYield // ignore: cast_nullable_to_non_nullable
              as double,
      confidence: null == confidence
          ? _value.confidence
          : confidence // ignore: cast_nullable_to_non_nullable
              as double,
      factors: null == factors
          ? _value.factors
          : factors // ignore: cast_nullable_to_non_nullable
              as List<YieldFactor>,
      historicalData: null == historicalData
          ? _value.historicalData
          : historicalData // ignore: cast_nullable_to_non_nullable
              as List<DataPoint>,
      predictedData: null == predictedData
          ? _value.predictedData
          : predictedData // ignore: cast_nullable_to_non_nullable
              as List<DataPoint>,
      trend: null == trend
          ? _value.trend
          : trend // ignore: cast_nullable_to_non_nullable
              as YieldTrend,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$YieldPredictionImplCopyWith<$Res>
    implements $YieldPredictionCopyWith<$Res> {
  factory _$$YieldPredictionImplCopyWith(_$YieldPredictionImpl value,
          $Res Function(_$YieldPredictionImpl) then) =
      __$$YieldPredictionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String cropName,
      String greenhouseId,
      DateTime predictionDate,
      DateTime harvestDate,
      double predictedYield,
      double confidence,
      List<YieldFactor> factors,
      List<DataPoint> historicalData,
      List<DataPoint> predictedData,
      YieldTrend trend});
}

/// @nodoc
class __$$YieldPredictionImplCopyWithImpl<$Res>
    extends _$YieldPredictionCopyWithImpl<$Res, _$YieldPredictionImpl>
    implements _$$YieldPredictionImplCopyWith<$Res> {
  __$$YieldPredictionImplCopyWithImpl(
      _$YieldPredictionImpl _value, $Res Function(_$YieldPredictionImpl) _then)
      : super(_value, _then);

  /// Create a copy of YieldPrediction
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? cropName = null,
    Object? greenhouseId = null,
    Object? predictionDate = null,
    Object? harvestDate = null,
    Object? predictedYield = null,
    Object? confidence = null,
    Object? factors = null,
    Object? historicalData = null,
    Object? predictedData = null,
    Object? trend = null,
  }) {
    return _then(_$YieldPredictionImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      cropName: null == cropName
          ? _value.cropName
          : cropName // ignore: cast_nullable_to_non_nullable
              as String,
      greenhouseId: null == greenhouseId
          ? _value.greenhouseId
          : greenhouseId // ignore: cast_nullable_to_non_nullable
              as String,
      predictionDate: null == predictionDate
          ? _value.predictionDate
          : predictionDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      harvestDate: null == harvestDate
          ? _value.harvestDate
          : harvestDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      predictedYield: null == predictedYield
          ? _value.predictedYield
          : predictedYield // ignore: cast_nullable_to_non_nullable
              as double,
      confidence: null == confidence
          ? _value.confidence
          : confidence // ignore: cast_nullable_to_non_nullable
              as double,
      factors: null == factors
          ? _value._factors
          : factors // ignore: cast_nullable_to_non_nullable
              as List<YieldFactor>,
      historicalData: null == historicalData
          ? _value._historicalData
          : historicalData // ignore: cast_nullable_to_non_nullable
              as List<DataPoint>,
      predictedData: null == predictedData
          ? _value._predictedData
          : predictedData // ignore: cast_nullable_to_non_nullable
              as List<DataPoint>,
      trend: null == trend
          ? _value.trend
          : trend // ignore: cast_nullable_to_non_nullable
              as YieldTrend,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$YieldPredictionImpl implements _YieldPrediction {
  const _$YieldPredictionImpl(
      {required this.id,
      required this.cropName,
      required this.greenhouseId,
      required this.predictionDate,
      required this.harvestDate,
      required this.predictedYield,
      required this.confidence,
      required final List<YieldFactor> factors,
      required final List<DataPoint> historicalData,
      required final List<DataPoint> predictedData,
      required this.trend})
      : _factors = factors,
        _historicalData = historicalData,
        _predictedData = predictedData;

  factory _$YieldPredictionImpl.fromJson(Map<String, dynamic> json) =>
      _$$YieldPredictionImplFromJson(json);

  @override
  final String id;
  @override
  final String cropName;
  @override
  final String greenhouseId;
  @override
  final DateTime predictionDate;
  @override
  final DateTime harvestDate;
  @override
  final double predictedYield;
  @override
  final double confidence;
  final List<YieldFactor> _factors;
  @override
  List<YieldFactor> get factors {
    if (_factors is EqualUnmodifiableListView) return _factors;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_factors);
  }

  final List<DataPoint> _historicalData;
  @override
  List<DataPoint> get historicalData {
    if (_historicalData is EqualUnmodifiableListView) return _historicalData;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_historicalData);
  }

  final List<DataPoint> _predictedData;
  @override
  List<DataPoint> get predictedData {
    if (_predictedData is EqualUnmodifiableListView) return _predictedData;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_predictedData);
  }

  @override
  final YieldTrend trend;

  @override
  String toString() {
    return 'YieldPrediction(id: $id, cropName: $cropName, greenhouseId: $greenhouseId, predictionDate: $predictionDate, harvestDate: $harvestDate, predictedYield: $predictedYield, confidence: $confidence, factors: $factors, historicalData: $historicalData, predictedData: $predictedData, trend: $trend)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$YieldPredictionImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.cropName, cropName) ||
                other.cropName == cropName) &&
            (identical(other.greenhouseId, greenhouseId) ||
                other.greenhouseId == greenhouseId) &&
            (identical(other.predictionDate, predictionDate) ||
                other.predictionDate == predictionDate) &&
            (identical(other.harvestDate, harvestDate) ||
                other.harvestDate == harvestDate) &&
            (identical(other.predictedYield, predictedYield) ||
                other.predictedYield == predictedYield) &&
            (identical(other.confidence, confidence) ||
                other.confidence == confidence) &&
            const DeepCollectionEquality().equals(other._factors, _factors) &&
            const DeepCollectionEquality()
                .equals(other._historicalData, _historicalData) &&
            const DeepCollectionEquality()
                .equals(other._predictedData, _predictedData) &&
            (identical(other.trend, trend) || other.trend == trend));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      cropName,
      greenhouseId,
      predictionDate,
      harvestDate,
      predictedYield,
      confidence,
      const DeepCollectionEquality().hash(_factors),
      const DeepCollectionEquality().hash(_historicalData),
      const DeepCollectionEquality().hash(_predictedData),
      trend);

  /// Create a copy of YieldPrediction
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$YieldPredictionImplCopyWith<_$YieldPredictionImpl> get copyWith =>
      __$$YieldPredictionImplCopyWithImpl<_$YieldPredictionImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$YieldPredictionImplToJson(
      this,
    );
  }
}

abstract class _YieldPrediction implements YieldPrediction {
  const factory _YieldPrediction(
      {required final String id,
      required final String cropName,
      required final String greenhouseId,
      required final DateTime predictionDate,
      required final DateTime harvestDate,
      required final double predictedYield,
      required final double confidence,
      required final List<YieldFactor> factors,
      required final List<DataPoint> historicalData,
      required final List<DataPoint> predictedData,
      required final YieldTrend trend}) = _$YieldPredictionImpl;

  factory _YieldPrediction.fromJson(Map<String, dynamic> json) =
      _$YieldPredictionImpl.fromJson;

  @override
  String get id;
  @override
  String get cropName;
  @override
  String get greenhouseId;
  @override
  DateTime get predictionDate;
  @override
  DateTime get harvestDate;
  @override
  double get predictedYield;
  @override
  double get confidence;
  @override
  List<YieldFactor> get factors;
  @override
  List<DataPoint> get historicalData;
  @override
  List<DataPoint> get predictedData;
  @override
  YieldTrend get trend;

  /// Create a copy of YieldPrediction
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$YieldPredictionImplCopyWith<_$YieldPredictionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

YieldFactor _$YieldFactorFromJson(Map<String, dynamic> json) {
  return _YieldFactor.fromJson(json);
}

/// @nodoc
mixin _$YieldFactor {
  String get name => throw _privateConstructorUsedError;
  double get impact => throw _privateConstructorUsedError;
  FactorType get type => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  double get currentValue => throw _privateConstructorUsedError;
  double get optimalValue => throw _privateConstructorUsedError;
  String get unit => throw _privateConstructorUsedError;

  /// Serializes this YieldFactor to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of YieldFactor
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $YieldFactorCopyWith<YieldFactor> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $YieldFactorCopyWith<$Res> {
  factory $YieldFactorCopyWith(
          YieldFactor value, $Res Function(YieldFactor) then) =
      _$YieldFactorCopyWithImpl<$Res, YieldFactor>;
  @useResult
  $Res call(
      {String name,
      double impact,
      FactorType type,
      String description,
      double currentValue,
      double optimalValue,
      String unit});
}

/// @nodoc
class _$YieldFactorCopyWithImpl<$Res, $Val extends YieldFactor>
    implements $YieldFactorCopyWith<$Res> {
  _$YieldFactorCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of YieldFactor
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? impact = null,
    Object? type = null,
    Object? description = null,
    Object? currentValue = null,
    Object? optimalValue = null,
    Object? unit = null,
  }) {
    return _then(_value.copyWith(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      impact: null == impact
          ? _value.impact
          : impact // ignore: cast_nullable_to_non_nullable
              as double,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as FactorType,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      currentValue: null == currentValue
          ? _value.currentValue
          : currentValue // ignore: cast_nullable_to_non_nullable
              as double,
      optimalValue: null == optimalValue
          ? _value.optimalValue
          : optimalValue // ignore: cast_nullable_to_non_nullable
              as double,
      unit: null == unit
          ? _value.unit
          : unit // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$YieldFactorImplCopyWith<$Res>
    implements $YieldFactorCopyWith<$Res> {
  factory _$$YieldFactorImplCopyWith(
          _$YieldFactorImpl value, $Res Function(_$YieldFactorImpl) then) =
      __$$YieldFactorImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String name,
      double impact,
      FactorType type,
      String description,
      double currentValue,
      double optimalValue,
      String unit});
}

/// @nodoc
class __$$YieldFactorImplCopyWithImpl<$Res>
    extends _$YieldFactorCopyWithImpl<$Res, _$YieldFactorImpl>
    implements _$$YieldFactorImplCopyWith<$Res> {
  __$$YieldFactorImplCopyWithImpl(
      _$YieldFactorImpl _value, $Res Function(_$YieldFactorImpl) _then)
      : super(_value, _then);

  /// Create a copy of YieldFactor
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? impact = null,
    Object? type = null,
    Object? description = null,
    Object? currentValue = null,
    Object? optimalValue = null,
    Object? unit = null,
  }) {
    return _then(_$YieldFactorImpl(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      impact: null == impact
          ? _value.impact
          : impact // ignore: cast_nullable_to_non_nullable
              as double,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as FactorType,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      currentValue: null == currentValue
          ? _value.currentValue
          : currentValue // ignore: cast_nullable_to_non_nullable
              as double,
      optimalValue: null == optimalValue
          ? _value.optimalValue
          : optimalValue // ignore: cast_nullable_to_non_nullable
              as double,
      unit: null == unit
          ? _value.unit
          : unit // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$YieldFactorImpl implements _YieldFactor {
  const _$YieldFactorImpl(
      {required this.name,
      required this.impact,
      required this.type,
      required this.description,
      required this.currentValue,
      required this.optimalValue,
      required this.unit});

  factory _$YieldFactorImpl.fromJson(Map<String, dynamic> json) =>
      _$$YieldFactorImplFromJson(json);

  @override
  final String name;
  @override
  final double impact;
  @override
  final FactorType type;
  @override
  final String description;
  @override
  final double currentValue;
  @override
  final double optimalValue;
  @override
  final String unit;

  @override
  String toString() {
    return 'YieldFactor(name: $name, impact: $impact, type: $type, description: $description, currentValue: $currentValue, optimalValue: $optimalValue, unit: $unit)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$YieldFactorImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.impact, impact) || other.impact == impact) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.currentValue, currentValue) ||
                other.currentValue == currentValue) &&
            (identical(other.optimalValue, optimalValue) ||
                other.optimalValue == optimalValue) &&
            (identical(other.unit, unit) || other.unit == unit));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, name, impact, type, description,
      currentValue, optimalValue, unit);

  /// Create a copy of YieldFactor
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$YieldFactorImplCopyWith<_$YieldFactorImpl> get copyWith =>
      __$$YieldFactorImplCopyWithImpl<_$YieldFactorImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$YieldFactorImplToJson(
      this,
    );
  }
}

abstract class _YieldFactor implements YieldFactor {
  const factory _YieldFactor(
      {required final String name,
      required final double impact,
      required final FactorType type,
      required final String description,
      required final double currentValue,
      required final double optimalValue,
      required final String unit}) = _$YieldFactorImpl;

  factory _YieldFactor.fromJson(Map<String, dynamic> json) =
      _$YieldFactorImpl.fromJson;

  @override
  String get name;
  @override
  double get impact;
  @override
  FactorType get type;
  @override
  String get description;
  @override
  double get currentValue;
  @override
  double get optimalValue;
  @override
  String get unit;

  /// Create a copy of YieldFactor
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$YieldFactorImplCopyWith<_$YieldFactorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SmartInsight _$SmartInsightFromJson(Map<String, dynamic> json) {
  return _SmartInsight.fromJson(json);
}

/// @nodoc
mixin _$SmartInsight {
  String get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  InsightType get type => throw _privateConstructorUsedError;
  InsightPriority get priority => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  double get confidence => throw _privateConstructorUsedError;
  List<String> get affectedGreenhouses => throw _privateConstructorUsedError;
  Map<String, dynamic> get data => throw _privateConstructorUsedError;
  List<String>? get actions => throw _privateConstructorUsedError;
  bool? get isRead => throw _privateConstructorUsedError;

  /// Serializes this SmartInsight to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SmartInsight
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SmartInsightCopyWith<SmartInsight> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SmartInsightCopyWith<$Res> {
  factory $SmartInsightCopyWith(
          SmartInsight value, $Res Function(SmartInsight) then) =
      _$SmartInsightCopyWithImpl<$Res, SmartInsight>;
  @useResult
  $Res call(
      {String id,
      String title,
      String description,
      InsightType type,
      InsightPriority priority,
      DateTime createdAt,
      double confidence,
      List<String> affectedGreenhouses,
      Map<String, dynamic> data,
      List<String>? actions,
      bool? isRead});
}

/// @nodoc
class _$SmartInsightCopyWithImpl<$Res, $Val extends SmartInsight>
    implements $SmartInsightCopyWith<$Res> {
  _$SmartInsightCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SmartInsight
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? description = null,
    Object? type = null,
    Object? priority = null,
    Object? createdAt = null,
    Object? confidence = null,
    Object? affectedGreenhouses = null,
    Object? data = null,
    Object? actions = freezed,
    Object? isRead = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as InsightType,
      priority: null == priority
          ? _value.priority
          : priority // ignore: cast_nullable_to_non_nullable
              as InsightPriority,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      confidence: null == confidence
          ? _value.confidence
          : confidence // ignore: cast_nullable_to_non_nullable
              as double,
      affectedGreenhouses: null == affectedGreenhouses
          ? _value.affectedGreenhouses
          : affectedGreenhouses // ignore: cast_nullable_to_non_nullable
              as List<String>,
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
      actions: freezed == actions
          ? _value.actions
          : actions // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      isRead: freezed == isRead
          ? _value.isRead
          : isRead // ignore: cast_nullable_to_non_nullable
              as bool?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SmartInsightImplCopyWith<$Res>
    implements $SmartInsightCopyWith<$Res> {
  factory _$$SmartInsightImplCopyWith(
          _$SmartInsightImpl value, $Res Function(_$SmartInsightImpl) then) =
      __$$SmartInsightImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String title,
      String description,
      InsightType type,
      InsightPriority priority,
      DateTime createdAt,
      double confidence,
      List<String> affectedGreenhouses,
      Map<String, dynamic> data,
      List<String>? actions,
      bool? isRead});
}

/// @nodoc
class __$$SmartInsightImplCopyWithImpl<$Res>
    extends _$SmartInsightCopyWithImpl<$Res, _$SmartInsightImpl>
    implements _$$SmartInsightImplCopyWith<$Res> {
  __$$SmartInsightImplCopyWithImpl(
      _$SmartInsightImpl _value, $Res Function(_$SmartInsightImpl) _then)
      : super(_value, _then);

  /// Create a copy of SmartInsight
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? description = null,
    Object? type = null,
    Object? priority = null,
    Object? createdAt = null,
    Object? confidence = null,
    Object? affectedGreenhouses = null,
    Object? data = null,
    Object? actions = freezed,
    Object? isRead = freezed,
  }) {
    return _then(_$SmartInsightImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as InsightType,
      priority: null == priority
          ? _value.priority
          : priority // ignore: cast_nullable_to_non_nullable
              as InsightPriority,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      confidence: null == confidence
          ? _value.confidence
          : confidence // ignore: cast_nullable_to_non_nullable
              as double,
      affectedGreenhouses: null == affectedGreenhouses
          ? _value._affectedGreenhouses
          : affectedGreenhouses // ignore: cast_nullable_to_non_nullable
              as List<String>,
      data: null == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
      actions: freezed == actions
          ? _value._actions
          : actions // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      isRead: freezed == isRead
          ? _value.isRead
          : isRead // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SmartInsightImpl implements _SmartInsight {
  const _$SmartInsightImpl(
      {required this.id,
      required this.title,
      required this.description,
      required this.type,
      required this.priority,
      required this.createdAt,
      required this.confidence,
      required final List<String> affectedGreenhouses,
      required final Map<String, dynamic> data,
      final List<String>? actions,
      this.isRead})
      : _affectedGreenhouses = affectedGreenhouses,
        _data = data,
        _actions = actions;

  factory _$SmartInsightImpl.fromJson(Map<String, dynamic> json) =>
      _$$SmartInsightImplFromJson(json);

  @override
  final String id;
  @override
  final String title;
  @override
  final String description;
  @override
  final InsightType type;
  @override
  final InsightPriority priority;
  @override
  final DateTime createdAt;
  @override
  final double confidence;
  final List<String> _affectedGreenhouses;
  @override
  List<String> get affectedGreenhouses {
    if (_affectedGreenhouses is EqualUnmodifiableListView)
      return _affectedGreenhouses;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_affectedGreenhouses);
  }

  final Map<String, dynamic> _data;
  @override
  Map<String, dynamic> get data {
    if (_data is EqualUnmodifiableMapView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_data);
  }

  final List<String>? _actions;
  @override
  List<String>? get actions {
    final value = _actions;
    if (value == null) return null;
    if (_actions is EqualUnmodifiableListView) return _actions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final bool? isRead;

  @override
  String toString() {
    return 'SmartInsight(id: $id, title: $title, description: $description, type: $type, priority: $priority, createdAt: $createdAt, confidence: $confidence, affectedGreenhouses: $affectedGreenhouses, data: $data, actions: $actions, isRead: $isRead)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SmartInsightImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.priority, priority) ||
                other.priority == priority) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.confidence, confidence) ||
                other.confidence == confidence) &&
            const DeepCollectionEquality()
                .equals(other._affectedGreenhouses, _affectedGreenhouses) &&
            const DeepCollectionEquality().equals(other._data, _data) &&
            const DeepCollectionEquality().equals(other._actions, _actions) &&
            (identical(other.isRead, isRead) || other.isRead == isRead));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      title,
      description,
      type,
      priority,
      createdAt,
      confidence,
      const DeepCollectionEquality().hash(_affectedGreenhouses),
      const DeepCollectionEquality().hash(_data),
      const DeepCollectionEquality().hash(_actions),
      isRead);

  /// Create a copy of SmartInsight
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SmartInsightImplCopyWith<_$SmartInsightImpl> get copyWith =>
      __$$SmartInsightImplCopyWithImpl<_$SmartInsightImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SmartInsightImplToJson(
      this,
    );
  }
}

abstract class _SmartInsight implements SmartInsight {
  const factory _SmartInsight(
      {required final String id,
      required final String title,
      required final String description,
      required final InsightType type,
      required final InsightPriority priority,
      required final DateTime createdAt,
      required final double confidence,
      required final List<String> affectedGreenhouses,
      required final Map<String, dynamic> data,
      final List<String>? actions,
      final bool? isRead}) = _$SmartInsightImpl;

  factory _SmartInsight.fromJson(Map<String, dynamic> json) =
      _$SmartInsightImpl.fromJson;

  @override
  String get id;
  @override
  String get title;
  @override
  String get description;
  @override
  InsightType get type;
  @override
  InsightPriority get priority;
  @override
  DateTime get createdAt;
  @override
  double get confidence;
  @override
  List<String> get affectedGreenhouses;
  @override
  Map<String, dynamic> get data;
  @override
  List<String>? get actions;
  @override
  bool? get isRead;

  /// Create a copy of SmartInsight
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SmartInsightImplCopyWith<_$SmartInsightImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$AIAssistantState {
  List<CropAnalysis> get cropAnalyses => throw _privateConstructorUsedError;
  List<DiseaseDetection> get diseaseDetections =>
      throw _privateConstructorUsedError;
  List<YieldPrediction> get yieldPredictions =>
      throw _privateConstructorUsedError;
  List<SmartInsight> get smartInsights => throw _privateConstructorUsedError;
  bool get isLoading => throw _privateConstructorUsedError;
  String? get error => throw _privateConstructorUsedError;
  String get selectedFilter => throw _privateConstructorUsedError;
  String? get selectedGreenhouseId => throw _privateConstructorUsedError;

  /// Create a copy of AIAssistantState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AIAssistantStateCopyWith<AIAssistantState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AIAssistantStateCopyWith<$Res> {
  factory $AIAssistantStateCopyWith(
          AIAssistantState value, $Res Function(AIAssistantState) then) =
      _$AIAssistantStateCopyWithImpl<$Res, AIAssistantState>;
  @useResult
  $Res call(
      {List<CropAnalysis> cropAnalyses,
      List<DiseaseDetection> diseaseDetections,
      List<YieldPrediction> yieldPredictions,
      List<SmartInsight> smartInsights,
      bool isLoading,
      String? error,
      String selectedFilter,
      String? selectedGreenhouseId});
}

/// @nodoc
class _$AIAssistantStateCopyWithImpl<$Res, $Val extends AIAssistantState>
    implements $AIAssistantStateCopyWith<$Res> {
  _$AIAssistantStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AIAssistantState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? cropAnalyses = null,
    Object? diseaseDetections = null,
    Object? yieldPredictions = null,
    Object? smartInsights = null,
    Object? isLoading = null,
    Object? error = freezed,
    Object? selectedFilter = null,
    Object? selectedGreenhouseId = freezed,
  }) {
    return _then(_value.copyWith(
      cropAnalyses: null == cropAnalyses
          ? _value.cropAnalyses
          : cropAnalyses // ignore: cast_nullable_to_non_nullable
              as List<CropAnalysis>,
      diseaseDetections: null == diseaseDetections
          ? _value.diseaseDetections
          : diseaseDetections // ignore: cast_nullable_to_non_nullable
              as List<DiseaseDetection>,
      yieldPredictions: null == yieldPredictions
          ? _value.yieldPredictions
          : yieldPredictions // ignore: cast_nullable_to_non_nullable
              as List<YieldPrediction>,
      smartInsights: null == smartInsights
          ? _value.smartInsights
          : smartInsights // ignore: cast_nullable_to_non_nullable
              as List<SmartInsight>,
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
      selectedFilter: null == selectedFilter
          ? _value.selectedFilter
          : selectedFilter // ignore: cast_nullable_to_non_nullable
              as String,
      selectedGreenhouseId: freezed == selectedGreenhouseId
          ? _value.selectedGreenhouseId
          : selectedGreenhouseId // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AIAssistantStateImplCopyWith<$Res>
    implements $AIAssistantStateCopyWith<$Res> {
  factory _$$AIAssistantStateImplCopyWith(_$AIAssistantStateImpl value,
          $Res Function(_$AIAssistantStateImpl) then) =
      __$$AIAssistantStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {List<CropAnalysis> cropAnalyses,
      List<DiseaseDetection> diseaseDetections,
      List<YieldPrediction> yieldPredictions,
      List<SmartInsight> smartInsights,
      bool isLoading,
      String? error,
      String selectedFilter,
      String? selectedGreenhouseId});
}

/// @nodoc
class __$$AIAssistantStateImplCopyWithImpl<$Res>
    extends _$AIAssistantStateCopyWithImpl<$Res, _$AIAssistantStateImpl>
    implements _$$AIAssistantStateImplCopyWith<$Res> {
  __$$AIAssistantStateImplCopyWithImpl(_$AIAssistantStateImpl _value,
      $Res Function(_$AIAssistantStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of AIAssistantState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? cropAnalyses = null,
    Object? diseaseDetections = null,
    Object? yieldPredictions = null,
    Object? smartInsights = null,
    Object? isLoading = null,
    Object? error = freezed,
    Object? selectedFilter = null,
    Object? selectedGreenhouseId = freezed,
  }) {
    return _then(_$AIAssistantStateImpl(
      cropAnalyses: null == cropAnalyses
          ? _value._cropAnalyses
          : cropAnalyses // ignore: cast_nullable_to_non_nullable
              as List<CropAnalysis>,
      diseaseDetections: null == diseaseDetections
          ? _value._diseaseDetections
          : diseaseDetections // ignore: cast_nullable_to_non_nullable
              as List<DiseaseDetection>,
      yieldPredictions: null == yieldPredictions
          ? _value._yieldPredictions
          : yieldPredictions // ignore: cast_nullable_to_non_nullable
              as List<YieldPrediction>,
      smartInsights: null == smartInsights
          ? _value._smartInsights
          : smartInsights // ignore: cast_nullable_to_non_nullable
              as List<SmartInsight>,
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
      selectedFilter: null == selectedFilter
          ? _value.selectedFilter
          : selectedFilter // ignore: cast_nullable_to_non_nullable
              as String,
      selectedGreenhouseId: freezed == selectedGreenhouseId
          ? _value.selectedGreenhouseId
          : selectedGreenhouseId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$AIAssistantStateImpl implements _AIAssistantState {
  const _$AIAssistantStateImpl(
      {final List<CropAnalysis> cropAnalyses = const [],
      final List<DiseaseDetection> diseaseDetections = const [],
      final List<YieldPrediction> yieldPredictions = const [],
      final List<SmartInsight> smartInsights = const [],
      this.isLoading = false,
      this.error,
      this.selectedFilter = 'all',
      this.selectedGreenhouseId})
      : _cropAnalyses = cropAnalyses,
        _diseaseDetections = diseaseDetections,
        _yieldPredictions = yieldPredictions,
        _smartInsights = smartInsights;

  final List<CropAnalysis> _cropAnalyses;
  @override
  @JsonKey()
  List<CropAnalysis> get cropAnalyses {
    if (_cropAnalyses is EqualUnmodifiableListView) return _cropAnalyses;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_cropAnalyses);
  }

  final List<DiseaseDetection> _diseaseDetections;
  @override
  @JsonKey()
  List<DiseaseDetection> get diseaseDetections {
    if (_diseaseDetections is EqualUnmodifiableListView)
      return _diseaseDetections;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_diseaseDetections);
  }

  final List<YieldPrediction> _yieldPredictions;
  @override
  @JsonKey()
  List<YieldPrediction> get yieldPredictions {
    if (_yieldPredictions is EqualUnmodifiableListView)
      return _yieldPredictions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_yieldPredictions);
  }

  final List<SmartInsight> _smartInsights;
  @override
  @JsonKey()
  List<SmartInsight> get smartInsights {
    if (_smartInsights is EqualUnmodifiableListView) return _smartInsights;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_smartInsights);
  }

  @override
  @JsonKey()
  final bool isLoading;
  @override
  final String? error;
  @override
  @JsonKey()
  final String selectedFilter;
  @override
  final String? selectedGreenhouseId;

  @override
  String toString() {
    return 'AIAssistantState(cropAnalyses: $cropAnalyses, diseaseDetections: $diseaseDetections, yieldPredictions: $yieldPredictions, smartInsights: $smartInsights, isLoading: $isLoading, error: $error, selectedFilter: $selectedFilter, selectedGreenhouseId: $selectedGreenhouseId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AIAssistantStateImpl &&
            const DeepCollectionEquality()
                .equals(other._cropAnalyses, _cropAnalyses) &&
            const DeepCollectionEquality()
                .equals(other._diseaseDetections, _diseaseDetections) &&
            const DeepCollectionEquality()
                .equals(other._yieldPredictions, _yieldPredictions) &&
            const DeepCollectionEquality()
                .equals(other._smartInsights, _smartInsights) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.selectedFilter, selectedFilter) ||
                other.selectedFilter == selectedFilter) &&
            (identical(other.selectedGreenhouseId, selectedGreenhouseId) ||
                other.selectedGreenhouseId == selectedGreenhouseId));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_cropAnalyses),
      const DeepCollectionEquality().hash(_diseaseDetections),
      const DeepCollectionEquality().hash(_yieldPredictions),
      const DeepCollectionEquality().hash(_smartInsights),
      isLoading,
      error,
      selectedFilter,
      selectedGreenhouseId);

  /// Create a copy of AIAssistantState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AIAssistantStateImplCopyWith<_$AIAssistantStateImpl> get copyWith =>
      __$$AIAssistantStateImplCopyWithImpl<_$AIAssistantStateImpl>(
          this, _$identity);
}

abstract class _AIAssistantState implements AIAssistantState {
  const factory _AIAssistantState(
      {final List<CropAnalysis> cropAnalyses,
      final List<DiseaseDetection> diseaseDetections,
      final List<YieldPrediction> yieldPredictions,
      final List<SmartInsight> smartInsights,
      final bool isLoading,
      final String? error,
      final String selectedFilter,
      final String? selectedGreenhouseId}) = _$AIAssistantStateImpl;

  @override
  List<CropAnalysis> get cropAnalyses;
  @override
  List<DiseaseDetection> get diseaseDetections;
  @override
  List<YieldPrediction> get yieldPredictions;
  @override
  List<SmartInsight> get smartInsights;
  @override
  bool get isLoading;
  @override
  String? get error;
  @override
  String get selectedFilter;
  @override
  String? get selectedGreenhouseId;

  /// Create a copy of AIAssistantState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AIAssistantStateImplCopyWith<_$AIAssistantStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
