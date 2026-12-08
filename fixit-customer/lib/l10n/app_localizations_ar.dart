// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'FixIt';

  @override
  String get splashTagline => 'إصلاح منزلك بسهولة';

  @override
  String get loginTitle => 'مرحبًا بك في FixIt';

  @override
  String get loginSubtitle => 'سجّل الدخول لحجز خدمة إصلاح';

  @override
  String get homeTitle => 'طلباتي';

  @override
  String get homePlaceholder => 'ستظهر طلباتك هنا.';

  @override
  String get phasePlaceholder => 'سيتم بناء هذه الشاشة في المرحلة التالية.';

  @override
  String get switchLanguage => 'English';

  @override
  String get switchTheme => 'تبديل المظهر';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get logout => 'تسجيل الخروج';
}
