// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'history_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

HistoryPoint _$HistoryPointFromJson(Map<String, dynamic> json) {
  return _HistoryPoint.fromJson(json);
}

/// @nodoc
mixin _$HistoryPoint {
  DateTime get timestamp => throw _privateConstructorUsedError;
  double get moisturePercent => throw _privateConstructorUsedError;
  double get temperatureC => throw _privateConstructorUsedError;
  double get humidityPercent => throw _privateConstructorUsedError;

  /// Serializes this HistoryPoint to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of HistoryPoint
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $HistoryPointCopyWith<HistoryPoint> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HistoryPointCopyWith<$Res> {
  factory $HistoryPointCopyWith(
          HistoryPoint value, $Res Function(HistoryPoint) then) =
      _$HistoryPointCopyWithImpl<$Res, HistoryPoint>;
  @useResult
  $Res call(
      {DateTime timestamp,
      double moisturePercent,
      double temperatureC,
      double humidityPercent});
}

/// @nodoc
class _$HistoryPointCopyWithImpl<$Res, $Val extends HistoryPoint>
    implements $HistoryPointCopyWith<$Res> {
  _$HistoryPointCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of HistoryPoint
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? timestamp = null,
    Object? moisturePercent = null,
    Object? temperatureC = null,
    Object? humidityPercent = null,
  }) {
    return _then(_value.copyWith(
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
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
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$HistoryPointImplCopyWith<$Res>
    implements $HistoryPointCopyWith<$Res> {
  factory _$$HistoryPointImplCopyWith(
          _$HistoryPointImpl value, $Res Function(_$HistoryPointImpl) then) =
      __$$HistoryPointImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {DateTime timestamp,
      double moisturePercent,
      double temperatureC,
      double humidityPercent});
}

/// @nodoc
class __$$HistoryPointImplCopyWithImpl<$Res>
    extends _$HistoryPointCopyWithImpl<$Res, _$HistoryPointImpl>
    implements _$$HistoryPointImplCopyWith<$Res> {
  __$$HistoryPointImplCopyWithImpl(
      _$HistoryPointImpl _value, $Res Function(_$HistoryPointImpl) _then)
      : super(_value, _then);

  /// Create a copy of HistoryPoint
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? timestamp = null,
    Object? moisturePercent = null,
    Object? temperatureC = null,
    Object? humidityPercent = null,
  }) {
    return _then(_$HistoryPointImpl(
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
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
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$HistoryPointImpl implements _HistoryPoint {
  const _$HistoryPointImpl(
      {required this.timestamp,
      required this.moisturePercent,
      required this.temperatureC,
      required this.humidityPercent});

  factory _$HistoryPointImpl.fromJson(Map<String, dynamic> json) =>
      _$$HistoryPointImplFromJson(json);

  @override
  final DateTime timestamp;
  @override
  final double moisturePercent;
  @override
  final double temperatureC;
  @override
  final double humidityPercent;

  @override
  String toString() {
    return 'HistoryPoint(timestamp: $timestamp, moisturePercent: $moisturePercent, temperatureC: $temperatureC, humidityPercent: $humidityPercent)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HistoryPointImpl &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.moisturePercent, moisturePercent) ||
                other.moisturePercent == moisturePercent) &&
            (identical(other.temperatureC, temperatureC) ||
                other.temperatureC == temperatureC) &&
            (identical(other.humidityPercent, humidityPercent) ||
                other.humidityPercent == humidityPercent));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, timestamp, moisturePercent, temperatureC, humidityPercent);

  /// Create a copy of HistoryPoint
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$HistoryPointImplCopyWith<_$HistoryPointImpl> get copyWith =>
      __$$HistoryPointImplCopyWithImpl<_$HistoryPointImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$HistoryPointImplToJson(
      this,
    );
  }
}

abstract class _HistoryPoint implements HistoryPoint {
  const factory _HistoryPoint(
      {required final DateTime timestamp,
      required final double moisturePercent,
      required final double temperatureC,
      required final double humidityPercent}) = _$HistoryPointImpl;

  factory _HistoryPoint.fromJson(Map<String, dynamic> json) =
      _$HistoryPointImpl.fromJson;

  @override
  DateTime get timestamp;
  @override
  double get moisturePercent;
  @override
  double get temperatureC;
  @override
  double get humidityPercent;

  /// Create a copy of HistoryPoint
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$HistoryPointImplCopyWith<_$HistoryPointImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PumpLogEntry _$PumpLogEntryFromJson(Map<String, dynamic> json) {
  return _PumpLogEntry.fromJson(json);
}

/// @nodoc
mixin _$PumpLogEntry {
  String get id => throw _privateConstructorUsedError;
  DateTime get startedAt => throw _privateConstructorUsedError;
  int get durationMinutes => throw _privateConstructorUsedError;
  PumpTrigger get trigger => throw _privateConstructorUsedError;

  /// Serializes this PumpLogEntry to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PumpLogEntry
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PumpLogEntryCopyWith<PumpLogEntry> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PumpLogEntryCopyWith<$Res> {
  factory $PumpLogEntryCopyWith(
          PumpLogEntry value, $Res Function(PumpLogEntry) then) =
      _$PumpLogEntryCopyWithImpl<$Res, PumpLogEntry>;
  @useResult
  $Res call(
      {String id,
      DateTime startedAt,
      int durationMinutes,
      PumpTrigger trigger});
}

/// @nodoc
class _$PumpLogEntryCopyWithImpl<$Res, $Val extends PumpLogEntry>
    implements $PumpLogEntryCopyWith<$Res> {
  _$PumpLogEntryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PumpLogEntry
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? startedAt = null,
    Object? durationMinutes = null,
    Object? trigger = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      startedAt: null == startedAt
          ? _value.startedAt
          : startedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      durationMinutes: null == durationMinutes
          ? _value.durationMinutes
          : durationMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      trigger: null == trigger
          ? _value.trigger
          : trigger // ignore: cast_nullable_to_non_nullable
              as PumpTrigger,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PumpLogEntryImplCopyWith<$Res>
    implements $PumpLogEntryCopyWith<$Res> {
  factory _$$PumpLogEntryImplCopyWith(
          _$PumpLogEntryImpl value, $Res Function(_$PumpLogEntryImpl) then) =
      __$$PumpLogEntryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      DateTime startedAt,
      int durationMinutes,
      PumpTrigger trigger});
}

/// @nodoc
class __$$PumpLogEntryImplCopyWithImpl<$Res>
    extends _$PumpLogEntryCopyWithImpl<$Res, _$PumpLogEntryImpl>
    implements _$$PumpLogEntryImplCopyWith<$Res> {
  __$$PumpLogEntryImplCopyWithImpl(
      _$PumpLogEntryImpl _value, $Res Function(_$PumpLogEntryImpl) _then)
      : super(_value, _then);

  /// Create a copy of PumpLogEntry
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? startedAt = null,
    Object? durationMinutes = null,
    Object? trigger = null,
  }) {
    return _then(_$PumpLogEntryImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      startedAt: null == startedAt
          ? _value.startedAt
          : startedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      durationMinutes: null == durationMinutes
          ? _value.durationMinutes
          : durationMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      trigger: null == trigger
          ? _value.trigger
          : trigger // ignore: cast_nullable_to_non_nullable
              as PumpTrigger,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PumpLogEntryImpl implements _PumpLogEntry {
  const _$PumpLogEntryImpl(
      {required this.id,
      required this.startedAt,
      required this.durationMinutes,
      required this.trigger});

  factory _$PumpLogEntryImpl.fromJson(Map<String, dynamic> json) =>
      _$$PumpLogEntryImplFromJson(json);

  @override
  final String id;
  @override
  final DateTime startedAt;
  @override
  final int durationMinutes;
  @override
  final PumpTrigger trigger;

  @override
  String toString() {
    return 'PumpLogEntry(id: $id, startedAt: $startedAt, durationMinutes: $durationMinutes, trigger: $trigger)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PumpLogEntryImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.startedAt, startedAt) ||
                other.startedAt == startedAt) &&
            (identical(other.durationMinutes, durationMinutes) ||
                other.durationMinutes == durationMinutes) &&
            (identical(other.trigger, trigger) || other.trigger == trigger));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, startedAt, durationMinutes, trigger);

  /// Create a copy of PumpLogEntry
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PumpLogEntryImplCopyWith<_$PumpLogEntryImpl> get copyWith =>
      __$$PumpLogEntryImplCopyWithImpl<_$PumpLogEntryImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PumpLogEntryImplToJson(
      this,
    );
  }
}

