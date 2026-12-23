# VerdantESP — Smart Irrigation Flutter UI

A production-ready, clean-architecture Flutter mobile application for monitoring, controlling, and automating **ESP32-based smart irrigation systems**. Built with **Material 3**, **Riverpod**, **go_router**, **freezed**, **fl_chart**, and **flutter_localizations** with full EN/FR/AR RTL support.

---

## 📱 Hardware Integration

Designed for ESP32-based irrigation controllers with:
- **Soil moisture sensor** (capacitive/resistive + ADC calibration)
- **DHT22** temperature & humidity sensor
- **Water pump relay** (12V/24V solenoid or DC pump)
- **Ultrasonic tank level sensor** (HC-SR04 or similar)
- **Onboard LCD/OLED** for local status display
- **BLE + Wi-Fi** for device provisioning

---

## 🏗 Architecture Overview

### Feature-First Clean Architecture

```
lib/
├── main.dart                          # App entry point, ProviderScope
├── app/                               # Application layer
│   ├── app.dart                       # VerdantApp (MaterialApp.router + theming + i18n)
│   ├── router.dart                    # go_router with auth/onboarding guards + StatefulShellRoute
│   └── theme.dart                     # Material 3 light/dark + custom IrrigationColors extension
├── core/                              # Shared kernel
│   ├── constants/
│   │   └── app_constants.dart         # Spacing, radii, timing, thresholds, locales
│   ├── extensions/
│   │   └── context_extensions.dart    # l10n, theme, media query helpers
│   ├── utils/
│   │   └── formatters.dart            # Date, number, unit formatters
│   └── widgets/                       # 18 reusable design-system widgets
│       ├── alert_tile.dart
│       ├── app_card.dart
│       ├── app_text_field.dart
│       ├── confirm_dialog.dart
│       ├── empty_state.dart
│       ├── error_state.dart
│       ├── history_chart.dart
│       ├── loading_shimmer.dart
│       ├── metric_card.dart
│       ├── moisture_gauge.dart
│       ├── offline_banner.dart
│       ├── primary_button.dart
│       ├── pump_button.dart
│       ├── schedule_tile.dart
│       ├── section_header.dart
│       ├── status_chip.dart
│       ├── tank_level_bar.dart
│       └── threshold_slider.dart
└── features/                          # Feature modules (vertical slices)
    ├── auth/                          # Authentication flow
    │   ├── application/
    │   │   └── auth_controller.dart   # AsyncNotifier: signIn, signUp, reset, updateProfile, signOut
    │   ├── data/
    │   │   └── mock_auth_repository.dart
    │   ├── domain/
    │   │   ├── auth_repository.dart   # Interface
    │   │   ├── auth_user.dart         # @freezed model (+ .g.dart)
    │   │   └── auth_user.freezed.dart
    │   └── presentation/
    │       ├── splash_screen.dart
    │       ├── onboarding_screen.dart
    │       ├── login_screen.dart
    │       ├── signup_screen.dart
    │       └── forgot_password_screen.dart
    │
    ├── devices/                       # Device registry & provisioning
    │   ├── application/
    │   │   └── devices_provider.dart  # AsyncNotifier + StateProvider(selectedDeviceId)
    │   ├── data/
    │   │   └── mock_device_repository.dart
    │   ├── domain/
    │   │   ├── device_repository.dart
    │   │   ├── device.dart            # @freezed IrrigationDevice, DiscoveredBleDevice
    │   │   └── device.freezed.dart
    │   └── presentation/
    │       ├── devices_screen.dart
    │       └── add_device_wizard_screen.dart  # 4-step BLE→Wi-Fi→MQTT→Name/Icon
    │
    ├── dashboard/                     # Live monitoring (2s stream)
    │   ├── application/
    │   │   └── dashboard_provider.dart # StreamProvider.family<SensorReading, deviceId>
    │   ├── data/
    │   │   └── mock_sensor_repository.dart
    │   ├── domain/
    │   │   ├── sensor_repository.dart
    │   │   ├── sensor_reading.dart    # @freezed: moisture, temp, humidity, tank, pump, mode, timestamp
    │   │   └── sensor_reading.freezed.dart
    │   └── presentation/
    │       └── dashboard_screen.dart  # MoistureGauge, MetricCards, 24h Sparkline, Pump status
    │
    ├── control/                       # Pump relay control
    │   ├── application/
    │   │   └── control_provider.dart  # AsyncNotifier: sendCommand, confirm, safety timeout
    │   ├── data/
    │   │   └── mock_control_repository.dart
    │   ├── domain/
    │   │   ├── control_repository.dart
    │   │   ├── pump_command.dart      # @freezed: deviceId, action(ON/OFF), mode, duration?, timestamp
    │   │   └── pump_command.freezed.dart
    │   └── presentation/
    │       └── pump_control_screen.dart # Auto/Manual toggle, hold-to-confirm, countdown timer
    │
    ├── automation/                    # Rules & schedules
    │   ├── application/
    │   │   └── automation_provider.dart # FamilyAsyncNotifier<AutomationState, deviceId>
    │   ├── data/
    │   │   └── mock_automation_repository.dart
    │   ├── domain/
    │   │   ├── automation_repository.dart
    │   │   ├── automation_config.dart # @freezed: thresholds, schedules[], maxRuntime, calibration
    │   │   ├── automation_config.freezed.dart
    │   │   └── WateringSchedule, SensorCalibration
    │   └── presentation/
    │       └── automation_screen.dart # ThresholdSlider, ScheduleTile, Calibration wizard
    │
    ├── history/                       # Analytics & export
    │   ├── application/
    │   │   └── history_provider.dart  # FutureProvider.family<DeviceHistoryBundle, {deviceId, range}>
    │   ├── data/
    │   │   └── mock_history_repository.dart
    │   ├── domain/
    │   │   ├── history_repository.dart
    │   │   ├── history_data.dart      # @freezed: DeviceHistoryBundle, TimeSeriesPoint, PumpLogEntry
    │   │   └── history_data.freezed.dart
    │   └── presentation/
    │       └── history_screen.dart    # fl_chart multi-series (24h/7d/30d), CSV export
    │
    ├── notifications/                 # Alert inbox & preferences
    │   ├── application/
    │   │   └── notifications_provider.dart # AlertsController + NotificationPreferencesController
    │   ├── data/
    │   │   └── mock_notification_repository.dart
    │   ├── domain/
    │   │   ├── notification_repository.dart
    │   │   ├── alert_item.dart        # @freezed: id, title, body, severity, isRead, timestamp
    │   │   ├── alert_item.freezed.dart
    │   │   └── NotificationPreferences
    │   └── presentation/
    │       ├── notifications_screen.dart
    │       └── notification_preferences_screen.dart
    │
    └── settings/                      # User & app preferences
        ├── application/
        │   └── settings_provider.dart # AsyncNotifier: theme, locale, units, onboarding
        ├── data/
        │   └── local_settings_repository.dart # shared_preferences persistence
        ├── domain/
        │   ├── settings_repository.dart
        │   ├── app_settings.dart      # @freezed: themeMode, localeCode, temperatureUnit, onboardingDone
        │   └── app_settings.freezed.dart
        └── presentation/
            └── settings_screen.dart
```

