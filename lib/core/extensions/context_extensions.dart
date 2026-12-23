import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';
import '../../app/theme.dart';

extension BuildContextX on BuildContext {
  ThemeData get theme => Theme.of(this);
  ColorScheme get colorScheme => Theme.of(this).colorScheme;
  TextTheme get textTheme => Theme.of(this).textTheme;
  IrrigationColors get irrigationColors =>
      Theme.of(this).extension<IrrigationColors>()!;
  AppLocalizations get l10n => AppLocalizations.of(this);

  void showAppSnackBar(String message, {SnackBarAction? action}) {
    final messenger = ScaffoldMessenger.of(this);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: Text(message),
        action: action,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    );
  }
}
