// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'automation_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

WateringSchedule _$WateringScheduleFromJson(Map<String, dynamic> json) {
  return _WateringSchedule.fromJson(json);
}

/// @nodoc
mixin _$WateringSchedule {
  String get id => throw _privateConstructorUsedError;
  int get hour => throw _privateConstructorUsedError;
  int get minute => throw _privateConstructorUsedError;
  List<int> get weekdays =>
      throw _privateConstructorUsedError; // 1 = Mon .. 7 = Sun
  int get durationMinutes => throw _privateConstructorUsedError;
  bool get enabled => throw _privateConstructorUsedError;

  /// Serializes this WateringSchedule to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WateringSchedule
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WateringScheduleCopyWith<WateringSchedule> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WateringScheduleCopyWith<$Res> {
  factory $WateringScheduleCopyWith(
          WateringSchedule value, $Res Function(WateringSchedule) then) =
      _$WateringScheduleCopyWithImpl<$Res, WateringSchedule>;
  @useResult
  $Res call(
      {String id,
      int hour,
      int minute,
      List<int> weekdays,
      int durationMinutes,
      bool enabled});
}

/// @nodoc
class _$WateringScheduleCopyWithImpl<$Res, $Val extends WateringSchedule>
    implements $WateringScheduleCopyWith<$Res> {
  _$WateringScheduleCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WateringSchedule
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? hour = null,
    Object? minute = null,
    Object? weekdays = null,
    Object? durationMinutes = null,
    Object? enabled = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      hour: null == hour
          ? _value.hour
          : hour // ignore: cast_nullable_to_non_nullable
              as int,
      minute: null == minute
          ? _value.minute
          : minute // ignore: cast_nullable_to_non_nullable
              as int,
      weekdays: null == weekdays
          ? _value.weekdays
          : weekdays // ignore: cast_nullable_to_non_nullable
              as List<int>,
      durationMinutes: null == durationMinutes
          ? _value.durationMinutes
          : durationMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      enabled: null == enabled
          ? _value.enabled
          : enabled // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$WateringScheduleImplCopyWith<$Res>
    implements $WateringScheduleCopyWith<$Res> {
  factory _$$WateringScheduleImplCopyWith(_$WateringScheduleImpl value,
          $Res Function(_$WateringScheduleImpl) then) =
      __$$WateringScheduleImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      int hour,
      int minute,
      List<int> weekdays,
      int durationMinutes,
      bool enabled});
}