---

## 🔑 Key Architectural Decisions

### 1. State Management — Riverpod 2.x
- **`AsyncNotifier` / `AsyncNotifierProvider`** for CRUD + loading/error states
- **`StreamProvider.family`** for live sensor streams (2s interval)
- **`FutureProvider.family`** for parameterized history queries
- **`StateProvider`** for ephemeral UI state (selected device, range, series)
- **Provider overrides** in `main.dart` for zero-UI-changes backend swaps

### 2. Navigation — go_router 14.x
- **`StatefulShellRoute.indexedStack`** for persistent bottom navigation (4 tabs)
- **Redirect guards** for:
  - Splash → Onboarding → Auth → Dashboard flow
  - Auth state protection (login required)
  - Onboarding completion check
- **Path parameters** for device-scoped routes (`/pump-control/:deviceId`)

### 3. Type-Safe Models — freezed + json_serializable
- Immutable `@freezed` classes with `copyWith`, `==`, `toString`
- JSON serialization via `part '*.g.dart'`
- Sealed enums (`IrrigationMode`, `PlantIconType`, `HistoryRange`, `HistorySeries`)
- Generated code committed; rebuild with `dart run build_runner build --delete-conflicting-outputs`

### 4. Internationalization — flutter_localizations + gen-l10n
- **EN** (default), **FR**, **AR** (RTL)
- `l10n.yaml` → `lib/l10n/app_*.arb` → `AppLocalizations` delegate
- `ContextExt.l10n` extension for clean `context.l10n.key` access
- RTL-aware layouts via `Directionality` and `textDirection`

