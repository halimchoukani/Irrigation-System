import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
    Locale('fr')
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'VerdantESP'**
  String get appTitle;

  /// No description provided for @appTagline.
  ///
  /// In en, this message translates to:
  /// **'Smart ESP32 Irrigation Control'**
  String get appTagline;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get loading;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @rename.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get rename;

  /// No description provided for @undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get getStarted;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @onboardingMonitorTitle.
  ///
  /// In en, this message translates to:
  /// **'Monitor Soil in Real Time'**
  String get onboardingMonitorTitle;

  /// No description provided for @onboardingMonitorDesc.
  ///
  /// In en, this message translates to:
  /// **'Track soil moisture, air temperature, humidity, and tank water levels directly from your ESP32 sensors in bright outdoor light.'**
  String get onboardingMonitorDesc;

  /// No description provided for @onboardingControlTitle.
  ///
  /// In en, this message translates to:
  /// **'Control Watering Anywhere'**
  String get onboardingControlTitle;

  /// No description provided for @onboardingControlDesc.
  ///
  /// In en, this message translates to:
  /// **'Toggle your water pump manually with built-in runtime safety limits or switch seamlessly to autonomous ESP32 irrigation.'**
  String get onboardingControlDesc;

  /// No description provided for @onboardingAutomateTitle.
  ///
  /// In en, this message translates to:
  /// **'Automate Every Crop'**
  String get onboardingAutomateTitle;

  /// No description provided for @onboardingAutomateDesc.
  ///
  /// In en, this message translates to:
  /// **'Set moisture thresholds, weekly watering schedules, and calibrate your capacitive sensors in two guided steps.'**
  String get onboardingAutomateDesc;

  /// No description provided for @loginTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get loginTitle;

  /// No description provided for @loginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to monitor and manage your ESP32 irrigation zones.'**
  String get loginSubtitle;

  /// No description provided for @emailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email address'**
  String get emailLabel;

  /// No description provided for @emailHint.
  ///
  /// In en, this message translates to:
  /// **'grower@farm.io'**
  String get emailHint;

  /// No description provided for @passwordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get passwordLabel;

  /// No description provided for @passwordHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get passwordHint;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get forgotPassword;

  /// No description provided for @loginButton.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get loginButton;

  /// No description provided for @noAccountPrompt.
  ///
  /// In en, this message translates to:
  /// **'New to VerdantESP?'**
  String get noAccountPrompt;

  /// No description provided for @signUpLink.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get signUpLink;

  /// No description provided for @emailRequired.
  ///
  /// In en, this message translates to:
  /// **'Email is required'**
  String get emailRequired;

  /// No description provided for @emailInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address'**
  String get emailInvalid;

  /// No description provided for @passwordRequired.
  ///
  /// In en, this message translates to:
  /// **'Password is required'**
  String get passwordRequired;

  /// No description provided for @passwordTooShort.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 6 characters'**
  String get passwordTooShort;

  /// No description provided for @invalidCredentials.
  ///
  /// In en, this message translates to:
  /// **'Invalid email or password'**
  String get invalidCredentials;

  /// No description provided for @signUpTitle.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get signUpTitle;

  /// No description provided for @signUpSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Set up your grower profile to pair ESP32 irrigation controllers.'**
  String get signUpSubtitle;

  /// No description provided for @fullNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get fullNameLabel;

  /// No description provided for @fullNameHint.
  ///
  /// In en, this message translates to:
  /// **'Samir Haddad'**
  String get fullNameHint;

  /// No description provided for @nameRequired.
  ///
  /// In en, this message translates to:
  /// **'Name is required'**
  String get nameRequired;

  /// No description provided for @confirmPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get confirmPasswordLabel;

  /// No description provided for @passwordsDoNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get passwordsDoNotMatch;

  /// No description provided for @createAccountButton.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get createAccountButton;

  /// No description provided for @alreadyHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get alreadyHaveAccount;

  /// No description provided for @loginLink.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get loginLink;

  /// No description provided for @forgotPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset password'**
  String get forgotPasswordTitle;

  /// No description provided for @forgotPasswordSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter the email linked to your account and we will send reset instructions.'**
  String get forgotPasswordSubtitle;

  /// No description provided for @sendResetLink.
  ///
  /// In en, this message translates to:
  /// **'Send reset link'**
  String get sendResetLink;

  /// No description provided for @resetEmailSentTitle.
  ///
  /// In en, this message translates to:
  /// **'Check your inbox'**
  String get resetEmailSentTitle;

  /// No description provided for @resetEmailSentDesc.
  ///
  /// In en, this message translates to:
  /// **'We sent a password reset link to {email}.'**
  String resetEmailSentDesc(String email);

  /// No description provided for @backToLogin.
  ///
  /// In en, this message translates to:
  /// **'Back to sign in'**
  String get backToLogin;

  /// No description provided for @myDevicesTitle.
  ///
  /// In en, this message translates to:
  /// **'My Devices'**
  String get myDevicesTitle;

  /// No description provided for @addDevice.
  ///
  /// In en, this message translates to:
  /// **'Add device'**
  String get addDevice;

  /// No description provided for @devicesEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No ESP32 controllers yet'**
  String get devicesEmptyTitle;

  /// No description provided for @devicesEmptyDesc.
  ///
  /// In en, this message translates to:
  /// **'Pair your first ESP32 irrigation controller over Bluetooth to start monitoring moisture and automating watering.'**
  String get devicesEmptyDesc;

  /// No description provided for @deviceOffline.
  ///
  /// In en, this message translates to:
  /// **'Offline'**
  String get deviceOffline;

  /// No description provided for @deviceOnline.
  ///
  /// In en, this message translates to:
  /// **'Online'**
  String get deviceOnline;

  /// No description provided for @lastSeenMinutes.
  ///
  /// In en, this message translates to:
  /// **'Last seen {minutes}m ago'**
  String lastSeenMinutes(int minutes);

  /// No description provided for @lastSeenJustNow.
  ///
  /// In en, this message translates to:
  /// **'Live'**
  String get lastSeenJustNow;

  /// No description provided for @renameDeviceTitle.
  ///
  /// In en, this message translates to:
  /// **'Rename device'**
  String get renameDeviceTitle;

  /// No description provided for @deviceNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Device name'**
  String get deviceNameLabel;

  /// No description provided for @deleteDeviceTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove device?'**
  String get deleteDeviceTitle;

  /// No description provided for @deleteDeviceMessage.
  ///
  /// In en, this message translates to:
  /// **'This will unlink {name} from your account. Local ESP32 schedules remain on the device.'**
  String deleteDeviceMessage(String name);

  /// No description provided for @deviceDeleted.
  ///
  /// In en, this message translates to:
  /// **'{name} removed'**
  String deviceDeleted(String name);

  /// No description provided for @deviceRenamed.
  ///
  /// In en, this message translates to:
  /// **'Device renamed to {name}'**
  String deviceRenamed(String name);

  /// No description provided for @wizardStepScanTitle.
  ///
  /// In en, this message translates to:
  /// **'Scan Nearby ESP32'**
  String get wizardStepScanTitle;

  /// No description provided for @wizardStepScanDesc.
  ///
  /// In en, this message translates to:
  /// **'Power on your irrigation controller and keep your phone within 3 meters for Bluetooth provisioning.'**
  String get wizardStepScanDesc;

  /// No description provided for @scanningBle.
  ///
  /// In en, this message translates to:
  /// **'Scanning via Bluetooth LE...'**
  String get scanningBle;

  /// No description provided for @scanAgain.
  ///
  /// In en, this message translates to:
  /// **'Scan again'**
  String get scanAgain;

  /// No description provided for @bleScanFailed.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth scan timed out. Ensure Bluetooth is enabled and the ESP32 is in pairing mode.'**
  String get bleScanFailed;

  /// No description provided for @signalStrength.
  ///
  /// In en, this message translates to:
  /// **'Signal {rssi} dBm'**
  String signalStrength(int rssi);

  /// No description provided for @wizardStepWifiTitle.
  ///
  /// In en, this message translates to:
  /// **'Connect to Wi-Fi'**
  String get wizardStepWifiTitle;

  /// No description provided for @wizardStepWifiDesc.
  ///
  /// In en, this message translates to:
  /// **'Select the 2.4 GHz Wi-Fi network your ESP32 will use to report sensor readings.'**
  String get wizardStepWifiDesc;

  /// No description provided for @wifiSsidLabel.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi network (SSID)'**
  String get wifiSsidLabel;

  /// No description provided for @wifiPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi password'**
  String get wifiPasswordLabel;

  /// No description provided for @wifiConnectButton.
  ///
  /// In en, this message translates to:
  /// **'Provision device'**
  String get wifiConnectButton;

  /// No description provided for @wizardStepConnectingTitle.
  ///
  /// In en, this message translates to:
  /// **'Provisioning ESP32'**
  String get wizardStepConnectingTitle;

  /// No description provided for @connectingBleStep.
  ///
  /// In en, this message translates to:
  /// **'Handshaking over Bluetooth...'**
  String get connectingBleStep;

  /// No description provided for @connectingWifiStep.
  ///
  /// In en, this message translates to:
  /// **'Sending Wi-Fi credentials to ESP32...'**
  String get connectingWifiStep;

  /// No description provided for @connectingCloudStep.
  ///
  /// In en, this message translates to:
  /// **'Verifying telemetry heartbeat...'**
  String get connectingCloudStep;

  /// No description provided for @provisioningFailed.
  ///
  /// In en, this message translates to:
  /// **'ESP32 could not join the Wi-Fi network. Check the password and 2.4 GHz band.'**
  String get provisioningFailed;

  /// No description provided for @wizardStepSuccessTitle.
  ///
  /// In en, this message translates to:
  /// **'Controller Ready'**
  String get wizardStepSuccessTitle;

  /// No description provided for @wizardStepSuccessDesc.
  ///
  /// In en, this message translates to:
  /// **'Your ESP32 is online and streaming live soil readings. Name this zone and pick a crop icon.'**
  String get wizardStepSuccessDesc;

  /// No description provided for @plantTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Crop or zone icon'**
  String get plantTypeLabel;

  /// No description provided for @finishSetup.
  ///
  /// In en, this message translates to:
  /// **'Open dashboard'**
  String get finishSetup;

  /// No description provided for @navDashboard.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get navDashboard;

  /// No description provided for @navAutomation.
  ///
  /// In en, this message translates to:
  /// **'Automation'**
  String get navAutomation;

  /// No description provided for @navHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get navHistory;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @offlineBannerMessage.
  ///
  /// In en, this message translates to:
  /// **'Device offline — showing last known data'**
  String get offlineBannerMessage;

  /// No description provided for @soilMoisture.
  ///
  /// In en, this message translates to:
  /// **'Soil Moisture'**
  String get soilMoisture;

  /// No description provided for @moistureDryStatus.
  ///
  /// In en, this message translates to:
  /// **'Soil is dry, watering soon'**
  String get moistureDryStatus;

  /// No description provided for @moistureOptimalStatus.
  ///
  /// In en, this message translates to:
  /// **'Soil moisture is optimal'**
  String get moistureOptimalStatus;

  /// No description provided for @moistureWetStatus.
  ///
  /// In en, this message translates to:
  /// **'Soil is saturated, watering paused'**
  String get moistureWetStatus;

  /// No description provided for @zoneDry.
  ///
  /// In en, this message translates to:
  /// **'Dry'**
  String get zoneDry;

  /// No description provided for @zoneOptimal.
  ///
  /// In en, this message translates to:
  /// **'Optimal'**
  String get zoneOptimal;

  /// No description provided for @zoneWet.
  ///
  /// In en, this message translates to:
  /// **'Wet'**
  String get zoneWet;

  /// No description provided for @temperature.
  ///
  /// In en, this message translates to:
  /// **'Temperature'**
  String get temperature;

  /// No description provided for @humidity.
  ///
  /// In en, this message translates to:
  /// **'Humidity'**
  String get humidity;

  /// No description provided for @tankLevel.
  ///
  /// In en, this message translates to:
  /// **'Water Tank'**
  String get tankLevel;

  /// No description provided for @tankLowWarning.
  ///
  /// In en, this message translates to:
  /// **'Low tank level'**
  String get tankLowWarning;

  /// No description provided for @pumpStatus.
  ///
  /// In en, this message translates to:
  /// **'Pump Relay'**
  String get pumpStatus;

  /// No description provided for @pumpOn.
  ///
  /// In en, this message translates to:
  /// **'Running'**
  String get pumpOn;

  /// No description provided for @pumpOff.
  ///
  /// In en, this message translates to:
  /// **'Idle'**
  String get pumpOff;

  /// No description provided for @pumpPending.
  ///
  /// In en, this message translates to:
  /// **'Syncing...'**
  String get pumpPending;

  /// No description provided for @quickActions.
  ///
  /// In en, this message translates to:
  /// **'Quick Actions'**
  String get quickActions;

  /// No description provided for @pumpToggleLabel.
  ///
  /// In en, this message translates to:
  /// **'Water Pump'**
  String get pumpToggleLabel;

  /// No description provided for @modeAuto.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get modeAuto;

  /// No description provided for @modeManual.
  ///
  /// In en, this message translates to:
  /// **'Manual'**
  String get modeManual;

  /// No description provided for @moisture24hPreview.
  ///
  /// In en, this message translates to:
  /// **'24h Moisture Trend'**
  String get moisture24hPreview;

  /// No description provided for @viewFullHistory.
  ///
  /// In en, this message translates to:
  /// **'Full history'**
  String get viewFullHistory;

  /// No description provided for @switchDevice.
  ///
  /// In en, this message translates to:
  /// **'Switch device'**
  String get switchDevice;

  /// No description provided for @allDevices.
  ///
  /// In en, this message translates to:
  /// **'All devices'**
  String get allDevices;

  /// No description provided for @pumpControlTitle.
  ///
  /// In en, this message translates to:
  /// **'Pump Control'**
  String get pumpControlTitle;

  /// No description provided for @pumpTapToStart.
  ///
  /// In en, this message translates to:
  /// **'Tap to start pump'**
  String get pumpTapToStart;

  /// No description provided for @pumpTapToStop.
  ///
  /// In en, this message translates to:
  /// **'Tap to stop pump'**
  String get pumpTapToStop;

  /// No description provided for @pumpCommandPending.
  ///
  /// In en, this message translates to:
  /// **'Waiting for ESP32 confirmation...'**
  String get pumpCommandPending;

  /// No description provided for @pumpDisabledAutoNotice.
  ///
  /// In en, this message translates to:
  /// **'Manual pump control is disabled while Auto mode is active. Switch to Manual mode to override.'**
  String get pumpDisabledAutoNotice;

  /// No description provided for @manualDurationLabel.
  ///
  /// In en, this message translates to:
  /// **'Manual run duration'**
  String get manualDurationLabel;

  /// No description provided for @minutesShort.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String minutesShort(int minutes);

  /// No description provided for @safetyLimitLabel.
  ///
  /// In en, this message translates to:
  /// **'Safety max runtime: {minutes} min'**
  String safetyLimitLabel(int minutes);

  /// No description provided for @remainingRuntime.
  ///
  /// In en, this message translates to:
  /// **'Auto-shutoff in {time}'**
  String remainingRuntime(String time);

  /// No description provided for @longRunConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Start long manual watering?'**
  String get longRunConfirmTitle;

  /// No description provided for @longRunConfirmDesc.
  ///
  /// In en, this message translates to:
  /// **'You selected a {minutes}-minute manual run. Please confirm water tank capacity and drainage.'**
  String longRunConfirmDesc(int minutes);

  /// No description provided for @startPump.
  ///
  /// In en, this message translates to:
  /// **'Start pump'**
  String get startPump;

  /// No description provided for @pumpStartedSnackbar.
  ///
  /// In en, this message translates to:
  /// **'Pump confirmed ON by ESP32'**
  String get pumpStartedSnackbar;

  /// No description provided for @pumpStoppedSnackbar.
  ///
  /// In en, this message translates to:
  /// **'Pump confirmed OFF by ESP32'**
  String get pumpStoppedSnackbar;

  /// No description provided for @automationTitle.
  ///
  /// In en, this message translates to:
  /// **'Automation'**
  String get automationTitle;

  /// No description provided for @thresholdsSection.
  ///
  /// In en, this message translates to:
  /// **'Moisture Thresholds'**
  String get thresholdsSection;

  /// No description provided for @startWateringBelow.
  ///
  /// In en, this message translates to:
  /// **'Start below {percent}%'**
  String startWateringBelow(int percent);

  /// No description provided for @stopWateringAbove.
  ///
  /// In en, this message translates to:
  /// **'Stop above {percent}%'**
  String stopWateringAbove(int percent);

  /// No description provided for @schedulesSection.
  ///
  /// In en, this message translates to:
  /// **'Watering Schedules'**
  String get schedulesSection;

  /// No description provided for @addSchedule.
  ///
  /// In en, this message translates to:
  /// **'Add schedule'**
  String get addSchedule;

  /// No description provided for @editSchedule.
  ///
  /// In en, this message translates to:
  /// **'Edit schedule'**
  String get editSchedule;

  /// No description provided for @noSchedulesTitle.
  ///
  /// In en, this message translates to:
  /// **'No schedules configured'**
  String get noSchedulesTitle;

  /// No description provided for @noSchedulesDesc.
  ///
  /// In en, this message translates to:
  /// **'Add recurring morning or evening watering windows synced directly to the ESP32 clock.'**
  String get noSchedulesDesc;

  /// No description provided for @scheduleDeleted.
  ///
  /// In en, this message translates to:
  /// **'Schedule removed'**
  String get scheduleDeleted;

  /// No description provided for @safetySection.
  ///
  /// In en, this message translates to:
  /// **'Pump Safety'**
  String get safetySection;

  /// No description provided for @maxPumpRuntimeLabel.
  ///
  /// In en, this message translates to:
  /// **'Max continuous runtime'**
  String get maxPumpRuntimeLabel;

  /// No description provided for @calibrationSection.
  ///
  /// In en, this message translates to:
  /// **'Sensor Calibration'**
  String get calibrationSection;

  /// No description provided for @calibrationDesc.
  ///
  /// In en, this message translates to:
  /// **'Calibrate raw capacitive ADC readings for dry air and submerged water.'**
  String get calibrationDesc;

  /// No description provided for @calStepDryTitle.
  ///
  /// In en, this message translates to:
  /// **'Step 1: Keep sensor dry'**
  String get calStepDryTitle;

  /// No description provided for @calStepDryDesc.
  ///
  /// In en, this message translates to:
  /// **'Wipe the moisture probe clean and hold it in dry air, then tap Capture.'**
  String get calStepDryDesc;

  /// No description provided for @calStepWetTitle.
  ///
  /// In en, this message translates to:
  /// **'Step 2: Submerge in water'**
  String get calStepWetTitle;

  /// No description provided for @calStepWetDesc.
  ///
  /// In en, this message translates to:
  /// **'Place the sensing tip in a cup of water up to the mark, then tap Capture.'**
  String get calStepWetDesc;

  /// No description provided for @captureReading.
  ///
  /// In en, this message translates to:
  /// **'Capture'**
  String get captureReading;

  /// No description provided for @rawAdcValue.
  ///
  /// In en, this message translates to:
  /// **'Raw ADC: {value}'**
  String rawAdcValue(int value);

  /// No description provided for @calibrationSuccess.
  ///
  /// In en, this message translates to:
  /// **'Calibration complete! Dry: {dry} / Wet: {wet}'**
  String calibrationSuccess(int dry, int wet);

  /// No description provided for @recalibrate.
  ///
  /// In en, this message translates to:
  /// **'Recalibrate'**
  String get recalibrate;

  /// No description provided for @unsavedChangesPrompt.
  ///
  /// In en, this message translates to:
  /// **'You have unsaved automation changes'**
  String get unsavedChangesPrompt;

  /// No description provided for @saveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get saveChanges;

  /// No description provided for @automationSaved.
  ///
  /// In en, this message translates to:
  /// **'Automation settings synced to ESP32'**
  String get automationSaved;

  /// No description provided for @historyTitle.
  ///
  /// In en, this message translates to:
  /// **'History & Analytics'**
  String get historyTitle;

  /// No description provided for @range24h.
  ///
  /// In en, this message translates to:
  /// **'24h'**
  String get range24h;

  /// No description provided for @range7d.
  ///
  /// In en, this message translates to:
  /// **'7d'**
  String get range7d;

  /// No description provided for @range30d.
  ///
  /// In en, this message translates to:
  /// **'30d'**
  String get range30d;

  /// No description provided for @thresholdLineLabel.
  ///
  /// In en, this message translates to:
  /// **'Start threshold'**
  String get thresholdLineLabel;

  /// No description provided for @pumpActivityLog.
  ///
  /// In en, this message translates to:
  /// **'Pump Activity Log'**
  String get pumpActivityLog;

  /// No description provided for @exportCsv.
  ///
  /// In en, this message translates to:
  /// **'Export CSV'**
  String get exportCsv;

  /// No description provided for @csvExportedSnackbar.
  ///
  /// In en, this message translates to:
  /// **'Exported {count} telemetry rows to CSV'**
  String csvExportedSnackbar(int count);

  /// No description provided for @historyEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No telemetry recorded'**
  String get historyEmptyTitle;

  /// No description provided for @historyEmptyDesc.
  ///
  /// In en, this message translates to:
  /// **'Sensor readings will appear here once your ESP32 completes its first sync interval.'**
  String get historyEmptyDesc;

  /// No description provided for @triggerAuto.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get triggerAuto;

  /// No description provided for @triggerManual.
  ///
  /// In en, this message translates to:
  /// **'Manual'**
  String get triggerManual;

  /// No description provided for @triggerSchedule.
  ///
  /// In en, this message translates to:
  /// **'Schedule'**
  String get triggerSchedule;

  /// No description provided for @notificationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationsTitle;

  /// No description provided for @markAllRead.
  ///
  /// In en, this message translates to:
  /// **'Mark all read'**
  String get markAllRead;

  /// No description provided for @allMarkedRead.
  ///
  /// In en, this message translates to:
  /// **'All alerts marked as read'**
  String get allMarkedRead;

  /// No description provided for @notificationsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'All clear'**
  String get notificationsEmptyTitle;

  /// No description provided for @notificationsEmptyDesc.
  ///
  /// In en, this message translates to:
  /// **'No irrigation alerts or hardware warnings to review.'**
  String get notificationsEmptyDesc;

  /// No description provided for @notificationPreferencesTitle.
  ///
  /// In en, this message translates to:
  /// **'Alert Preferences'**
  String get notificationPreferencesTitle;

  /// No description provided for @prefDrySoil.
  ///
  /// In en, this message translates to:
  /// **'Dry soil threshold alerts'**
  String get prefDrySoil;

  /// No description provided for @prefLowTank.
  ///
  /// In en, this message translates to:
  /// **'Low water tank warnings'**
  String get prefLowTank;

  /// No description provided for @prefDeviceOffline.
  ///
  /// In en, this message translates to:
  /// **'ESP32 offline alerts'**
  String get prefDeviceOffline;

  /// No description provided for @prefSensorFailure.
  ///
  /// In en, this message translates to:
  /// **'Sensor fault detection'**
  String get prefSensorFailure;

  /// No description provided for @offlineTimeoutLabel.
  ///
  /// In en, this message translates to:
  /// **'Offline alert delay'**
  String get offlineTimeoutLabel;

  /// No description provided for @preferencesSaved.
  ///
  /// In en, this message translates to:
  /// **'Notification preferences saved'**
  String get preferencesSaved;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @editProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get editProfile;

  /// No description provided for @appearanceSection.
  ///
  /// In en, this message translates to:
  /// **'Appearance & Locale'**
  String get appearanceSection;

  /// No description provided for @themeLabel.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get themeLabel;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @languageLabel.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageLabel;

  /// No description provided for @temperatureUnitLabel.
  ///
  /// In en, this message translates to:
  /// **'Temperature unit'**
  String get temperatureUnitLabel;

  /// No description provided for @systemSection.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get systemSection;

  /// No description provided for @manageDevices.
  ///
  /// In en, this message translates to:
  /// **'Manage ESP32 devices'**
  String get manageDevices;

  /// No description provided for @alertPreferences.
  ///
  /// In en, this message translates to:
  /// **'Alert preferences'**
  String get alertPreferences;

  /// No description provided for @aboutApp.
  ///
  /// In en, this message translates to:
  /// **'About VerdantESP'**
  String get aboutApp;

  /// No description provided for @aboutDesc.
  ///
  /// In en, this message translates to:
  /// **'ESP32 Smart Irrigation controller UI v1.0.0. Built for high-visibility outdoor monitoring.'**
  String get aboutDesc;

  /// No description provided for @helpSupport.
  ///
  /// In en, this message translates to:
  /// **'Help & wiring guide'**
  String get helpSupport;

  /// No description provided for @helpDesc.
  ///
  /// In en, this message translates to:
  /// **'Ensure soil probe is connected to GPIO 34, DHT22 to GPIO 4, and pump relay to GPIO 26.'**
  String get helpDesc;

  /// No description provided for @logoutButton.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get logoutButton;

  /// No description provided for @logoutConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Log out?'**
  String get logoutConfirmTitle;

  /// No description provided for @logoutConfirmDesc.
  ///
  /// In en, this message translates to:
  /// **'You will need to sign in again to access your ESP32 controllers.'**
  String get logoutConfirmDesc;

  /// No description provided for @profileUpdated.
  ///
  /// In en, this message translates to:
  /// **'Profile updated'**
  String get profileUpdated;

  /// No description provided for @genericErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Could not load data'**
  String get genericErrorTitle;

  /// No description provided for @genericErrorDesc.
  ///
  /// In en, this message translates to:
  /// **'The controller did not respond in time. Check your connection and retry.'**
  String get genericErrorDesc;

  /// No description provided for @dayMon.
  ///
  /// In en, this message translates to:
  /// **'Mon'**
  String get dayMon;

  /// No description provided for @dayTue.
  ///
  /// In en, this message translates to:
  /// **'Tue'**
  String get dayTue;

  /// No description provided for @dayWed.
  ///
  /// In en, this message translates to:
  /// **'Wed'**
  String get dayWed;

  /// No description provided for @dayThu.
  ///
  /// In en, this message translates to:
  /// **'Thu'**
  String get dayThu;

  /// No description provided for @dayFri.
  ///
  /// In en, this message translates to:
  /// **'Fri'**
  String get dayFri;

  /// No description provided for @daySat.
  ///
  /// In en, this message translates to:
  /// **'Sat'**
  String get daySat;

  /// No description provided for @daySun.
  ///
  /// In en, this message translates to:
  /// **'Sun'**
  String get daySun;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
