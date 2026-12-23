import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/utils/formatters.dart';
import '../data/local_settings_repository.dart';
import '../domain/app_settings.dart';
import '../domain/settings_repository.dart';

final settingsRepositoryProvider = Provider<SettingsRepository>(
  (ref) => LocalSettingsRepository(),
);

final settingsProvider =
    AsyncNotifierProvider<SettingsController, AppSettings>(
  SettingsController.new,
);

class SettingsController extends AsyncNotifier<AppSettings> {
  @override
  Future<AppSettings> build() {
    return ref.read(settingsRepositoryProvider).loadSettings();
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    final current = state.valueOrNull ?? const AppSettings();
    final next = current.copyWith(themeMode: mode);
    state = AsyncData(next);
    await ref.read(settingsRepositoryProvider).saveSettings(next);
  }

  Future<void> setLocaleCode(String code) async {
    final current = state.valueOrNull ?? const AppSettings();
    final next = current.copyWith(localeCode: code);
    state = AsyncData(next);
    await ref.read(settingsRepositoryProvider).saveSettings(next);
  }

  Future<void> setTemperatureUnit(TemperatureUnit unit) async {
    final current = state.valueOrNull ?? const AppSettings();
    final next = current.copyWith(temperatureUnit: unit);
    state = AsyncData(next);
    await ref.read(settingsRepositoryProvider).saveSettings(next);
  }

  Future<void> completeOnboarding() async {
    final current = state.valueOrNull ?? const AppSettings();
    final next = current.copyWith(onboardingCompleted: true);
    state = AsyncData(next);
    await ref.read(settingsRepositoryProvider).saveSettings(next);
  }
}