### 5. Theming — Material 3 + Custom Extension
- `ThemeExtension<IrrigationColors>` for domain-specific semantics:
  - `moistureDry` / `moistureOptimal` / `moistureWet`
  - `online` / `offline` / `warning`
  - `waterBlue`, `surfaceMuted`, `cardShadow`
- Light & dark palettes with semantic color roles
- Google Fonts: **Poppins** (headings) + **Inter** (body)
- `useMaterial3: true`, rounded cards (20dp), 48dp touch targets

### 6. Dependency Injection — Riverpod Providers
```dart
// Repository interfaces in domain/
// Implementations in data/ (mock by default)
// Wired in application/ providers

final sensorRepositoryProvider = Provider<SensorRepository>(
  (ref) => ref.watch(mockSensorRepositoryInstanceProvider),
);
```
Swap mocks for real backends (MQTT, Firebase, REST) by overriding at `ProviderScope` — **no UI code changes**.

---

## 🚀 Getting Started

### Prerequisites
- **Flutter SDK** ≥ 3.24 (Dart ≥ 3.4)
- Android Studio / VS Code with Flutter extension
- Physical device or emulator (iOS Simulator / Android Emulator)

### Installation

```bash
# 1. Clone & enter project
cd verdantesp-smart-irrigation

# 2. Fetch dependencies
flutter pub get

# 3. Generate localization + freezed/json_serializable code
flutter gen-l10n
dart run build_runner build --delete-conflicting-outputs

# 4. Run
flutter run
```

### Development Commands

```bash
# Watch for changes (hot reload on save)
flutter run --hot

# Run tests
flutter test

# Analyze code
flutter analyze

# Build release APK
flutter build apk --release

# Build iOS (requires macOS + Xcode)
flutter build ios --release

# Regenerate code after model changes
dart run build_runner build --delete-conflicting-outputs
```

---

## 🔌 Connecting Real ESP32 Backend

All repositories are **interfaces** in `domain/`. Default implementations in `data/` use in-memory mocks with simulated latency.

### Step 1: Implement Repository Interfaces

Create real implementations in `features/<name>/data/`:

```dart
// features/dashboard/data/mqtt_sensor_repository.dart
class MqttSensorRepository implements SensorRepository {
  final MqttClient client;
  MqttSensorRepository(this.client);

  @override
  Stream<SensorReading> watchDeviceReadings(String deviceId) {
    // Subscribe to MQTT topic: `verdant/${deviceId}/telemetry`
    // Parse JSON → SensorReading
  }
}
```

```dart
// features/control/data/mqtt_control_repository.dart
class MqttControlRepository implements ControlRepository {
  final MqttClient client;
  MqttControlRepository(this.client);

  @override
  Future<PumpCommand> sendCommand(PumpCommand cmd) {
    // Publish to: `verdant/${cmd.deviceId}/command`
    // QoS 1, retain false
    // Return confirmed command with server timestamp
  }
}
```

### Step 2: Override Providers in `main.dart`

```dart
// lib/main.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'app/app.dart';
// Import your real repositories
import 'features/auth/data/firebase_auth_repository.dart';
import 'features/dashboard/data/mqtt_sensor_repository.dart';
import 'features/control/data/mqtt_control_repository.dart';
// ...etc

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize MQTT client, Firebase, etc.
  final mqttClient = MqttClient('broker.hivemq.com', 'verdant_app');
  await mqttClient.connect();

  runApp(
    ProviderScope(
      overrides: [
        authRepositoryProvider.overrideWithValue(FirebaseAuthRepository()),
        deviceRepositoryProvider.overrideWithValue(FirestoreDeviceRepository()),
        sensorRepositoryProvider.overrideWithValue(MqttSensorRepository(mqttClient)),
        controlRepositoryProvider.overrideWithValue(MqttControlRepository(mqttClient)),
        automationRepositoryProvider.overrideWithValue(MqttAutomationRepository(mqttClient)),
        historyRepositoryProvider.overrideWithValue(FirestoreHistoryRepository()),
        notificationRepositoryProvider.overrideWithValue(FirestoreNotificationRepository()),
      ],
      child: const VerdantApp(),
    ),
  );
}
```

**Zero UI changes required** — all screens consume providers, not concrete classes.

---

## 🌍 Localization (EN / FR / AR)

### Adding a New Language

