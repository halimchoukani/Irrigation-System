import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

@immutable
class IrrigationColors extends ThemeExtension<IrrigationColors> {
  const IrrigationColors({
    required this.moistureDry,
    required this.moistureOptimal,
    required this.moistureWet,
    required this.waterBlue,
    required this.online,
    required this.offline,
    required this.warning,
    required this.surfaceMuted,
    required this.cardShadow,
  });

  final Color moistureDry;
  final Color moistureOptimal;
  final Color moistureWet;
  final Color waterBlue;
  final Color online;
  final Color offline;
  final Color warning;
  final Color surfaceMuted;
  final Color cardShadow;

  static const light = IrrigationColors(
    moistureDry: Color(0xFFD97706),
    moistureOptimal: Color(0xFF2E7D32),
    moistureWet: Color(0xFF1E88E5),
    waterBlue: Color(0xFF1E88E5),
    online: Color(0xFF2E7D32),
    offline: Color(0xFF757A74),
    warning: Color(0xFFDC2626),
    surfaceMuted: Color(0xFFEBF0E9),
    cardShadow: Color(0x121B1F1A),
  );

  static const dark = IrrigationColors(
    moistureDry: Color(0xFFF59E0B),
    moistureOptimal: Color(0xFF66BB6A),
    moistureWet: Color(0xFF42A5F5),
    waterBlue: Color(0xFF42A5F5),
    online: Color(0xFF66BB6A),
    offline: Color(0xFF9AA399),
    warning: Color(0xFFEF5350),
    surfaceMuted: Color(0xFF242E27),
    cardShadow: Color(0x3D000000),
  );

  @override
  IrrigationColors copyWith({
    Color? moistureDry,
    Color? moistureOptimal,
    Color? moistureWet,
    Color? waterBlue,
    Color? online,
    Color? offline,
    Color? warning,
    Color? surfaceMuted,
    Color? cardShadow,
  }) {
    return IrrigationColors(
      moistureDry: moistureDry ?? this.moistureDry,
      moistureOptimal: moistureOptimal ?? this.moistureOptimal,
      moistureWet: moistureWet ?? this.moistureWet,
      waterBlue: waterBlue ?? this.waterBlue,
      online: online ?? this.online,
      offline: offline ?? this.offline,
      warning: warning ?? this.warning,
      surfaceMuted: surfaceMuted ?? this.surfaceMuted,
      cardShadow: cardShadow ?? this.cardShadow,
    );
  }

  @override
  IrrigationColors lerp(ThemeExtension<IrrigationColors>? other, double t) {
    if (other is! IrrigationColors) return this;
    return IrrigationColors(
      moistureDry: Color.lerp(moistureDry, other.moistureDry, t)!,
      moistureOptimal: Color.lerp(moistureOptimal, other.moistureOptimal, t)!,
      moistureWet: Color.lerp(moistureWet, other.moistureWet, t)!,
      waterBlue: Color.lerp(waterBlue, other.waterBlue, t)!,
      online: Color.lerp(online, other.online, t)!,
      offline: Color.lerp(offline, other.offline, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      surfaceMuted: Color.lerp(surfaceMuted, other.surfaceMuted, t)!,
      cardShadow: Color.lerp(cardShadow, other.cardShadow, t)!,
    );
  }
}

abstract final class AppTheme {
  static const _lightBg = Color(0xFFF6F8F5);
  static const _lightSurface = Color(0xFFFFFFFF);
  static const _lightText = Color(0xFF1B1F1A);
  static const _lightPrimary = Color(0xFF2E7D32);
  static const _lightSecondary = Color(0xFF00897B);

  static const _darkBg = Color(0xFF0F1411);
  static const _darkSurface = Color(0xFF1A211C);
  static const _darkText = Color(0xFFF1F5F0);
  static const _darkPrimary = Color(0xFF4CAF50);
  static const _darkSecondary = Color(0xFF26A69A);

  static ThemeData light() => _buildTheme(
        brightness: Brightness.light,
        colorScheme: const ColorScheme.light(
          primary: _lightPrimary,
          onPrimary: Colors.white,
          secondary: _lightSecondary,
          onSecondary: Colors.white,
          tertiary: Color(0xFF1E88E5),
          surface: _lightSurface,
          onSurface: _lightText,
          surfaceContainerHighest: Color(0xFFE7ECE5),
          onSurfaceVariant: Color(0xFF4E564C),
          outlineVariant: Color(0xFFDCE3DA),
          error: Color(0xFFC62828),
        ),
        scaffoldBg: _lightBg,
        semantic: IrrigationColors.light,
      );

  static ThemeData dark() => _buildTheme(
        brightness: Brightness.dark,
        colorScheme: const ColorScheme.dark(
          primary: _darkPrimary,
          onPrimary: Color(0xFF0A1F0C),
          secondary: _darkSecondary,
          onSecondary: Color(0xFF06201D),
          tertiary: Color(0xFF42A5F5),
          surface: _darkSurface,
          onSurface: _darkText,
          surfaceContainerHighest: Color(0xFF263029),
          onSurfaceVariant: Color(0xFFB7C2B5),
          outlineVariant: Color(0xFF2D3830),
          error: Color(0xFFEF5350),
        ),
        scaffoldBg: _darkBg,
        semantic: IrrigationColors.dark,
      );

  static ThemeData _buildTheme({
    required Brightness brightness,
    required ColorScheme colorScheme,
    required Color scaffoldBg,
    required IrrigationColors semantic,
  }) {
    final baseText = brightness == Brightness.light
        ? ThemeData.light().textTheme
        : ThemeData.dark().textTheme;

    final bodyTextTheme = GoogleFonts.interTextTheme(baseText).apply(
      bodyColor: colorScheme.onSurface,
      displayColor: colorScheme.onSurface,
    );

    final headingStyle = GoogleFonts.poppins(color: colorScheme.onSurface);

    final textTheme = bodyTextTheme.copyWith(
      displayMedium: headingStyle.copyWith(
        fontSize: 44,
        fontWeight: FontWeight.w700,
        height: 1.1,
        fontFeatures: const [FontFeature.tabularFigures()],
      ),
      headlineMedium: headingStyle.copyWith(
        fontSize: 26,
        fontWeight: FontWeight.w700,
        height: 1.2,
      ),
      titleLarge: headingStyle.copyWith(
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ),
      titleMedium: headingStyle.copyWith(
        fontSize: 18,
        fontWeight: FontWeight.w600,
      ),
      bodyLarge: bodyTextTheme.bodyLarge?.copyWith(fontSize: 16, height: 1.5),
      bodyMedium: bodyTextTheme.bodyMedium?.copyWith(fontSize: 14, height: 1.45),
      labelLarge: bodyTextTheme.labelLarge?.copyWith(
        fontSize: 15,
        fontWeight: FontWeight.w600,
      ),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: scaffoldBg,
      textTheme: textTheme,
      extensions: [semantic],
      appBarTheme: AppBarTheme(
        backgroundColor: scaffoldBg,
        foregroundColor: colorScheme.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: textTheme.titleLarge,
      ),
      cardTheme: CardThemeData(
        color: colorScheme.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: colorScheme.outlineVariant, width: 1),
        ),
        margin: EdgeInsets.zero,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(48, 48),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          textStyle: textTheme.labelLarge,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(48, 48),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          side: BorderSide(color: colorScheme.outlineVariant),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colorScheme.surface,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: colorScheme.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: colorScheme.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: colorScheme.primary, width: 2),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: colorScheme.surface,
        indicatorColor: colorScheme.primary.withValues(alpha: 0.14),
        height: 72,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
      ),
    );
  }
}
