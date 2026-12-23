// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'VerdantESP';

  @override
  String get appTagline => 'Smart ESP32 Irrigation Control';

  @override
  String get loading => 'Loading...';

  @override
  String get retry => 'Retry';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get delete => 'Delete';

  @override
  String get rename => 'Rename';

  @override
  String get undo => 'Undo';

  @override
  String get confirm => 'Confirm';

  @override
  String get skip => 'Skip';

  @override
  String get next => 'Next';

  @override
  String get done => 'Done';

  @override
  String get getStarted => 'Get started';

  @override
  String get back => 'Back';

  @override
  String get close => 'Close';

  @override
  String get ok => 'OK';

  @override
  String get onboardingMonitorTitle => 'Monitor Soil in Real Time';

  @override
  String get onboardingMonitorDesc =>
      'Track soil moisture, air temperature, humidity, and tank water levels directly from your ESP32 sensors in bright outdoor light.';

  @override
  String get onboardingControlTitle => 'Control Watering Anywhere';

  @override
  String get onboardingControlDesc =>
      'Toggle your water pump manually with built-in runtime safety limits or switch seamlessly to autonomous ESP32 irrigation.';

  @override
  String get onboardingAutomateTitle => 'Automate Every Crop';

  @override
  String get onboardingAutomateDesc =>
      'Set moisture thresholds, weekly watering schedules, and calibrate your capacitive sensors in two guided steps.';

  @override
  String get loginTitle => 'Welcome back';

  @override
  String get loginSubtitle =>
      'Sign in to monitor and manage your ESP32 irrigation zones.';

  @override
  String get emailLabel => 'Email address';

  @override
  String get emailHint => 'grower@farm.io';

  @override
  String get passwordLabel => 'Password';

  @override
  String get passwordHint => 'Enter your password';

  @override
  String get forgotPassword => 'Forgot password?';

  @override
  String get loginButton => 'Sign in';

  @override
  String get noAccountPrompt => 'New to VerdantESP?';

  @override
  String get signUpLink => 'Create account';

  @override
  String get emailRequired => 'Email is required';

  @override
  String get emailInvalid => 'Enter a valid email address';

  @override
  String get passwordRequired => 'Password is required';

  @override
  String get passwordTooShort => 'Password must be at least 6 characters';

  @override
  String get invalidCredentials => 'Invalid email or password';

  @override
  String get signUpTitle => 'Create account';

  @override
  String get signUpSubtitle =>
      'Set up your grower profile to pair ESP32 irrigation controllers.';

  @override
  String get fullNameLabel => 'Full name';

  @override
  String get fullNameHint => 'Samir Haddad';

  @override
  String get nameRequired => 'Name is required';

  @override
  String get confirmPasswordLabel => 'Confirm password';

  @override
  String get passwordsDoNotMatch => 'Passwords do not match';

  @override
  String get createAccountButton => 'Create account';

  @override
  String get alreadyHaveAccount => 'Already have an account?';

  @override
  String get loginLink => 'Sign in';

  @override
  String get forgotPasswordTitle => 'Reset password';

  @override
  String get forgotPasswordSubtitle =>
      'Enter the email linked to your account and we will send reset instructions.';

  @override
  String get sendResetLink => 'Send reset link';

  @override
  String get resetEmailSentTitle => 'Check your inbox';

  @override
  String resetEmailSentDesc(String email) {
    return 'We sent a password reset link to $email.';
  }

  @override
  String get backToLogin => 'Back to sign in';

  @override
  String get myDevicesTitle => 'My Devices';

  @override
  String get addDevice => 'Add device';

  @override
  String get devicesEmptyTitle => 'No ESP32 controllers yet';

  @override
  String get devicesEmptyDesc =>
      'Pair your first ESP32 irrigation controller over Bluetooth to start monitoring moisture and automating watering.';

  @override
  String get deviceOffline => 'Offline';

  @override
  String get deviceOnline => 'Online';

  @override
  String lastSeenMinutes(int minutes) {
    return 'Last seen ${minutes}m ago';
  }

  @override
  String get lastSeenJustNow => 'Live';

  @override
  String get renameDeviceTitle => 'Rename device';

  @override
  String get deviceNameLabel => 'Device name';

  @override
  String get deleteDeviceTitle => 'Remove device?';

  @override
  String deleteDeviceMessage(String name) {
    return 'This will unlink $name from your account. Local ESP32 schedules remain on the device.';
  }

  @override
  String deviceDeleted(String name) {
    return '$name removed';
  }

  @override
  String deviceRenamed(String name) {
    return 'Device renamed to $name';
  }

  @override
  String get wizardStepScanTitle => 'Scan Nearby ESP32';

  @override
  String get wizardStepScanDesc =>
      'Power on your irrigation controller and keep your phone within 3 meters for Bluetooth provisioning.';

  @override
  String get scanningBle => 'Scanning via Bluetooth LE...';

  @override
  String get scanAgain => 'Scan again';

  @override
  String get bleScanFailed =>
      'Bluetooth scan timed out. Ensure Bluetooth is enabled and the ESP32 is in pairing mode.';

  @override
  String signalStrength(int rssi) {
    return 'Signal $rssi dBm';
  }

  @override
  String get wizardStepWifiTitle => 'Connect to Wi-Fi';

  @override
  String get wizardStepWifiDesc =>
      'Select the 2.4 GHz Wi-Fi network your ESP32 will use to report sensor readings.';

  @override
  String get wifiSsidLabel => 'Wi-Fi network (SSID)';

  @override
  String get wifiPasswordLabel => 'Wi-Fi password';

  @override
  String get wifiConnectButton => 'Provision device';

  @override
  String get wizardStepConnectingTitle => 'Provisioning ESP32';

  @override
  String get connectingBleStep => 'Handshaking over Bluetooth...';

  @override
  String get connectingWifiStep => 'Sending Wi-Fi credentials to ESP32...';

  @override
  String get connectingCloudStep => 'Verifying telemetry heartbeat...';

  @override
  String get provisioningFailed =>
      'ESP32 could not join the Wi-Fi network. Check the password and 2.4 GHz band.';

  @override
  String get wizardStepSuccessTitle => 'Controller Ready';

  @override
  String get wizardStepSuccessDesc =>
      'Your ESP32 is online and streaming live soil readings. Name this zone and pick a crop icon.';

  @override
  String get plantTypeLabel => 'Crop or zone icon';

  @override
  String get finishSetup => 'Open dashboard';

  @override
  String get navDashboard => 'Dashboard';

  @override
  String get navAutomation => 'Automation';

  @override
  String get navHistory => 'History';

  @override
  String get navSettings => 'Settings';

  @override
  String get offlineBannerMessage => 'Device offline — showing last known data';

  @override
  String get soilMoisture => 'Soil Moisture';

  @override
  String get moistureDryStatus => 'Soil is dry, watering soon';

  @override
  String get moistureOptimalStatus => 'Soil moisture is optimal';

  @override
  String get moistureWetStatus => 'Soil is saturated, watering paused';

  @override
  String get zoneDry => 'Dry';

  @override
  String get zoneOptimal => 'Optimal';

  @override
  String get zoneWet => 'Wet';

  @override
  String get temperature => 'Temperature';

  @override
  String get humidity => 'Humidity';

  @override
  String get tankLevel => 'Water Tank';

  @override
  String get tankLowWarning => 'Low tank level';

  @override
  String get pumpStatus => 'Pump Relay';

  @override
  String get pumpOn => 'Running';

  @override
  String get pumpOff => 'Idle';

  @override
  String get pumpPending => 'Syncing...';

  @override
  String get quickActions => 'Quick Actions';

  @override
  String get pumpToggleLabel => 'Water Pump';

  @override
  String get modeAuto => 'Auto';

  @override
  String get modeManual => 'Manual';

  @override
  String get moisture24hPreview => '24h Moisture Trend';

  @override
  String get viewFullHistory => 'Full history';

  @override
  String get switchDevice => 'Switch device';

  @override
  String get allDevices => 'All devices';

  @override
  String get pumpControlTitle => 'Pump Control';

  @override
  String get pumpTapToStart => 'Tap to start pump';

  @override
  String get pumpTapToStop => 'Tap to stop pump';

  @override
  String get pumpCommandPending => 'Waiting for ESP32 confirmation...';

  @override
  String get pumpDisabledAutoNotice =>
      'Manual pump control is disabled while Auto mode is active. Switch to Manual mode to override.';

  @override
  String get manualDurationLabel => 'Manual run duration';

  @override
  String minutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String safetyLimitLabel(int minutes) {
    return 'Safety max runtime: $minutes min';
  }

  @override
  String remainingRuntime(String time) {
    return 'Auto-shutoff in $time';
  }

  @override
  String get longRunConfirmTitle => 'Start long manual watering?';

  @override
  String longRunConfirmDesc(int minutes) {
    return 'You selected a $minutes-minute manual run. Please confirm water tank capacity and drainage.';
  }

  @override
  String get startPump => 'Start pump';

  @override
  String get pumpStartedSnackbar => 'Pump confirmed ON by ESP32';

  @override
  String get pumpStoppedSnackbar => 'Pump confirmed OFF by ESP32';

  @override
  String get automationTitle => 'Automation';

  @override
  String get thresholdsSection => 'Moisture Thresholds';

  @override
  String startWateringBelow(int percent) {
    return 'Start below $percent%';
  }

  @override
  String stopWateringAbove(int percent) {
    return 'Stop above $percent%';
  }

  @override
  String get schedulesSection => 'Watering Schedules';

  @override
  String get addSchedule => 'Add schedule';

  @override
  String get editSchedule => 'Edit schedule';

  @override
  String get noSchedulesTitle => 'No schedules configured';

  @override
  String get noSchedulesDesc =>
      'Add recurring morning or evening watering windows synced directly to the ESP32 clock.';

  @override
  String get scheduleDeleted => 'Schedule removed';

  @override
  String get safetySection => 'Pump Safety';

  @override
  String get maxPumpRuntimeLabel => 'Max continuous runtime';

  @override
  String get calibrationSection => 'Sensor Calibration';

  @override
  String get calibrationDesc =>
      'Calibrate raw capacitive ADC readings for dry air and submerged water.';

  @override
  String get calStepDryTitle => 'Step 1: Keep sensor dry';

  @override
  String get calStepDryDesc =>
      'Wipe the moisture probe clean and hold it in dry air, then tap Capture.';

  @override
  String get calStepWetTitle => 'Step 2: Submerge in water';

  @override
  String get calStepWetDesc =>
      'Place the sensing tip in a cup of water up to the mark, then tap Capture.';

  @override
  String get captureReading => 'Capture';

  @override
  String rawAdcValue(int value) {
    return 'Raw ADC: $value';
  }

  @override
  String calibrationSuccess(int dry, int wet) {
    return 'Calibration complete! Dry: $dry / Wet: $wet';
  }

  @override
  String get recalibrate => 'Recalibrate';

  @override
  String get unsavedChangesPrompt => 'You have unsaved automation changes';

  @override
  String get saveChanges => 'Save changes';

  @override
  String get automationSaved => 'Automation settings synced to ESP32';

  @override
  String get historyTitle => 'History & Analytics';

  @override
  String get range24h => '24h';

  @override
  String get range7d => '7d';

  @override
  String get range30d => '30d';

  @override
  String get thresholdLineLabel => 'Start threshold';

  @override
  String get pumpActivityLog => 'Pump Activity Log';

  @override
  String get exportCsv => 'Export CSV';

  @override
  String csvExportedSnackbar(int count) {
    return 'Exported $count telemetry rows to CSV';
  }

  @override
  String get historyEmptyTitle => 'No telemetry recorded';

  @override
  String get historyEmptyDesc =>
      'Sensor readings will appear here once your ESP32 completes its first sync interval.';

  @override
  String get triggerAuto => 'Auto';

  @override
  String get triggerManual => 'Manual';

  @override
  String get triggerSchedule => 'Schedule';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get markAllRead => 'Mark all read';

  @override
  String get allMarkedRead => 'All alerts marked as read';

  @override
  String get notificationsEmptyTitle => 'All clear';

  @override
  String get notificationsEmptyDesc =>
      'No irrigation alerts or hardware warnings to review.';

  @override
  String get notificationPreferencesTitle => 'Alert Preferences';

  @override
  String get prefDrySoil => 'Dry soil threshold alerts';

  @override
  String get prefLowTank => 'Low water tank warnings';

  @override
  String get prefDeviceOffline => 'ESP32 offline alerts';

  @override
  String get prefSensorFailure => 'Sensor fault detection';

  @override
  String get offlineTimeoutLabel => 'Offline alert delay';

  @override
  String get preferencesSaved => 'Notification preferences saved';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get editProfile => 'Edit profile';

  @override
  String get appearanceSection => 'Appearance & Locale';

  @override
  String get themeLabel => 'Theme';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get themeSystem => 'System';

  @override
  String get languageLabel => 'Language';

  @override
  String get temperatureUnitLabel => 'Temperature unit';

  @override
  String get systemSection => 'System';

  @override
  String get manageDevices => 'Manage ESP32 devices';

  @override
  String get alertPreferences => 'Alert preferences';

  @override
  String get aboutApp => 'About VerdantESP';

  @override
  String get aboutDesc =>
      'ESP32 Smart Irrigation controller UI v1.0.0. Built for high-visibility outdoor monitoring.';

  @override
  String get helpSupport => 'Help & wiring guide';

  @override
  String get helpDesc =>
      'Ensure soil probe is connected to GPIO 34, DHT22 to GPIO 4, and pump relay to GPIO 26.';

  @override
  String get logoutButton => 'Log out';

  @override
  String get logoutConfirmTitle => 'Log out?';

  @override
  String get logoutConfirmDesc =>
      'You will need to sign in again to access your ESP32 controllers.';

  @override
  String get profileUpdated => 'Profile updated';

  @override
  String get genericErrorTitle => 'Could not load data';

  @override
  String get genericErrorDesc =>
      'The controller did not respond in time. Check your connection and retry.';

  @override
  String get dayMon => 'Mon';

  @override
  String get dayTue => 'Tue';

  @override
  String get dayWed => 'Wed';

  @override
  String get dayThu => 'Thu';

  @override
  String get dayFri => 'Fri';

  @override
  String get daySat => 'Sat';

  @override
  String get daySun => 'Sun';
}