1. Create `lib/l10n/app_<locale>.arb` (copy `app_en.arb`)
2. Translate all values
3. Add locale to `AppConstants.supportedLocales`
4. Run `flutter gen-l10n`

### RTL Support (Arabic)
- Automatic via `flutter_localizations`
- `Directionality.of(context)` drives layout
- Custom widgets use `context.l10n` and respect `textDirection`
- Icons flip automatically (e.g., `Icons.chevron_right` → RTL aware)

---

## 🧪 Testing Strategy

| Layer | Tool | Coverage Target |
|-------|------|-----------------|
| Domain (models, repositories) | `flutter_test` + `mocktail` | 90%+ |
| Application (providers, controllers) | `flutter_test` + `riverpod_test` | 85%+ |
| Presentation (widgets) | `flutter_test` + `golden_toolkit` | Key flows |
| Integration | `integration_test` + `patrol` | Auth, provisioning, control |

Run tests:
```bash
flutter test --coverage
genhtml coverage/lcov.info -o coverage/html
open coverage/html/index.html
```

---

## 📦 Dependencies (pubspec.yaml)

| Package | Purpose | Version |
|---------|---------|---------|
| `flutter_riverpod` | State management | ^2.6.1 |
| `go_router` | Declarative routing | ^14.6.2 |
| `freezed_annotation` / `freezed` | Immutable models + codegen | ^2.4.4 / ^2.5.7 |
| `json_annotation` / `json_serializable` | JSON serialization | ^4.9.0 / ^6.8.0 |
| `fl_chart` | Analytics charts | ^0.69.2 |
| `google_fonts` | Poppins + Inter fonts | ^6.2.1 |
| `lucide_icons` | Icon set | ^0.257.0 |
| `shared_preferences` | Local persistence | ^2.3.3 |
| `intl` | Date/number formatting | ^0.20.2 |

Dev dependencies: `build_runner`, `flutter_lints`, `flutter_test`.

---

## 🔒 Safety & Reliability Features

| Feature | Implementation |
|---------|----------------|
| **Pump confirmation** | Hold-to-confirm (1.5s) with visual countdown |
| **Max runtime guard** | Configurable (default 15 min), auto-shutdown |
| **Dry-run protection** | Moisture threshold prevents pump-on when wet |
| **Offline detection** | `lastSeen` > 5 min → offline banner + alert |
| **Calibration** | 2-point ADC (dry/wet) → linear moisture mapping |
| **Input validation** | Threshold sliders enforce `start < stop` |
| **Error boundaries** | `AsyncValue` loading/error UI on every screen |

---

## 📁 Platform Support

| Platform | Status | Notes |
|----------|--------|-------|
| Android | ✅ Full | Min SDK 21, BLE permissions |
| iOS | ✅ Full | Min iOS 13, BLE background modes |
| Web | ✅ Full | No BLE (provisioning via QR/soft-AP) |
| Windows | ✅ Full | Desktop testing |
| macOS | ✅ Full | Desktop testing |
| Linux | ✅ Full | Desktop testing |

---

## 🗂 Project Structure Summary

```
verdantesp-smart-irrigation/
├── android/                 # Android Gradle project
├── ios/                     # Xcode project
├── linux/                   # Linux CMake project
├── macos/                   # macOS Xcode project
├── windows/                 # Windows CMake project
├── web/                     # Web assets (index.html, icons, manifest)
├── lib/                     # Dart source (see Architecture above)
├── l10n/                    # Generated localization (gitignored)
├── test/                    # Unit/widget tests
├── integration_test/        # Integration tests
├── pubspec.yaml             # Dependencies & metadata
├── l10n.yaml                # gen-l10n config
├── analysis_options.yaml    # Lint rules
└── README.md                # This file
```

---

## 📄 License

Proprietary — Internal use only. See `LICENSE` for details.

---

## 🤝 Contributing

1. Fork & create feature branch
2. Follow `flutter_lints` + `dart format .`
3. Write tests for new logic
4. Run `flutter analyze && flutter test` before PR
5. Update README if architecture changes

---

## 📞 Support

- **Issues**: GitHub Issues (internal repo)
- **Architecture questions**: See `docs/ARCHITECTURE.md` (if exists)
- **ESP32 firmware**: See `firmware/` repo (separate)

---

*Built with ❤️ using Flutter 3.24+ · Material 3 · Riverpod 2 · Clean Architecture*