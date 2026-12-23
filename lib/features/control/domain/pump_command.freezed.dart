// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pump_command.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

PumpState _$PumpStateFromJson(Map<String, dynamic> json) {
  return _PumpState.fromJson(json);
}

/// @nodoc
mixin _$PumpState {
  String get deviceId => throw _privateConstructorUsedError;
  bool get isOn => throw _privateConstructorUsedError;
  bool get isPending => throw _privateConstructorUsedError;
  IrrigationMode get mode => throw _privateConstructorUsedError;
  int get manualDurationMinutes => throw _privateConstructorUsedError;
  int get maxRuntimeMinutes => throw _privateConstructorUsedError;
  DateTime? get startedAt => throw _privateConstructorUsedError;

  /// Serializes this PumpState to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PumpState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PumpStateCopyWith<PumpState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PumpStateCopyWith<$Res> {
  factory $PumpStateCopyWith(PumpState value, $Res Function(PumpState) then) =
      _$PumpStateCopyWithImpl<$Res, PumpState>;
  @useResult
  $Res call(
      {String deviceId,
      bool isOn,
      bool isPending,
      IrrigationMode mode,
      int manualDurationMinutes,
      int maxRuntimeMinutes,
      DateTime? startedAt});
}

/// @nodoc
class _$PumpStateCopyWithImpl<$Res, $Val extends PumpState>
    implements $PumpStateCopyWith<$Res> {
  _$PumpStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PumpState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? deviceId = null,
    Object? isOn = null,
    Object? isPending = null,
    Object? mode = null,
    Object? manualDurationMinutes = null,
    Object? maxRuntimeMinutes = null,
    Object? startedAt = freezed,
  }) {
    return _then(_value.copyWith(
      deviceId: null == deviceId
          ? _value.deviceId
          : deviceId // ignore: cast_nullable_to_non_nullable
              as String,
      isOn: null == isOn
          ? _value.isOn
          : isOn // ignore: cast_nullable_to_non_nullable
              as bool,
      isPending: null == isPending
          ? _value.isPending
          : isPending // ignore: cast_nullable_to_non_nullable
              as bool,
      mode: null == mode
          ? _value.mode
          : mode // ignore: cast_nullable_to_non_nullable
              as IrrigationMode,
      manualDurationMinutes: null == manualDurationMinutes
          ? _value.manualDurationMinutes
          : manualDurationMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      maxRuntimeMinutes: null == maxRuntimeMinutes
          ? _value.maxRuntimeMinutes
          : maxRuntimeMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      startedAt: freezed == startedAt
          ? _value.startedAt
          : startedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PumpStateImplCopyWith<$Res>
    implements $PumpStateCopyWith<$Res> {
  factory _$$PumpStateImplCopyWith(
          _$PumpStateImpl value, $Res Function(_$PumpStateImpl) then) =
      __$$PumpStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String deviceId,
      bool isOn,
      bool isPending,
      IrrigationMode mode,
      int manualDurationMinutes,
      int maxRuntimeMinutes,
      DateTime? startedAt});
}

/// @nodoc
class __$$PumpStateImplCopyWithImpl<$Res>
    extends _$PumpStateCopyWithImpl<$Res, _$PumpStateImpl>
    implements _$$PumpStateImplCopyWith<$Res> {
  __$$PumpStateImplCopyWithImpl(
      _$PumpStateImpl _value, $Res Function(_$PumpStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of PumpState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? deviceId = null,
    Object? isOn = null,
    Object? isPending = null,
    Object? mode = null,
    Object? manualDurationMinutes = null,
    Object? maxRuntimeMinutes = null,
    Object? startedAt = freezed,
  }) {
    return _then(_$PumpStateImpl(
      deviceId: null == deviceId
          ? _value.deviceId
          : deviceId // ignore: cast_nullable_to_non_nullable
              as String,
      isOn: null == isOn
          ? _value.isOn
          : isOn // ignore: cast_nullable_to_non_nullable
              as bool,
      isPending: null == isPending
          ? _value.isPending
          : isPending // ignore: cast_nullable_to_non_nullable
              as bool,
      mode: null == mode
          ? _value.mode
          : mode // ignore: cast_nullable_to_non_nullable
              as IrrigationMode,
      manualDurationMinutes: null == manualDurationMinutes
          ? _value.manualDurationMinutes
          : manualDurationMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      maxRuntimeMinutes: null == maxRuntimeMinutes
          ? _value.maxRuntimeMinutes
          : maxRuntimeMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      startedAt: freezed == startedAt
          ? _value.startedAt
          : startedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PumpStateImpl implements _PumpState {
  const _$PumpStateImpl(
      {required this.deviceId,
      required this.isOn,
      required this.isPending,
      required this.mode,
      required this.manualDurationMinutes,
      required this.maxRuntimeMinutes,
      this.startedAt});

  factory _$PumpStateImpl.fromJson(Map<String, dynamic> json) =>
      _$$PumpStateImplFromJson(json);

  @override
  final String deviceId;
  @override
  final bool isOn;
  @override
  final bool isPending;
  @override
  final IrrigationMode mode;
  @override
  final int manualDurationMinutes;
  @override
  final int maxRuntimeMinutes;
  @override
  final DateTime? startedAt;

  @override
  String toString() {
    return 'PumpState(deviceId: $deviceId, isOn: $isOn, isPending: $isPending, mode: $mode, manualDurationMinutes: $manualDurationMinutes, maxRuntimeMinutes: $maxRuntimeMinutes, startedAt: $startedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PumpStateImpl &&
            (identical(other.deviceId, deviceId) ||
                other.deviceId == deviceId) &&
            (identical(other.isOn, isOn) || other.isOn == isOn) &&
            (identical(other.isPending, isPending) ||
                other.isPending == isPending) &&
            (identical(other.mode, mode) || other.mode == mode) &&
            (identical(other.manualDurationMinutes, manualDurationMinutes) ||
                other.manualDurationMinutes == manualDurationMinutes) &&
            (identical(other.maxRuntimeMinutes, maxRuntimeMinutes) ||
                other.maxRuntimeMinutes == maxRuntimeMinutes) &&
            (identical(other.startedAt, startedAt) ||
                other.startedAt == startedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, deviceId, isOn, isPending, mode,
      manualDurationMinutes, maxRuntimeMinutes, startedAt);

  /// Create a copy of PumpState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PumpStateImplCopyWith<_$PumpStateImpl> get copyWith =>
      __$$PumpStateImplCopyWithImpl<_$PumpStateImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PumpStateImplToJson(
      this,
    );
  }
}

abstract class _PumpState implements PumpState {
  const factory _PumpState(
      {required final String deviceId,
      required final bool isOn,
      required final bool isPending,
      required final IrrigationMode mode,
      required final int manualDurationMinutes,
      required final int maxRuntimeMinutes,
      final DateTime? startedAt}) = _$PumpStateImpl;

  factory _PumpState.fromJson(Map<String, dynamic> json) =
      _$PumpStateImpl.fromJson;

  @override
  String get deviceId;
  @override
  bool get isOn;
  @override
  bool get isPending;
  @override
  IrrigationMode get mode;
  @override
  int get manualDurationMinutes;
  @override
  int get maxRuntimeMinutes;
  @override
  DateTime? get startedAt;

  /// Create a copy of PumpState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PumpStateImplCopyWith<_$PumpStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
