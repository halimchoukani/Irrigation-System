// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'alert_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

AlertItem _$AlertItemFromJson(Map<String, dynamic> json) {
  return _AlertItem.fromJson(json);
}

/// @nodoc
mixin _$AlertItem {
  String get id => throw _privateConstructorUsedError;
  String get deviceName => throw _privateConstructorUsedError;
  AlertKind get kind => throw _privateConstructorUsedError;
  DateTime get timestamp => throw _privateConstructorUsedError;
  bool get isRead => throw _privateConstructorUsedError;

  /// Serializes this AlertItem to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AlertItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AlertItemCopyWith<AlertItem> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AlertItemCopyWith<$Res> {
  factory $AlertItemCopyWith(AlertItem value, $Res Function(AlertItem) then) =
      _$AlertItemCopyWithImpl<$Res, AlertItem>;
  @useResult
  $Res call(
      {String id,
      String deviceName,
      AlertKind kind,
      DateTime timestamp,
      bool isRead});
}

/// @nodoc
class _$AlertItemCopyWithImpl<$Res, $Val extends AlertItem>
    implements $AlertItemCopyWith<$Res> {
  _$AlertItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AlertItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? deviceName = null,
    Object? kind = null,
    Object? timestamp = null,
    Object? isRead = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      deviceName: null == deviceName
          ? _value.deviceName
          : deviceName // ignore: cast_nullable_to_non_nullable
              as String,
      kind: null == kind
          ? _value.kind
          : kind // ignore: cast_nullable_to_non_nullable
              as AlertKind,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      isRead: null == isRead
          ? _value.isRead
          : isRead // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AlertItemImplCopyWith<$Res>
    implements $AlertItemCopyWith<$Res> {
  factory _$$AlertItemImplCopyWith(
          _$AlertItemImpl value, $Res Function(_$AlertItemImpl) then) =
      __$$AlertItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String deviceName,
      AlertKind kind,
      DateTime timestamp,
      bool isRead});
}

/// @nodoc
class __$$AlertItemImplCopyWithImpl<$Res>
    extends _$AlertItemCopyWithImpl<$Res, _$AlertItemImpl>
    implements _$$AlertItemImplCopyWith<$Res> {
  __$$AlertItemImplCopyWithImpl(
      _$AlertItemImpl _value, $Res Function(_$AlertItemImpl) _then)
      : super(_value, _then);

  /// Create a copy of AlertItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? deviceName = null,
    Object? kind = null,
    Object? timestamp = null,
    Object? isRead = null,
  }) {
    return _then(_$AlertItemImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      deviceName: null == deviceName
          ? _value.deviceName
          : deviceName // ignore: cast_nullable_to_non_nullable
              as String,
      kind: null == kind
          ? _value.kind
          : kind // ignore: cast_nullable_to_non_nullable
              as AlertKind,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      isRead: null == isRead
          ? _value.isRead
          : isRead // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AlertItemImpl implements _AlertItem {
  const _$AlertItemImpl(
      {required this.id,
      required this.deviceName,
      required this.kind,
      required this.timestamp,
      required this.isRead});

  factory _$AlertItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$AlertItemImplFromJson(json);

  @override
  final String id;
  @override
  final String deviceName;
  @override
  final AlertKind kind;
  @override
  final DateTime timestamp;
  @override
  final bool isRead;

  @override
  String toString() {
    return 'AlertItem(id: $id, deviceName: $deviceName, kind: $kind, timestamp: $timestamp, isRead: $isRead)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AlertItemImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.deviceName, deviceName) ||
                other.deviceName == deviceName) &&
            (identical(other.kind, kind) || other.kind == kind) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.isRead, isRead) || other.isRead == isRead));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, deviceName, kind, timestamp, isRead);

  /// Create a copy of AlertItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AlertItemImplCopyWith<_$AlertItemImpl> get copyWith =>
      __$$AlertItemImplCopyWithImpl<_$AlertItemImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AlertItemImplToJson(
      this,
    );
  }
}