abstract class _PumpLogEntry implements PumpLogEntry {
  const factory _PumpLogEntry(
      {required final String id,
      required final DateTime startedAt,
      required final int durationMinutes,
      required final PumpTrigger trigger}) = _$PumpLogEntryImpl;

  factory _PumpLogEntry.fromJson(Map<String, dynamic> json) =
      _$PumpLogEntryImpl.fromJson;

  @override
  String get id;
  @override
  DateTime get startedAt;
  @override
  int get durationMinutes;
  @override
  PumpTrigger get trigger;

  /// Create a copy of PumpLogEntry
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PumpLogEntryImplCopyWith<_$PumpLogEntryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DeviceHistoryBundle _$DeviceHistoryBundleFromJson(Map<String, dynamic> json) {
  return _DeviceHistoryBundle.fromJson(json);
}

/// @nodoc
mixin _$DeviceHistoryBundle {
  List<HistoryPoint> get points => throw _privateConstructorUsedError;
  List<PumpLogEntry> get pumpLogs => throw _privateConstructorUsedError;

  /// Serializes this DeviceHistoryBundle to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DeviceHistoryBundle
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DeviceHistoryBundleCopyWith<DeviceHistoryBundle> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DeviceHistoryBundleCopyWith<$Res> {
  factory $DeviceHistoryBundleCopyWith(
          DeviceHistoryBundle value, $Res Function(DeviceHistoryBundle) then) =
      _$DeviceHistoryBundleCopyWithImpl<$Res, DeviceHistoryBundle>;
  @useResult
  $Res call({List<HistoryPoint> points, List<PumpLogEntry> pumpLogs});
}

/// @nodoc
class _$DeviceHistoryBundleCopyWithImpl<$Res, $Val extends DeviceHistoryBundle>
    implements $DeviceHistoryBundleCopyWith<$Res> {
  _$DeviceHistoryBundleCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DeviceHistoryBundle
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? points = null,
    Object? pumpLogs = null,
  }) {
    return _then(_value.copyWith(
      points: null == points
          ? _value.points
          : points // ignore: cast_nullable_to_non_nullable
              as List<HistoryPoint>,
      pumpLogs: null == pumpLogs
          ? _value.pumpLogs
          : pumpLogs // ignore: cast_nullable_to_non_nullable
              as List<PumpLogEntry>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DeviceHistoryBundleImplCopyWith<$Res>
    implements $DeviceHistoryBundleCopyWith<$Res> {
  factory _$$DeviceHistoryBundleImplCopyWith(_$DeviceHistoryBundleImpl value,
          $Res Function(_$DeviceHistoryBundleImpl) then) =
      __$$DeviceHistoryBundleImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<HistoryPoint> points, List<PumpLogEntry> pumpLogs});
}

/// @nodoc
class __$$DeviceHistoryBundleImplCopyWithImpl<$Res>
    extends _$DeviceHistoryBundleCopyWithImpl<$Res, _$DeviceHistoryBundleImpl>
    implements _$$DeviceHistoryBundleImplCopyWith<$Res> {
  __$$DeviceHistoryBundleImplCopyWithImpl(_$DeviceHistoryBundleImpl _value,
      $Res Function(_$DeviceHistoryBundleImpl) _then)
      : super(_value, _then);

  /// Create a copy of DeviceHistoryBundle
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? points = null,
    Object? pumpLogs = null,
  }) {
    return _then(_$DeviceHistoryBundleImpl(
      points: null == points
          ? _value._points
          : points // ignore: cast_nullable_to_non_nullable
              as List<HistoryPoint>,
      pumpLogs: null == pumpLogs
          ? _value._pumpLogs
          : pumpLogs // ignore: cast_nullable_to_non_nullable
              as List<PumpLogEntry>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DeviceHistoryBundleImpl implements _DeviceHistoryBundle {
  const _$DeviceHistoryBundleImpl(
      {required final List<HistoryPoint> points,
      required final List<PumpLogEntry> pumpLogs})
      : _points = points,
        _pumpLogs = pumpLogs;

  factory _$DeviceHistoryBundleImpl.fromJson(Map<String, dynamic> json) =>
      _$$DeviceHistoryBundleImplFromJson(json);

  final List<HistoryPoint> _points;
  @override
  List<HistoryPoint> get points {
    if (_points is EqualUnmodifiableListView) return _points;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_points);
  }

  final List<PumpLogEntry> _pumpLogs;
  @override
  List<PumpLogEntry> get pumpLogs {
    if (_pumpLogs is EqualUnmodifiableListView) return _pumpLogs;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_pumpLogs);
  }

  @override
  String toString() {
    return 'DeviceHistoryBundle(points: $points, pumpLogs: $pumpLogs)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DeviceHistoryBundleImpl &&
            const DeepCollectionEquality().equals(other._points, _points) &&
            const DeepCollectionEquality().equals(other._pumpLogs, _pumpLogs));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_points),
      const DeepCollectionEquality().hash(_pumpLogs));

  /// Create a copy of DeviceHistoryBundle
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DeviceHistoryBundleImplCopyWith<_$DeviceHistoryBundleImpl> get copyWith =>
      __$$DeviceHistoryBundleImplCopyWithImpl<_$DeviceHistoryBundleImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DeviceHistoryBundleImplToJson(
      this,
    );
  }
}

abstract class _DeviceHistoryBundle implements DeviceHistoryBundle {
  const factory _DeviceHistoryBundle(
      {required final List<HistoryPoint> points,
      required final List<PumpLogEntry> pumpLogs}) = _$DeviceHistoryBundleImpl;

  factory _DeviceHistoryBundle.fromJson(Map<String, dynamic> json) =
      _$DeviceHistoryBundleImpl.fromJson;

  @override
  List<HistoryPoint> get points;
  @override
  List<PumpLogEntry> get pumpLogs;

  /// Create a copy of DeviceHistoryBundle
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DeviceHistoryBundleImplCopyWith<_$DeviceHistoryBundleImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
