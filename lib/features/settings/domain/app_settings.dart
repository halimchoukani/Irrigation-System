import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../core/utils/formatters.dart';

part 'app_settings.freezed.dart';

@freezed
class AppSettings with _$AppSettings {
  const factory AppSettings({
    @Default(ThemeMode.system) ThemeMode themeMode,
    @Default('en') String localeCode,
    @Default(TemperatureUnit.celsius) TemperatureUnit temperatureUnit,
    @Default(false) bool onboardingCompleted,
  }) = _AppSettings;
}