/// @nodoc
class __$$WateringScheduleImplCopyWithImpl<$Res>
    extends _$WateringScheduleCopyWithImpl<$Res, _$WateringScheduleImpl>
    implements _$$WateringScheduleImplCopyWith<$Res> {
  __$$WateringScheduleImplCopyWithImpl(_$WateringScheduleImpl _value,
      $Res Function(_$WateringScheduleImpl) _then)
      : super(_value, _then);

  /// Create a copy of WateringSchedule
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? hour = null,
    Object? minute = null,
    Object? weekdays = null,
    Object? durationMinutes = null,
    Object? enabled = null,
  }) {
    return _then(_$WateringScheduleImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      hour: null == hour
          ? _value.hour
          : hour // ignore: cast_nullable_to_non_nullable
              as int,
      minute: null == minute
          ? _value.minute
          : minute // ignore: cast_nullable_to_non_nullable
              as int,
      weekdays: null == weekdays
          ? _value._weekdays
          : weekdays // ignore: cast_nullable_to_non_nullable
              as List<int>,
      durationMinutes: null == durationMinutes
          ? _value.durationMinutes
          : durationMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      enabled: null == enabled
          ? _value.enabled
          : enabled // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$WateringScheduleImpl implements _WateringSchedule {
  const _$WateringScheduleImpl(
      {required this.id,
      required this.hour,
      required this.minute,
      required final List<int> weekdays,
      required this.durationMinutes,
      required this.enabled})
      : _weekdays = weekdays;

  factory _$WateringScheduleImpl.fromJson(Map<String, dynamic> json) =>
      _$$WateringScheduleImplFromJson(json);

  @override
  final String id;
  @override
  final int hour;
  @override
  final int minute;
  final List<int> _weekdays;
  @override
  List<int> get weekdays {
    if (_weekdays is EqualUnmodifiableListView) return _weekdays;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_weekdays);
  }

// 1 = Mon .. 7 = Sun
  @override
  final int durationMinutes;
  @override
  final bool enabled;

  @override
  String toString() {
    return 'WateringSchedule(id: $id, hour: $hour, minute: $minute, weekdays: $weekdays, durationMinutes: $durationMinutes, enabled: $enabled)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WateringScheduleImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.hour, hour) || other.hour == hour) &&
            (identical(other.minute, minute) || other.minute == minute) &&
            const DeepCollectionEquality().equals(other._weekdays, _weekdays) &&
            (identical(other.durationMinutes, durationMinutes) ||
                other.durationMinutes == durationMinutes) &&
            (identical(other.enabled, enabled) || other.enabled == enabled));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, hour, minute,
      const DeepCollectionEquality().hash(_weekdays), durationMinutes, enabled);

  /// Create a copy of WateringSchedule
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WateringScheduleImplCopyWith<_$WateringScheduleImpl> get copyWith =>
      __$$WateringScheduleImplCopyWithImpl<_$WateringScheduleImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WateringScheduleImplToJson(
      this,
    );
  }
}

abstract class _WateringSchedule implements WateringSchedule {
  const factory _WateringSchedule(
      {required final String id,
      required final int hour,
      required final int minute,
      required final List<int> weekdays,
      required final int durationMinutes,
      required final bool enabled}) = _$WateringScheduleImpl;

  factory _WateringSchedule.fromJson(Map<String, dynamic> json) =
      _$WateringScheduleImpl.fromJson;

  @override
  String get id;
  @override
  int get hour;
  @override
  int get minute;
  @override
  List<int> get weekdays; // 1 = Mon .. 7 = Sun
  @override
  int get durationMinutes;
  @override
  bool get enabled;

