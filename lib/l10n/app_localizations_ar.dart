// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'فيردانت ESP';

  @override
  String get appTagline => 'تحكم ذكي في الري عبر ESP32';

  @override
  String get loading => 'جاري التحميل...';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get cancel => 'إلغاء';

  @override
  String get save => 'حفظ';

  @override
  String get delete => 'حذف';

  @override
  String get rename => 'إعادة تسمية';

  @override
  String get undo => 'تراجع';

  @override
  String get confirm => 'تأكيد';

  @override
  String get skip => 'تخطي';

  @override
  String get next => 'التالي';

  @override
  String get done => 'تم';

  @override
  String get getStarted => 'ابدأ الآن';

  @override
  String get back => 'رجوع';

  @override
  String get close => 'إغلاق';

  @override
  String get ok => 'حسناً';

  @override
  String get onboardingMonitorTitle => 'راقب التربة لحظياً';

  @override
  String get onboardingMonitorDesc =>
      'تابع رطوبة التربة ودرجة الحرارة والرطوبة ومستوى الخزان مباشرة من مستشعرات ESP32 بوضوح عالٍ تحت الشمس.';

  @override
  String get onboardingControlTitle => 'تحكم في الري من أي مكان';

  @override
  String get onboardingControlDesc =>
      'شغّل المضخة يدوياً مع حدود أمان للتشغيل أو بدّل إلى الوضع التلقائي المدار عبر ESP32.';

  @override
  String get onboardingAutomateTitle => 'أتمتة كاملة للمحاصيل';

  @override
  String get onboardingAutomateDesc =>
      'اضبط حدود الرطوبة، وجداول الري الأسبوعية، وعاير المستشعرات في خطوتين بسيطتين.';

  @override
  String get loginTitle => 'مرحباً بعودتك';

  @override
  String get loginSubtitle =>
      'سجّل الدخول لمراقبة وإدارة مناطق الري الذكي ESP32.';

  @override
  String get emailLabel => 'البريد الإلكتروني';

  @override
  String get emailHint => 'grower@farm.io';

  @override
  String get passwordLabel => 'كلمة المرور';

  @override
  String get passwordHint => 'أدخل كلمة المرور';

  @override
  String get forgotPassword => 'نسيت كلمة المرور؟';

  @override
  String get loginButton => 'تسجيل الدخول';

  @override
  String get noAccountPrompt => 'مستخدم جديد؟';

  @override
  String get signUpLink => 'إنشاء حساب';

  @override
  String get emailRequired => 'البريد الإلكتروني مطلوب';

  @override
  String get emailInvalid => 'أدخل بريداً إلكترونياً صحيحاً';

  @override
  String get passwordRequired => 'كلمة المرور مطلوبة';

  @override
  String get passwordTooShort => 'يجب أن تكون كلمة المرور 6 أحرف على الأقل';

  @override
  String get invalidCredentials => 'البريد الإلكتروني أو كلمة المرور غير صحيحة';

  @override
  String get signUpTitle => 'إنشاء حساب';

  @override
  String get signUpSubtitle =>
      'أنشئ ملفك الشخصي لربط وحدات التحكم بالري ESP32.';

  @override
  String get fullNameLabel => 'الاسم الكامل';

  @override
  String get fullNameHint => 'سمير حداد';

  @override
  String get nameRequired => 'الاسم مطلوب';

  @override
  String get confirmPasswordLabel => 'تأكيد كلمة المرور';

  @override
  String get passwordsDoNotMatch => 'كلمتا المرور غير متطابقتين';

  @override
  String get createAccountButton => 'إنشاء الحساب';

  @override
  String get alreadyHaveAccount => 'لديك حساب بالفعل؟';

  @override
  String get loginLink => 'تسجيل الدخول';

  @override
  String get forgotPasswordTitle => 'استعادة كلمة المرور';

  @override
  String get forgotPasswordSubtitle =>
      'أدخل بريدك الإلكتروني وسنرسل لك رابط إعادة التعيين.';

  @override
  String get sendResetLink => 'إرسال الرابط';

  @override
  String get resetEmailSentTitle => 'تحقق من بريدك';

  @override
  String resetEmailSentDesc(String email) {
    return 'أرسلنا رابط إعادة تعيين كلمة المرور إلى $email.';
  }

  @override
  String get backToLogin => 'العودة لتسجيل الدخول';

  @override
  String get myDevicesTitle => 'أجهزتي';

  @override
  String get addDevice => 'إضافة جهاز';

  @override
  String get devicesEmptyTitle => 'لا توجد وحدات ESP32 بعد';

  @override
  String get devicesEmptyDesc =>
      'قم بإقران أول وحدة تحكم بالري عبر البلوتوث لبدء مراقبة الرطوبة وأتمتة السقي.';

  @override
  String get deviceOffline => 'غير متصل';

  @override
  String get deviceOnline => 'متصل';

  @override
  String lastSeenMinutes(int minutes) {
    return 'آخر ظهور قبل $minutes د';
  }

  @override
  String get lastSeenJustNow => 'مباشر';

  @override
  String get renameDeviceTitle => 'تسمية الجهاز';

  @override
  String get deviceNameLabel => 'اسم الجهاز';

  @override
  String get deleteDeviceTitle => 'حذف الجهاز؟';

  @override
  String deleteDeviceMessage(String name) {
    return 'سيتم فصل $name من حسابك. الجداول المحلية تبقى على وحدة ESP32.';
  }

  @override
  String deviceDeleted(String name) {
    return 'تم حذف $name';
  }

  @override
  String deviceRenamed(String name) {
    return 'تم تغيير الاسم إلى $name';
  }

  @override
  String get wizardStepScanTitle => 'البحث عن ESP32';

  @override
  String get wizardStepScanDesc =>
      'شغّل وحدة التحكم وابقَ ضمن 3 أمتار للإقران عبر البلوتوث.';

  @override
  String get scanningBle => 'جاري البحث عبر البلوتوث...';

  @override
  String get scanAgain => 'بحث مجدداً';

  @override
  String get bleScanFailed =>
      'انتهى وقت البحث. تأكد من تفعيل البلوتوث ووضع الإقران في ESP32.';

  @override
  String signalStrength(int rssi) {
    return 'الإشارة $rssi dBm';
  }

  @override
  String get wizardStepWifiTitle => 'الاتصال بشبكة Wi-Fi';

  @override
  String get wizardStepWifiDesc =>
      'اختر شبكة Wi-Fi بتردد 2.4 جيجاهرتز التي ستتصل بها وحدة ESP32.';

  @override
  String get wifiSsidLabel => 'اسم الشبكة (SSID)';

  @override
  String get wifiPasswordLabel => 'كلمة مرور Wi-Fi';

  @override
  String get wifiConnectButton => 'إعداد الجهاز';

  @override
  String get wizardStepConnectingTitle => 'جاري إعداد ESP32';

  @override
  String get connectingBleStep => 'جاري الربط عبر البلوتوث...';

  @override
  String get connectingWifiStep => 'إرسال بيانات Wi-Fi إلى ESP32...';

  @override
  String get connectingCloudStep => 'التحقق من نبض المستشعرات...';

  @override
  String get provisioningFailed =>
      'تعذر اتصال ESP32 بالشبكة. تحقق من كلمة المرور وتردد 2.4 جيجاهرتز.';

  @override
  String get wizardStepSuccessTitle => 'الوحدة جاهزة';

  @override
  String get wizardStepSuccessDesc =>
      'وحدة ESP32 متصلة وتبث القراءات الآن. سمِّ المنطقة واختر أيقونة المحصول.';

  @override
  String get plantTypeLabel => 'نوع المحصول أو المنطقة';

  @override
  String get finishSetup => 'فتح لوحة التحكم';

  @override
  String get navDashboard => 'الرئيسية';

  @override
  String get navAutomation => 'الأتمتة';

  @override
  String get navHistory => 'السجل';

  @override
  String get navSettings => 'الإعدادات';

  @override
  String get offlineBannerMessage => 'الجهاز غير متصل — يتم عرض آخر القراءات';

  @override
  String get soilMoisture => 'رطوبة التربة';

  @override
  String get moistureDryStatus => 'التربة جافة، سيتم السقي قريباً';

  @override
  String get moistureOptimalStatus => 'رطوبة التربة مثالية';

  @override
  String get moistureWetStatus => 'التربة مشبعة، السقي متوقف';

  @override
  String get zoneDry => 'جافة';

  @override
  String get zoneOptimal => 'مثالية';

  @override
  String get zoneWet => 'مبللة';

  @override
  String get temperature => 'الحرارة';

  @override
  String get humidity => 'الرطوبة';

  @override
  String get tankLevel => 'خزان المياه';

  @override
  String get tankLowWarning => 'مستوى الخزان منخفض';

  @override
  String get pumpStatus => 'مضخة الري';

  @override
  String get pumpOn => 'تعمل';

  @override
  String get pumpOff => 'متوقفة';

  @override
  String get pumpPending => 'مزامنة...';

  @override
  String get quickActions => 'إجراءات سريعة';

  @override
  String get pumpToggleLabel => 'مضخة المياه';

  @override
  String get modeAuto => 'تلقائي';

  @override
  String get modeManual => 'يدوي';

  @override
  String get moisture24hPreview => 'رطوبة التربة 24 ساعة';

  @override
  String get viewFullHistory => 'السجل الكامل';

  @override
  String get switchDevice => 'تبديل الجهاز';

  @override
  String get allDevices => 'كل الأجهزة';

  @override
  String get pumpControlTitle => 'التحكم بالمضخة';

  @override
  String get pumpTapToStart => 'اضغط لتشغيل المضخة';

  @override
  String get pumpTapToStop => 'اضغط لإيقاف المضخة';

  @override
  String get pumpCommandPending => 'بانتظار تأكيد ESP32...';

  @override
  String get pumpDisabledAutoNotice =>
      'التحكم اليدوي معطّل أثناء الوضع التلقائي. بدّل إلى الوضع اليدوي للتشغيل المباشر.';

  @override
  String get manualDurationLabel => 'مدة التشغيل اليدوي';

  @override
  String minutesShort(int minutes) {
    return '$minutes د';
  }

  @override
  String safetyLimitLabel(int minutes) {
    return 'الحد الأقصى للأمان: $minutes د';
  }

  @override
  String remainingRuntime(String time) {
    return 'إيقاف تلقائي خلال $time';
  }

  @override
  String get longRunConfirmTitle => 'تشغيل يدوي لمدة طويلة؟';

  @override
  String longRunConfirmDesc(int minutes) {
    return 'اخترت تشغيلاً يدوياً لمدة $minutes دقيقة. تأكد من كفاية الخزان والتصريف.';
  }

  @override
  String get startPump => 'تشغيل المضخة';

  @override
  String get pumpStartedSnackbar => 'أكدت وحدة ESP32 تشغيل المضخة';

  @override
  String get pumpStoppedSnackbar => 'أكدت وحدة ESP32 إيقاف المضخة';

  @override
  String get automationTitle => 'الأتمتة';

  @override
  String get thresholdsSection => 'حدود الرطوبة';

  @override
  String startWateringBelow(int percent) {
    return 'تشغيل أقل من $percent%';
  }

  @override
  String stopWateringAbove(int percent) {
    return 'إيقاف أعلى من $percent%';
  }

  @override
  String get schedulesSection => 'جداول السقي';

  @override
  String get addSchedule => 'إضافة جدول';

  @override
  String get editSchedule => 'تعديل الجدول';

  @override
  String get noSchedulesTitle => 'لا توجد جداول';

  @override
  String get noSchedulesDesc =>
      'أضف أوقات ري متكررة متزامنة مباشرة مع ساعة ESP32.';

  @override
  String get scheduleDeleted => 'تم حذف الجدول';

  @override
  String get safetySection => 'أمان المضخة';

  @override
  String get maxPumpRuntimeLabel => 'أقصى مدة تشغيل متواصل';

  @override
  String get calibrationSection => 'معايرة المستشعر';

  @override
  String get calibrationDesc =>
      'عاير قراءات ADC الخام في الهواء الجاف وفي الماء.';

  @override
  String get calStepDryTitle => 'الخطوة 1: المستشعر جاف';

  @override
  String get calStepDryDesc => 'جفف مجس الرطوبة في الهواء ثم اضغط التقاط.';

  @override
  String get calStepWetTitle => 'الخطوة 2: غمر في الماء';

  @override
  String get calStepWetDesc =>
      'ضع طرف المجس في كوب ماء حتى العلامة ثم اضغط التقاط.';

  @override
  String get captureReading => 'التقاط';

  @override
  String rawAdcValue(int value) {
    return 'قيمة ADC: $value';
  }

  @override
  String calibrationSuccess(int dry, int wet) {
    return 'تمت المعايرة! جاف: $dry / ماء: $wet';
  }

  @override
  String get recalibrate => 'إعادة المعايرة';

  @override
  String get unsavedChangesPrompt => 'لديك تغييرات غير محفوظة';

  @override
  String get saveChanges => 'حفظ التغييرات';

  @override
  String get automationSaved => 'تمت مزامنة الإعدادات مع ESP32';

  @override
  String get historyTitle => 'السجل والتحليلات';

  @override
  String get range24h => '24 س';

  @override
  String get range7d => '7 أيام';

  @override
  String get range30d => '30 يوماً';

  @override
  String get thresholdLineLabel => 'حد التشغيل';

  @override
  String get pumpActivityLog => 'سجل تشغيل المضخة';

  @override
  String get exportCsv => 'تصدير CSV';

  @override
  String csvExportedSnackbar(int count) {
    return 'تم تصدير $count صفاً إلى CSV';
  }

  @override
  String get historyEmptyTitle => 'لا توجد بيانات مسجلة';

  @override
  String get historyEmptyDesc =>
      'ستظهر قراءات المستشعرات هنا بعد أول مزامنة لوحدة ESP32.';

  @override
  String get triggerAuto => 'تلقائي';

  @override
  String get triggerManual => 'يدوي';

  @override
  String get triggerSchedule => 'مجدول';

  @override
  String get notificationsTitle => 'التنبيهات';

  @override
  String get markAllRead => 'تحديد الكل كمقروء';

  @override
  String get allMarkedRead => 'تم تحديد جميع التنبيهات كمقروءة';

  @override
  String get notificationsEmptyTitle => 'لا توجد تنبيهات';

  @override
  String get notificationsEmptyDesc =>
      'جميع مناطق الري والمستشعرات تعمل بشكل سليم.';

  @override
  String get notificationPreferencesTitle => 'تفضيلات التنبيهات';

  @override
  String get prefDrySoil => 'تنبيهات جفاف التربة';

  @override
  String get prefLowTank => 'تحذيرات انخفاض الخزان';

  @override
  String get prefDeviceOffline => 'تنبيهات انقطاع ESP32';

  @override
  String get prefSensorFailure => 'كشف أعطال المستشعرات';

  @override
  String get offlineTimeoutLabel => 'مهلة تنبيه الانقطاع';

  @override
  String get preferencesSaved => 'تم حفظ تفضيلات التنبيهات';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get editProfile => 'تعديل الملف';

  @override
  String get appearanceSection => 'المظهر واللغة';

  @override
  String get themeLabel => 'السمة';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeDark => 'داكن';

  @override
  String get themeSystem => 'النظام';

  @override
  String get languageLabel => 'اللغة';

  @override
  String get temperatureUnitLabel => 'وحدة الحرارة';

  @override
  String get systemSection => 'النظام';

  @override
  String get manageDevices => 'إدارة أجهزة ESP32';

  @override
  String get alertPreferences => 'تفضيلات التنبيهات';

  @override
  String get aboutApp => 'حول فيردانت ESP';

  @override
  String get aboutDesc =>
      'واجهة تحكم بالري الذكي ESP32 الإصدار 1.0.0. مصممة للوضوح العالي في الهواء الطلق.';

  @override
  String get helpSupport => 'المساعدة والتوصيل';

  @override
  String get helpDesc =>
      'وصّل مجس الرطوبة بمنفذ GPIO 34 ومستشعر DHT22 بمنفذ GPIO 4 ومرحل المضخة بمنفذ GPIO 26.';

  @override
  String get logoutButton => 'تسجيل الخروج';

  @override
  String get logoutConfirmTitle => 'تسجيل الخروج؟';

  @override
  String get logoutConfirmDesc =>
      'ستحتاج لتسجيل الدخول مجدداً للوصول إلى وحدات التحكم.';

  @override
  String get profileUpdated => 'تم تحديث الملف الشخصي';

  @override
  String get genericErrorTitle => 'تعذر تحميل البيانات';

  @override
  String get genericErrorDesc =>
      'لم تستجب وحدة التحكم في الوقت المحدد. تحقق من الاتصال وأعد المحاولة.';

  @override
  String get dayMon => 'إث';

  @override
  String get dayTue => 'ثل';

  @override
  String get dayWed => 'أر';

  @override
  String get dayThu => 'خم';

  @override
  String get dayFri => 'جم';

  @override
  String get daySat => 'سب';

  @override
  String get daySun => 'أح';
}
