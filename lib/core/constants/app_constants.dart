import 'package:flutter/material.dart';

abstract final class AppConstants {
  static const double cardRadius = 20.0;
  static const double minTouchTarget = 48.0;
  static const double spacingXs = 4.0;
  static const double spacingSm = 8.0;
  static const double spacingMd = 16.0;
  static const double spacingLg = 24.0;
  static const double spacingXl = 32.0;

  static const Duration sensorStreamInterval = Duration(seconds: 2);
  static const Duration commandLatency = Duration(milliseconds: 1500);

  static const int defaultStartThreshold = 35;
  static const int defaultStopThreshold = 68;
  static const int defaultMaxPumpMinutes = 15;
  static const int longManualRunThresholdMinutes = 15;

  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('fr'),
    Locale('ar'),
  ];
}
