// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sensor_reading.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SensorReading _$SensorReadingFromJson(Map<String, dynamic> json) {
  return _SensorReading.fromJson(json);
}

/// @nodoc
mixin _$SensorReading {
  String get deviceId => throw _privateConstructorUsedError;
  double get moisturePercent => throw _privateConstructorUsedError;
  double get temperatureC => throw _privateConstructorUsedError;
  double get humidityPercent => throw _privateConstructorUsedError;
  double get tankLevelPercent => throw _privateConstructorUsedError;
  bool get pumpOn => throw _privateConstructorUsedError;
  IrrigationMode get mode => throw _privateConstructorUsedError;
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
      {String deviceId,
      double moisturePercent,
      double temperatureC,
      double humidityPercent,
      double tankLevelPercent,
      bool pumpOn,
      IrrigationMode mode,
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
    Object? deviceId = null,
    Object? moisturePercent = null,
    Object? temperatureC = null,
    Object? humidityPercent = null,
    Object? tankLevelPercent = null,
    Object? pumpOn = null,
    Object? mode = null,
    Object? timestamp = null,
  }) {
    return _then(_value.copyWith(
      deviceId: null == deviceId
          ? _value.deviceId
          : deviceId // ignore: cast_nullable_to_non_nullable
              as String,
      moisturePercent: null == moisturePercent
          ? _value.moisturePercent
          : moisturePercent // ignore: cast_nullable_to_non_nullable
              as double,
      temperatureC: null == temperatureC
          ? _value.temperatureC
          : temperatureC // ignore: cast_nullable_to_non_nullable
              as double,
      humidityPercent: null == humidityPercent
          ? _value.humidityPercent
          : humidityPercent // ignore: cast_nullable_to_non_nullable
              as double,
      tankLevelPercent: null == tankLevelPercent
          ? _value.tankLevelPercent
          : tankLevelPercent // ignore: cast_nullable_to_non_nullable
              as double,
      pumpOn: null == pumpOn
          ? _value.pumpOn
          : pumpOn // ignore: cast_nullable_to_non_nullable
              as bool,
      mode: null == mode
          ? _value.mode
          : mode // ignore: cast_nullable_to_non_nullable
              as IrrigationMode,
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
      {String deviceId,
      double moisturePercent,
      double temperatureC,
      double humidityPercent,
      double tankLevelPercent,
      bool pumpOn,
      IrrigationMode mode,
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
    Object? deviceId = null,
    Object? moisturePercent = null,
    Object? temperatureC = null,
    Object? humidityPercent = null,
    Object? tankLevelPercent = null,
    Object? pumpOn = null,
    Object? mode = null,
    Object? timestamp = null,
  }) {
    return _then(_$SensorReadingImpl(
      deviceId: null == deviceId
          ? _value.deviceId
          : deviceId // ignore: cast_nullable_to_non_nullable
              as String,
      moisturePercent: null == moisturePercent
          ? _value.moisturePercent
          : moisturePercent // ignore: cast_nullable_to_non_nullable
              as double,
      temperatureC: null == temperatureC
          ? _value.temperatureC
          : temperatureC // ignore: cast_nullable_to_non_nullable
              as double,
      humidityPercent: null == humidityPercent
          ? _value.humidityPercent
          : humidityPercent // ignore: cast_nullable_to_non_nullable
              as double,
      tankLevelPercent: null == tankLevelPercent
          ? _value.tankLevelPercent
          : tankLevelPercent // ignore: cast_nullable_to_non_nullable
              as double,
      pumpOn: null == pumpOn
          ? _value.pumpOn
          : pumpOn // ignore: cast_nullable_to_non_nullable
              as bool,
      mode: null == mode
          ? _value.mode
          : mode // ignore: cast_nullable_to_non_nullable
              as IrrigationMode,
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
      {required this.deviceId,
      required this.moisturePercent,
      required this.temperatureC,
      required this.humidityPercent,
      required this.tankLevelPercent,
      required this.pumpOn,
      required this.mode,
      required this.timestamp});

  factory _$SensorReadingImpl.fromJson(Map<String, dynamic> json) =>
      _$$SensorReadingImplFromJson(json);

  @override
  final String deviceId;
  @override
  final double moisturePercent;
  @override
  final double temperatureC;
  @override
  final double humidityPercent;
  @override
  final double tankLevelPercent;
  @override
  final bool pumpOn;
  @override
  final IrrigationMode mode;
  @override
  final DateTime timestamp;

  @override
  String toString() {
    return 'SensorReading(deviceId: $deviceId, moisturePercent: $moisturePercent, temperatureC: $temperatureC, humidityPercent: $humidityPercent, tankLevelPercent: $tankLevelPercent, pumpOn: $pumpOn, mode: $mode, timestamp: $timestamp)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SensorReadingImpl &&
            (identical(other.deviceId, deviceId) ||
                other.deviceId == deviceId) &&
            (identical(other.moisturePercent, moisturePercent) ||
                other.moisturePercent == moisturePercent) &&
            (identical(other.temperatureC, temperatureC) ||
                other.temperatureC == temperatureC) &&
            (identical(other.humidityPercent, humidityPercent) ||
                other.humidityPercent == humidityPercent) &&
            (identical(other.tankLevelPercent, tankLevelPercent) ||
                other.tankLevelPercent == tankLevelPercent) &&
            (identical(other.pumpOn, pumpOn) || other.pumpOn == pumpOn) &&
            (identical(other.mode, mode) || other.mode == mode) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, deviceId, moisturePercent,
      temperatureC, humidityPercent, tankLevelPercent, pumpOn, mode, timestamp);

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
      {required final String deviceId,
      required final double moisturePercent,
      required final double temperatureC,
      required final double humidityPercent,
      required final double tankLevelPercent,
      required final bool pumpOn,
      required final IrrigationMode mode,
      required final DateTime timestamp}) = _$SensorReadingImpl;

  factory _SensorReading.fromJson(Map<String, dynamic> json) =
      _$SensorReadingImpl.fromJson;

  @override
  String get deviceId;
  @override
  double get moisturePercent;
  @override
  double get temperatureC;
  @override
  double get humidityPercent;
  @override
  double get tankLevelPercent;
  @override
  bool get pumpOn;
  @override
  IrrigationMode get mode;
  @override
  DateTime get timestamp;

  /// Create a copy of SensorReading
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SensorReadingImplCopyWith<_$SensorReadingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