abstract class _AlertItem implements AlertItem {
  const factory _AlertItem(
      {required final String id,
      required final String deviceName,
      required final AlertKind kind,
      required final DateTime timestamp,
      required final bool isRead}) = _$AlertItemImpl;

  factory _AlertItem.fromJson(Map<String, dynamic> json) =
      _$AlertItemImpl.fromJson;

  @override
  String get id;
  @override
  String get deviceName;
  @override
  AlertKind get kind;
  @override
  DateTime get timestamp;
  @override
  bool get isRead;

  /// Create a copy of AlertItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AlertItemImplCopyWith<_$AlertItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

NotificationPreferences _$NotificationPreferencesFromJson(
    Map<String, dynamic> json) {
  return _NotificationPreferences.fromJson(json);
}

/// @nodoc
mixin _$NotificationPreferences {
  bool get drySoilEnabled => throw _privateConstructorUsedError;
  bool get lowTankEnabled => throw _privateConstructorUsedError;
  bool get deviceOfflineEnabled => throw _privateConstructorUsedError;
  bool get sensorFailureEnabled => throw _privateConstructorUsedError;
  int get offlineTimeoutMinutes => throw _privateConstructorUsedError;

  /// Serializes this NotificationPreferences to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of NotificationPreferences
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $NotificationPreferencesCopyWith<NotificationPreferences> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NotificationPreferencesCopyWith<$Res> {
  factory $NotificationPreferencesCopyWith(NotificationPreferences value,
          $Res Function(NotificationPreferences) then) =
      _$NotificationPreferencesCopyWithImpl<$Res, NotificationPreferences>;
  @useResult
  $Res call(
      {bool drySoilEnabled,
      bool lowTankEnabled,
      bool deviceOfflineEnabled,
      bool sensorFailureEnabled,
      int offlineTimeoutMinutes});
}

/// @nodoc
class _$NotificationPreferencesCopyWithImpl<$Res,
        $Val extends NotificationPreferences>
    implements $NotificationPreferencesCopyWith<$Res> {
  _$NotificationPreferencesCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of NotificationPreferences
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? drySoilEnabled = null,
    Object? lowTankEnabled = null,
    Object? deviceOfflineEnabled = null,
    Object? sensorFailureEnabled = null,
    Object? offlineTimeoutMinutes = null,
  }) {
    return _then(_value.copyWith(
      drySoilEnabled: null == drySoilEnabled
          ? _value.drySoilEnabled
          : drySoilEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      lowTankEnabled: null == lowTankEnabled
          ? _value.lowTankEnabled
          : lowTankEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      deviceOfflineEnabled: null == deviceOfflineEnabled
          ? _value.deviceOfflineEnabled
          : deviceOfflineEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      sensorFailureEnabled: null == sensorFailureEnabled
          ? _value.sensorFailureEnabled
          : sensorFailureEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      offlineTimeoutMinutes: null == offlineTimeoutMinutes
          ? _value.offlineTimeoutMinutes
          : offlineTimeoutMinutes // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$NotificationPreferencesImplCopyWith<$Res>
    implements $NotificationPreferencesCopyWith<$Res> {
  factory _$$NotificationPreferencesImplCopyWith(
          _$NotificationPreferencesImpl value,
          $Res Function(_$NotificationPreferencesImpl) then) =
      __$$NotificationPreferencesImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool drySoilEnabled,
      bool lowTankEnabled,
      bool deviceOfflineEnabled,
      bool sensorFailureEnabled,
      int offlineTimeoutMinutes});
}

/// @nodoc
class __$$NotificationPreferencesImplCopyWithImpl<$Res>
    extends _$NotificationPreferencesCopyWithImpl<$Res,
        _$NotificationPreferencesImpl>
    implements _$$NotificationPreferencesImplCopyWith<$Res> {
  __$$NotificationPreferencesImplCopyWithImpl(
      _$NotificationPreferencesImpl _value,
      $Res Function(_$NotificationPreferencesImpl) _then)
      : super(_value, _then);

  /// Create a copy of NotificationPreferences
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? drySoilEnabled = null,
    Object? lowTankEnabled = null,
    Object? deviceOfflineEnabled = null,
    Object? sensorFailureEnabled = null,
    Object? offlineTimeoutMinutes = null,
  }) {
    return _then(_$NotificationPreferencesImpl(
      drySoilEnabled: null == drySoilEnabled
          ? _value.drySoilEnabled
          : drySoilEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      lowTankEnabled: null == lowTankEnabled
          ? _value.lowTankEnabled
          : lowTankEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      deviceOfflineEnabled: null == deviceOfflineEnabled
          ? _value.deviceOfflineEnabled
          : deviceOfflineEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      sensorFailureEnabled: null == sensorFailureEnabled
          ? _value.sensorFailureEnabled
          : sensorFailureEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      offlineTimeoutMinutes: null == offlineTimeoutMinutes
          ? _value.offlineTimeoutMinutes
          : offlineTimeoutMinutes // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$NotificationPreferencesImpl implements _NotificationPreferences {
  const _$NotificationPreferencesImpl(
      {this.drySoilEnabled = true,
      this.lowTankEnabled = true,
      this.deviceOfflineEnabled = true,
      this.sensorFailureEnabled = true,
      this.offlineTimeoutMinutes = 15});

  factory _$NotificationPreferencesImpl.fromJson(Map<String, dynamic> json) =>
      _$$NotificationPreferencesImplFromJson(json);

  @override
  @JsonKey()
  final bool drySoilEnabled;
  @override
  @JsonKey()
  final bool lowTankEnabled;
  @override
  @JsonKey()
  final bool deviceOfflineEnabled;
  @override
  @JsonKey()
  final bool sensorFailureEnabled;
  @override
  @JsonKey()
  final int offlineTimeoutMinutes;

  @override
  String toString() {
    return 'NotificationPreferences(drySoilEnabled: $drySoilEnabled, lowTankEnabled: $lowTankEnabled, deviceOfflineEnabled: $deviceOfflineEnabled, sensorFailureEnabled: $sensorFailureEnabled, offlineTimeoutMinutes: $offlineTimeoutMinutes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NotificationPreferencesImpl &&
            (identical(other.drySoilEnabled, drySoilEnabled) ||
                other.drySoilEnabled == drySoilEnabled) &&
            (identical(other.lowTankEnabled, lowTankEnabled) ||
                other.lowTankEnabled == lowTankEnabled) &&
            (identical(other.deviceOfflineEnabled, deviceOfflineEnabled) ||
                other.deviceOfflineEnabled == deviceOfflineEnabled) &&
            (identical(other.sensorFailureEnabled, sensorFailureEnabled) ||
                other.sensorFailureEnabled == sensorFailureEnabled) &&
            (identical(other.offlineTimeoutMinutes, offlineTimeoutMinutes) ||
                other.offlineTimeoutMinutes == offlineTimeoutMinutes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, drySoilEnabled, lowTankEnabled,
      deviceOfflineEnabled, sensorFailureEnabled, offlineTimeoutMinutes);

  /// Create a copy of NotificationPreferences
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$NotificationPreferencesImplCopyWith<_$NotificationPreferencesImpl>
      get copyWith => __$$NotificationPreferencesImplCopyWithImpl<
          _$NotificationPreferencesImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$NotificationPreferencesImplToJson(
      this,
    );
  }
}

abstract class _NotificationPreferences implements NotificationPreferences {
  const factory _NotificationPreferences(
      {final bool drySoilEnabled,
      final bool lowTankEnabled,
      final bool deviceOfflineEnabled,
      final bool sensorFailureEnabled,
      final int offlineTimeoutMinutes}) = _$NotificationPreferencesImpl;

  factory _NotificationPreferences.fromJson(Map<String, dynamic> json) =
      _$NotificationPreferencesImpl.fromJson;

  @override
  bool get drySoilEnabled;
  @override
  bool get lowTankEnabled;
  @override
  bool get deviceOfflineEnabled;
  @override
  bool get sensorFailureEnabled;
  @override
  int get offlineTimeoutMinutes;

  /// Create a copy of NotificationPreferences
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$NotificationPreferencesImplCopyWith<_$NotificationPreferencesImpl>
      get copyWith => throw _privateConstructorUsedError;
}
