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
  String get loginTitle => 'Welcome back';

  @override
  String get loginSubtitle => 'Sign in to book trusted home repair';

  @override
  String get registerTitle => 'Create your account';

  @override
  String get registerSubtitle => 'Join FixIt and get your home repaired';

  @override
  String get nameLabel => 'Full name';

  @override
  String get phoneLabel => 'Phone number';

  @override
  String get passwordLabel => 'Password';

  @override
  String get phoneHint => '0 100 000 0000';

  @override
  String get loginButton => 'Sign in';

  @override
  String get registerButton => 'Create account';

  @override
  String get noAccount => 'New to FixIt?';

  @override
  String get createAccount => 'Create an account';

  @override
  String get haveAccount => 'Already have an account?';

  @override
  String get signIn => 'Sign in';

  @override
  String get invalidCredentials => 'Phone number or password is incorrect';

  @override
  String get phoneTaken => 'This phone number is already registered';

  @override
  String get noInternet =>
      'No internet connection. Check your connection and try again.';

  @override
  String get phoneRequired => 'Phone number is required';

  @override
  String get phoneInvalid => 'Enter a valid phone number (e.g. 01234567890)';

  @override
  String get passwordRequired => 'Password is required';

  @override
  String get passwordTooShort => 'Password must be at least 8 characters';

  @override
  String get passwordTooLong => 'Password must be at most 128 characters';

  @override
  String get nameTooShort => 'Name must be at least 2 characters';

  @override
  String get nameTooLong => 'Name must be at most 60 characters';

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
