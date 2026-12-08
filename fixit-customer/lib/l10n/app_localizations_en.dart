// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'FixIt';

  @override
  String get splashTagline => 'Home repair, made easy';

  @override
  String get loginTitle => 'Welcome to FixIt';

  @override
  String get loginSubtitle => 'Sign in to book a repair';

  @override
  String get homeTitle => 'My Jobs';

  @override
  String get homePlaceholder => 'Your jobs will appear here.';

  @override
  String get phasePlaceholder => 'This screen will be built in the next phase.';

  @override
  String get switchLanguage => 'العربية';

  @override
  String get switchTheme => 'Switch theme';

  @override
  String get retry => 'Retry';

  @override
  String get logout => 'Log out';
}
