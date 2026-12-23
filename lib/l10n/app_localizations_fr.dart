// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'VerdantESP';

  @override
  String get appTagline => 'Contrôle d\'irrigation ESP32';

  @override
  String get loading => 'Chargement...';

  @override
  String get retry => 'Réessayer';

  @override
  String get cancel => 'Annuler';

  @override
  String get save => 'Enregistrer';

  @override
  String get delete => 'Supprimer';

  @override
  String get rename => 'Renommer';

  @override
  String get undo => 'Annuler';

  @override
  String get confirm => 'Confirmer';

  @override
  String get skip => 'Passer';

  @override
  String get next => 'Suivant';

  @override
  String get done => 'Terminé';

  @override
  String get getStarted => 'Commencer';

  @override
  String get back => 'Retour';

  @override
  String get close => 'Fermer';

  @override
  String get ok => 'OK';

  @override
  String get onboardingMonitorTitle => 'Surveillez le sol en direct';

  @override
  String get onboardingMonitorDesc =>
      'Suivez l\'humidité du sol, la température, l\'hygrométrie et le niveau du réservoir depuis vos capteurs ESP32, même en plein soleil.';

  @override
  String get onboardingControlTitle => 'Pilotez l\'arrosage partout';

  @override
  String get onboardingControlDesc =>
      'Activez la pompe manuellement avec sécurité de durée maximale ou passez en mode automatique géré par l\'ESP32.';

  @override
  String get onboardingAutomateTitle => 'Automatisez vos cultures';

  @override
  String get onboardingAutomateDesc =>
      'Définissez les seuils d\'humidité, les horaires hebdomadaires et calibrez vos sondes en deux étapes guidées.';

  @override
  String get loginTitle => 'Bon retour';

  @override
  String get loginSubtitle =>
      'Connectez-vous pour gérer vos zones d\'irrigation ESP32.';

  @override
  String get emailLabel => 'Adresse e-mail';

  @override
  String get emailHint => 'producteur@ferme.fr';

  @override
  String get passwordLabel => 'Mot de passe';

  @override
  String get passwordHint => 'Saisissez votre mot de passe';

  @override
  String get forgotPassword => 'Mot de passe oublié ?';

  @override
  String get loginButton => 'Se connecter';

  @override
  String get noAccountPrompt => 'Nouveau sur VerdantESP ?';

  @override
  String get signUpLink => 'Créer un compte';

  @override
  String get emailRequired => 'L\'e-mail est requis';

  @override
  String get emailInvalid => 'Adresse e-mail invalide';

  @override
  String get passwordRequired => 'Le mot de passe est requis';

  @override
  String get passwordTooShort => 'Minimum 6 caractères requis';

  @override
  String get invalidCredentials => 'E-mail ou mot de passe incorrect';

  @override
  String get signUpTitle => 'Créer un compte';

  @override
  String get signUpSubtitle =>
      'Configurez votre profil pour associer vos contrôleurs ESP32.';

  @override
  String get fullNameLabel => 'Nom complet';

  @override
  String get fullNameHint => 'Samir Haddad';

  @override
  String get nameRequired => 'Le nom est requis';

  @override
  String get confirmPasswordLabel => 'Confirmer le mot de passe';

  @override
  String get passwordsDoNotMatch => 'Les mots de passe diffèrent';

  @override
  String get createAccountButton => 'Créer le compte';

  @override
  String get alreadyHaveAccount => 'Vous avez déjà un compte ?';

  @override
  String get loginLink => 'Se connecter';

  @override
  String get forgotPasswordTitle => 'Réinitialiser';

  @override
  String get forgotPasswordSubtitle =>
      'Saisissez votre e-mail pour recevoir les instructions de réinitialisation.';

  @override
  String get sendResetLink => 'Envoyer le lien';

  @override
  String get resetEmailSentTitle => 'Vérifiez votre boîte';

  @override
  String resetEmailSentDesc(String email) {
    return 'Un lien de réinitialisation a été envoyé à $email.';
  }

  @override
  String get backToLogin => 'Retour à la connexion';

  @override
  String get myDevicesTitle => 'Mes appareils';

  @override
  String get addDevice => 'Ajouter';

  @override
  String get devicesEmptyTitle => 'Aucun contrôleur ESP32';

  @override
  String get devicesEmptyDesc =>
      'Associez votre premier contrôleur d\'irrigation ESP32 via Bluetooth pour suivre vos capteurs.';

  @override
  String get deviceOffline => 'Hors ligne';

  @override
  String get deviceOnline => 'En ligne';

  @override
  String lastSeenMinutes(int minutes) {
    return 'Vu il y a $minutes min';
  }

  @override
  String get lastSeenJustNow => 'En direct';

  @override
  String get renameDeviceTitle => 'Renommer l\'appareil';

  @override
  String get deviceNameLabel => 'Nom de l\'appareil';

  @override
  String get deleteDeviceTitle => 'Supprimer l\'appareil ?';

  @override
  String deleteDeviceMessage(String name) {
    return 'Cela dissociera $name de votre compte. Les horaires ESP32 restent enregistrés.';
  }

  @override
  String deviceDeleted(String name) {
    return '$name supprimé';
  }

  @override
  String deviceRenamed(String name) {
    return 'Renommé en $name';
  }

  @override
  String get wizardStepScanTitle => 'Recherche ESP32';

  @override
  String get wizardStepScanDesc =>
      'Allumez votre contrôleur et restez à moins de 3 mètres pour l\'appairage Bluetooth.';

  @override
  String get scanningBle => 'Recherche Bluetooth LE...';

  @override
  String get scanAgain => 'Relancer';

  @override
  String get bleScanFailed =>
      'Délai Bluetooth dépassé. Vérifiez que le Bluetooth est activé et l\'ESP32 en mode appairage.';

  @override
  String signalStrength(int rssi) {
    return 'Signal $rssi dBm';
  }

  @override
  String get wizardStepWifiTitle => 'Connexion Wi-Fi';

  @override
  String get wizardStepWifiDesc =>
      'Choisissez le réseau Wi-Fi 2,4 GHz utilisé par l\'ESP32 pour la télémétrie.';

  @override
  String get wifiSsidLabel => 'Réseau Wi-Fi (SSID)';

  @override
  String get wifiPasswordLabel => 'Mot de passe Wi-Fi';

  @override
  String get wifiConnectButton => 'Configurer';

  @override
  String get wizardStepConnectingTitle => 'Configuration ESP32';

  @override
  String get connectingBleStep => 'Liaison Bluetooth en cours...';

  @override
  String get connectingWifiStep => 'Envoi des identifiants Wi-Fi...';

  @override
  String get connectingCloudStep => 'Vérification de la télémétrie...';

  @override
  String get provisioningFailed =>
      'L\'ESP32 n\'a pas pu rejoindre le Wi-Fi. Vérifiez le mot de passe et la bande 2,4 GHz.';

  @override
  String get wizardStepSuccessTitle => 'Contrôleur prêt';

  @override
  String get wizardStepSuccessDesc =>
      'Votre ESP32 est en ligne. Nommez cette zone et choisissez une icône.';

  @override
  String get plantTypeLabel => 'Type de culture';

  @override
  String get finishSetup => 'Ouvrir le tableau';

  @override
  String get navDashboard => 'Tableau';

  @override
  String get navAutomation => 'Auto';

  @override
  String get navHistory => 'Historique';

  @override
  String get navSettings => 'Réglages';

  @override
  String get offlineBannerMessage =>
      'Appareil hors ligne — dernières données affichées';

  @override
  String get soilMoisture => 'Humidité du sol';

  @override
  String get moistureDryStatus => 'Sol sec, arrosage imminent';

  @override
  String get moistureOptimalStatus => 'Humidité du sol optimale';

  @override
  String get moistureWetStatus => 'Sol saturé, arrosage en pause';

  @override
  String get zoneDry => 'Sec';

  @override
  String get zoneOptimal => 'Optimal';

  @override
  String get zoneWet => 'Humide';

  @override
  String get temperature => 'Température';

  @override
  String get humidity => 'Hygrométrie';

  @override
  String get tankLevel => 'Réservoir';

  @override
  String get tankLowWarning => 'Niveau réservoir bas';

  @override
  String get pumpStatus => 'Relais pompe';

  @override
  String get pumpOn => 'En marche';

  @override
  String get pumpOff => 'Arrêt';

  @override
  String get pumpPending => 'Synchro...';

  @override
  String get quickActions => 'Actions rapides';

  @override
  String get pumpToggleLabel => 'Pompe à eau';

  @override
  String get modeAuto => 'Auto';

  @override
  String get modeManual => 'Manuel';

  @override
  String get moisture24hPreview => 'Tendance 24 h';

  @override
  String get viewFullHistory => 'Voir tout';

  @override
  String get switchDevice => 'Changer d\'appareil';

  @override
  String get allDevices => 'Tous les appareils';

  @override
  String get pumpControlTitle => 'Contrôle pompe';

  @override
  String get pumpTapToStart => 'Appuyer pour démarrer';

  @override
  String get pumpTapToStop => 'Appuyer pour arrêter';

  @override
  String get pumpCommandPending => 'Confirmation ESP32 en attente...';

  @override
  String get pumpDisabledAutoNotice =>
      'Le bouton manuel est désactivé en mode Auto. Passez en mode Manuel pour forcer l\'arrosage.';

  @override
  String get manualDurationLabel => 'Durée manuelle';

  @override
  String minutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String safetyLimitLabel(int minutes) {
    return 'Sécurité max : $minutes min';
  }

  @override
  String remainingRuntime(String time) {
    return 'Arrêt auto dans $time';
  }

  @override
  String get longRunConfirmTitle => 'Arrosage manuel long ?';

  @override
  String longRunConfirmDesc(int minutes) {
    return 'Vous avez choisi $minutes minutes. Vérifiez le niveau d\'eau et le drainage.';
  }

  @override
  String get startPump => 'Démarrer';

  @override
  String get pumpStartedSnackbar => 'Pompe activée par l\'ESP32';

  @override
  String get pumpStoppedSnackbar => 'Pompe arrêtée par l\'ESP32';

  @override
  String get automationTitle => 'Automatisation';

  @override
  String get thresholdsSection => 'Seuils d\'humidité';

  @override
  String startWateringBelow(int percent) {
    return 'Démarrer sous $percent%';
  }

  @override
  String stopWateringAbove(int percent) {
    return 'Arrêter au-dessus de $percent%';
  }

  @override
  String get schedulesSection => 'Horaires d\'arrosage';

  @override
  String get addSchedule => 'Ajouter';

  @override
  String get editSchedule => 'Modifier l\'horaire';

  @override
  String get noSchedulesTitle => 'Aucun horaire';

  @override
  String get noSchedulesDesc =>
      'Ajoutez des plages récurrentes synchronisées avec l\'horloge de l\'ESP32.';

  @override
  String get scheduleDeleted => 'Horaire supprimé';

  @override
  String get safetySection => 'Sécurité pompe';

  @override
  String get maxPumpRuntimeLabel => 'Durée maximale continue';

  @override
  String get calibrationSection => 'Calibration sonde';

  @override
  String get calibrationDesc =>
      'Calibrez les valeurs ADC brutes à sec et dans l\'eau.';

  @override
  String get calStepDryTitle => 'Étape 1 : Sonde sèche';

  @override
  String get calStepDryDesc =>
      'Essuyez la sonde et maintenez-la à l\'air sec, puis capturez.';

  @override
  String get calStepWetTitle => 'Étape 2 : Sonde dans l\'eau';

  @override
  String get calStepWetDesc =>
      'Plongez la pointe dans un verre d\'eau jusqu\'au repère, puis capturez.';

  @override
  String get captureReading => 'Capturer';

  @override
  String rawAdcValue(int value) {
    return 'ADC brut : $value';
  }

  @override
  String calibrationSuccess(int dry, int wet) {
    return 'Calibré ! Sec : $dry / Eau : $wet';
  }

  @override
  String get recalibrate => 'Recalibrer';

  @override
  String get unsavedChangesPrompt => 'Modifications non enregistrées';

  @override
  String get saveChanges => 'Enregistrer';

  @override
  String get automationSaved => 'Paramètres synchronisés avec l\'ESP32';

  @override
  String get historyTitle => 'Historique & Analyses';

  @override
  String get range24h => '24 h';

  @override
  String get range7d => '7 j';

  @override
  String get range30d => '30 j';

  @override
  String get thresholdLineLabel => 'Seuil de départ';

  @override
  String get pumpActivityLog => 'Journal de la pompe';

  @override
  String get exportCsv => 'Exporter CSV';

  @override
  String csvExportedSnackbar(int count) {
    return '$count lignes exportées en CSV';
  }

  @override
  String get historyEmptyTitle => 'Aucune donnée';

  @override
  String get historyEmptyDesc =>
      'Les relevés apparaîtront après la première synchronisation ESP32.';

  @override
  String get triggerAuto => 'Auto';

  @override
  String get triggerManual => 'Manuel';

  @override
  String get triggerSchedule => 'Horaire';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get markAllRead => 'Tout lire';

  @override
  String get allMarkedRead => 'Toutes les alertes marquées comme lues';

  @override
  String get notificationsEmptyTitle => 'Aucune alerte';

  @override
  String get notificationsEmptyDesc =>
      'Tout fonctionne normalement dans vos zones d\'irrigation.';

  @override
  String get notificationPreferencesTitle => 'Préférences d\'alerte';

  @override
  String get prefDrySoil => 'Alertes sol sec';

  @override
  String get prefLowTank => 'Alertes réservoir bas';

  @override
  String get prefDeviceOffline => 'Alertes ESP32 hors ligne';

  @override
  String get prefSensorFailure => 'Défaut de capteur';

  @override
  String get offlineTimeoutLabel => 'Délai avant alerte hors ligne';

  @override
  String get preferencesSaved => 'Préférences enregistrées';

  @override
  String get settingsTitle => 'Réglages';

  @override
  String get editProfile => 'Modifier le profil';

  @override
  String get appearanceSection => 'Apparence & Langue';

  @override
  String get themeLabel => 'Thème';

  @override
  String get themeLight => 'Clair';

  @override
  String get themeDark => 'Sombre';

  @override
  String get themeSystem => 'Système';

  @override
  String get languageLabel => 'Langue';

  @override
  String get temperatureUnitLabel => 'Unité température';

  @override
  String get systemSection => 'Système';

  @override
  String get manageDevices => 'Gérer les ESP32';

  @override
  String get alertPreferences => 'Préférences d\'alerte';

  @override
  String get aboutApp => 'À propos';

  @override
  String get aboutDesc =>
      'Interface contrôleur d\'irrigation ESP32 v1.0.0. Conçue pour une lisibilité optimale en extérieur.';

  @override
  String get helpSupport => 'Aide & câblage';

  @override
  String get helpDesc =>
      'Branchez la sonde sur GPIO 34, le DHT22 sur GPIO 4 et le relais pompe sur GPIO 26.';

  @override
  String get logoutButton => 'Déconnexion';

  @override
  String get logoutConfirmTitle => 'Se déconnecter ?';

  @override
  String get logoutConfirmDesc =>
      'Vous devrez vous reconnecter pour accéder à vos contrôleurs.';

  @override
  String get profileUpdated => 'Profil mis à jour';

  @override
  String get genericErrorTitle => 'Erreur de chargement';

  @override
  String get genericErrorDesc =>
      'Le contrôleur n\'a pas répondu à temps. Vérifiez la connexion.';

  @override
  String get dayMon => 'Lun';

  @override
  String get dayTue => 'Mar';

  @override
  String get dayWed => 'Mer';

  @override
  String get dayThu => 'Jeu';

  @override
  String get dayFri => 'Ven';

  @override
  String get daySat => 'Sam';

  @override
  String get daySun => 'Dim';
}
