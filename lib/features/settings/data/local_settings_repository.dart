import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/utils/formatters.dart';
import '../domain/app_settings.dart';
import '../domain/settings_repository.dart';

class LocalSettingsRepository implements SettingsRepository {
  static const _keyTheme = 'theme_mode';
  static const _keyLocale = 'locale_code';
  static const _keyUnit = 'temp_unit';
  static const _keyOnboarding = 'onboarding_done';

  @override
  Future<AppSettings> loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    final themeIndex = prefs.getInt(_keyTheme) ?? ThemeMode.system.index;
    final locale = prefs.getString(_keyLocale) ?? 'en';
    final unitIndex = prefs.getInt(_keyUnit) ?? TemperatureUnit.celsius.index;
    final onboarding = prefs.getBool(_keyOnboarding) ?? false;

    return AppSettings(
      themeMode: ThemeMode.values[themeIndex.clamp(0, 2)],
      localeCode: locale,
      temperatureUnit: TemperatureUnit.values[unitIndex.clamp(0, 1)],
      onboardingCompleted: onboarding,
    );
  }

  @override
  Future<void> saveSettings(AppSettings settings) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_keyTheme, settings.themeMode.index);
    await prefs.setString(_keyLocale, settings.localeCode);
    await prefs.setInt(_keyUnit, settings.temperatureUnit.index);
    await prefs.setBool(_keyOnboarding, settings.onboardingCompleted);
  }
}
