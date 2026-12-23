import 'package:intl/intl.dart';

enum TemperatureUnit { celsius, fahrenheit }

abstract final class AppFormatters {
  static String formatTemperature(
    double celsius, {
    required TemperatureUnit unit,
  }) {
    if (unit == TemperatureUnit.fahrenheit) {
      final f = (celsius * 9 / 5) + 32;
      return '${f.toStringAsFixed(1)}°F';
    }
    return '${celsius.toStringAsFixed(1)}°C';
  }

  static double convertTemperatureValue(
    double celsius, {
    required TemperatureUnit unit,
  }) {
    return unit == TemperatureUnit.fahrenheit ? (celsius * 9 / 5) + 32 : celsius;
  }

  static String formatCountdown(Duration duration) {
    final totalSeconds = duration.inSeconds.clamp(0, 86400);
    final minutes = (totalSeconds ~/ 60).toString().padLeft(2, '0');
    final seconds = (totalSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  static String formatDateTime(DateTime time, String localeCode) {
    return DateFormat.MMMd(localeCode).add_Hm().format(time);
  }

  static String formatTimeOnly(DateTime time, String localeCode) {
    return DateFormat.Hm(localeCode).format(time);
  }
}