  /// Create a copy of WateringSchedule
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WateringScheduleImplCopyWith<_$WateringScheduleImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SensorCalibration _$SensorCalibrationFromJson(Map<String, dynamic> json) {
  return _SensorCalibration.fromJson(json);
}

/// @nodoc
mixin _$SensorCalibration {
  int get dryAdc => throw _privateConstructorUsedError;
  int get wetAdc => throw _privateConstructorUsedError;
  DateTime? get calibratedAt => throw _privateConstructorUsedError;

  /// Serializes this SensorCalibration to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SensorCalibration
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SensorCalibrationCopyWith<SensorCalibration> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SensorCalibrationCopyWith<$Res> {
  factory $SensorCalibrationCopyWith(
          SensorCalibration value, $Res Function(SensorCalibration) then) =
      _$SensorCalibrationCopyWithImpl<$Res, SensorCalibration>;
  @useResult
  $Res call({int dryAdc, int wetAdc, DateTime? calibratedAt});
}

/// @nodoc
class _$SensorCalibrationCopyWithImpl<$Res, $Val extends SensorCalibration>
    implements $SensorCalibrationCopyWith<$Res> {
  _$SensorCalibrationCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SensorCalibration
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dryAdc = null,
    Object? wetAdc = null,
    Object? calibratedAt = freezed,
  }) {
    return _then(_value.copyWith(
      dryAdc: null == dryAdc
          ? _value.dryAdc
          : dryAdc // ignore: cast_nullable_to_non_nullable
              as int,
      wetAdc: null == wetAdc
          ? _value.wetAdc
          : wetAdc // ignore: cast_nullable_to_non_nullable
              as int,
      calibratedAt: freezed == calibratedAt
          ? _value.calibratedAt
          : calibratedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SensorCalibrationImplCopyWith<$Res>
    implements $SensorCalibrationCopyWith<$Res> {
  factory _$$SensorCalibrationImplCopyWith(_$SensorCalibrationImpl value,
          $Res Function(_$SensorCalibrationImpl) then) =
      __$$SensorCalibrationImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int dryAdc, int wetAdc, DateTime? calibratedAt});
}

/// @nodoc
class __$$SensorCalibrationImplCopyWithImpl<$Res>
    extends _$SensorCalibrationCopyWithImpl<$Res, _$SensorCalibrationImpl>
    implements _$$SensorCalibrationImplCopyWith<$Res> {
  __$$SensorCalibrationImplCopyWithImpl(_$SensorCalibrationImpl _value,
      $Res Function(_$SensorCalibrationImpl) _then)
      : super(_value, _then);

  /// Create a copy of SensorCalibration
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dryAdc = null,
    Object? wetAdc = null,
    Object? calibratedAt = freezed,
  }) {
    return _then(_$SensorCalibrationImpl(
      dryAdc: null == dryAdc
          ? _value.dryAdc
          : dryAdc // ignore: cast_nullable_to_non_nullable
              as int,
      wetAdc: null == wetAdc
          ? _value.wetAdc
          : wetAdc // ignore: cast_nullable_to_non_nullable
              as int,
      calibratedAt: freezed == calibratedAt
          ? _value.calibratedAt
          : calibratedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SensorCalibrationImpl implements _SensorCalibration {
  const _$SensorCalibrationImpl(
      {required this.dryAdc, required this.wetAdc, this.calibratedAt});

  factory _$SensorCalibrationImpl.fromJson(Map<String, dynamic> json) =>
      _$$SensorCalibrationImplFromJson(json);

  @override
  final int dryAdc;
  @override
  final int wetAdc;
  @override
  final DateTime? calibratedAt;

  @override
  String toString() {
    return 'SensorCalibration(dryAdc: $dryAdc, wetAdc: $wetAdc, calibratedAt: $calibratedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SensorCalibrationImpl &&
            (identical(other.dryAdc, dryAdc) || other.dryAdc == dryAdc) &&
            (identical(other.wetAdc, wetAdc) || other.wetAdc == wetAdc) &&
            (identical(other.calibratedAt, calibratedAt) ||
                other.calibratedAt == calibratedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, dryAdc, wetAdc, calibratedAt);

  /// Create a copy of SensorCalibration
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SensorCalibrationImplCopyWith<_$SensorCalibrationImpl> get copyWith =>
      __$$SensorCalibrationImplCopyWithImpl<_$SensorCalibrationImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SensorCalibrationImplToJson(
      this,
    );
  }
}

abstract class _SensorCalibration implements SensorCalibration {
  const factory _SensorCalibration(
      {required final int dryAdc,
      required final int wetAdc,
      final DateTime? calibratedAt}) = _$SensorCalibrationImpl;

  factory _SensorCalibration.fromJson(Map<String, dynamic> json) =
      _$SensorCalibrationImpl.fromJson;

  @override
  int get dryAdc;
  @override
  int get wetAdc;
  @override
  DateTime? get calibratedAt;

  /// Create a copy of SensorCalibration
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SensorCalibrationImplCopyWith<_$SensorCalibrationImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AutomationConfig _$AutomationConfigFromJson(Map<String, dynamic> json) {
  return _AutomationConfig.fromJson(json);
}

/// @nodoc
mixin _$AutomationConfig {
  String get deviceId => throw _privateConstructorUsedError;
  int get startThreshold => throw _privateConstructorUsedError;
  int get stopThreshold => throw _privateConstructorUsedError;
  int get maxPumpRuntimeMinutes => throw _privateConstructorUsedError;
  List<WateringSchedule> get schedules => throw _privateConstructorUsedError;
  SensorCalibration get calibration => throw _privateConstructorUsedError;

  /// Serializes this AutomationConfig to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AutomationConfig
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AutomationConfigCopyWith<AutomationConfig> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AutomationConfigCopyWith<$Res> {
  factory $AutomationConfigCopyWith(
          AutomationConfig value, $Res Function(AutomationConfig) then) =
      _$AutomationConfigCopyWithImpl<$Res, AutomationConfig>;
  @useResult
  $Res call(
      {String deviceId,
      int startThreshold,
      int stopThreshold,
      int maxPumpRuntimeMinutes,
      List<WateringSchedule> schedules,
      SensorCalibration calibration});

  $SensorCalibrationCopyWith<$Res> get calibration;
}

/// @nodoc
class _$AutomationConfigCopyWithImpl<$Res, $Val extends AutomationConfig>
    implements $AutomationConfigCopyWith<$Res> {
  _$AutomationConfigCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AutomationConfig
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? deviceId = null,
    Object? startThreshold = null,
    Object? stopThreshold = null,
    Object? maxPumpRuntimeMinutes = null,
    Object? schedules = null,
    Object? calibration = null,
  }) {
    return _then(_value.copyWith(
      deviceId: null == deviceId
          ? _value.deviceId
          : deviceId // ignore: cast_nullable_to_non_nullable
              as String,
      startThreshold: null == startThreshold
          ? _value.startThreshold
          : startThreshold // ignore: cast_nullable_to_non_nullable
              as int,
      stopThreshold: null == stopThreshold
          ? _value.stopThreshold
          : stopThreshold // ignore: cast_nullable_to_non_nullable
              as int,
      maxPumpRuntimeMinutes: null == maxPumpRuntimeMinutes
          ? _value.maxPumpRuntimeMinutes
          : maxPumpRuntimeMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      schedules: null == schedules
          ? _value.schedules
          : schedules // ignore: cast_nullable_to_non_nullable
              as List<WateringSchedule>,
      calibration: null == calibration
          ? _value.calibration
          : calibration // ignore: cast_nullable_to_non_nullable
              as SensorCalibration,
    ) as $Val);
  }

  /// Create a copy of AutomationConfig
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SensorCalibrationCopyWith<$Res> get calibration {
    return $SensorCalibrationCopyWith<$Res>(_value.calibration, (value) {
      return _then(_value.copyWith(calibration: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$AutomationConfigImplCopyWith<$Res>
    implements $AutomationConfigCopyWith<$Res> {
  factory _$$AutomationConfigImplCopyWith(_$AutomationConfigImpl value,
          $Res Function(_$AutomationConfigImpl) then) =
      __$$AutomationConfigImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String deviceId,
      int startThreshold,
      int stopThreshold,
      int maxPumpRuntimeMinutes,
      List<WateringSchedule> schedules,
      SensorCalibration calibration});

  @override
  $SensorCalibrationCopyWith<$Res> get calibration;
}

/// @nodoc
class __$$AutomationConfigImplCopyWithImpl<$Res>
    extends _$AutomationConfigCopyWithImpl<$Res, _$AutomationConfigImpl>
    implements _$$AutomationConfigImplCopyWith<$Res> {
  __$$AutomationConfigImplCopyWithImpl(_$AutomationConfigImpl _value,
      $Res Function(_$AutomationConfigImpl) _then)
      : super(_value, _then);

  /// Create a copy of AutomationConfig
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? deviceId = null,
    Object? startThreshold = null,
    Object? stopThreshold = null,
    Object? maxPumpRuntimeMinutes = null,
    Object? schedules = null,
    Object? calibration = null,
  }) {
    return _then(_$AutomationConfigImpl(
      deviceId: null == deviceId
          ? _value.deviceId
          : deviceId // ignore: cast_nullable_to_non_nullable
              as String,
      startThreshold: null == startThreshold
          ? _value.startThreshold
          : startThreshold // ignore: cast_nullable_to_non_nullable
              as int,
      stopThreshold: null == stopThreshold
          ? _value.stopThreshold
          : stopThreshold // ignore: cast_nullable_to_non_nullable
              as int,
      maxPumpRuntimeMinutes: null == maxPumpRuntimeMinutes
          ? _value.maxPumpRuntimeMinutes
          : maxPumpRuntimeMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      schedules: null == schedules
          ? _value._schedules
          : schedules // ignore: cast_nullable_to_non_nullable
              as List<WateringSchedule>,
      calibration: null == calibration
          ? _value.calibration
          : calibration // ignore: cast_nullable_to_non_nullable
              as SensorCalibration,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AutomationConfigImpl implements _AutomationConfig {
  const _$AutomationConfigImpl(
      {required this.deviceId,
      required this.startThreshold,
      required this.stopThreshold,
      required this.maxPumpRuntimeMinutes,
      required final List<WateringSchedule> schedules,
      required this.calibration})
      : _schedules = schedules;

  factory _$AutomationConfigImpl.fromJson(Map<String, dynamic> json) =>
      _$$AutomationConfigImplFromJson(json);

  @override
  final String deviceId;
  @override
  final int startThreshold;
  @override
  final int stopThreshold;
  @override
  final int maxPumpRuntimeMinutes;
  final List<WateringSchedule> _schedules;
  @override
  List<WateringSchedule> get schedules {
    if (_schedules is EqualUnmodifiableListView) return _schedules;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_schedules);
  }

  @override
  final SensorCalibration calibration;

  @override
  String toString() {
    return 'AutomationConfig(deviceId: $deviceId, startThreshold: $startThreshold, stopThreshold: $stopThreshold, maxPumpRuntimeMinutes: $maxPumpRuntimeMinutes, schedules: $schedules, calibration: $calibration)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AutomationConfigImpl &&
            (identical(other.deviceId, deviceId) ||
                other.deviceId == deviceId) &&
            (identical(other.startThreshold, startThreshold) ||
                other.startThreshold == startThreshold) &&
            (identical(other.stopThreshold, stopThreshold) ||
                other.stopThreshold == stopThreshold) &&
            (identical(other.maxPumpRuntimeMinutes, maxPumpRuntimeMinutes) ||
                other.maxPumpRuntimeMinutes == maxPumpRuntimeMinutes) &&
            const DeepCollectionEquality()
                .equals(other._schedules, _schedules) &&
            (identical(other.calibration, calibration) ||
                other.calibration == calibration));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      deviceId,
      startThreshold,
      stopThreshold,
      maxPumpRuntimeMinutes,
      const DeepCollectionEquality().hash(_schedules),
      calibration);

  /// Create a copy of AutomationConfig
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AutomationConfigImplCopyWith<_$AutomationConfigImpl> get copyWith =>
      __$$AutomationConfigImplCopyWithImpl<_$AutomationConfigImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AutomationConfigImplToJson(
      this,
    );
  }
}

abstract class _AutomationConfig implements AutomationConfig {
  const factory _AutomationConfig(
      {required final String deviceId,
      required final int startThreshold,
      required final int stopThreshold,
      required final int maxPumpRuntimeMinutes,
      required final List<WateringSchedule> schedules,
      required final SensorCalibration calibration}) = _$AutomationConfigImpl;

  factory _AutomationConfig.fromJson(Map<String, dynamic> json) =
      _$AutomationConfigImpl.fromJson;

  @override
  String get deviceId;
  @override
  int get startThreshold;
  @override
  int get stopThreshold;
  @override
  int get maxPumpRuntimeMinutes;
  @override
  List<WateringSchedule> get schedules;
  @override
  SensorCalibration get calibration;

  /// Create a copy of AutomationConfig
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AutomationConfigImplCopyWith<_$AutomationConfigImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
