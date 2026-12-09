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
  String get loginTitle => 'مرحبًا بعودتك';

  @override
  String get loginSubtitle => 'سجّل الدخول لحجز خدمة إصلاح موثوقة';

  @override
  String get registerTitle => 'أنشئ حسابك';

  @override
  String get registerSubtitle => 'انضم إلى FixIt وأصلح منزلك بسهولة';

  @override
  String get nameLabel => 'الاسم بالكامل';

  @override
  String get phoneLabel => 'رقم الهاتف';

  @override
  String get passwordLabel => 'كلمة المرور';

  @override
  String get phoneHint => '0000 000 100 0';

  @override
  String get loginButton => 'تسجيل الدخول';

  @override
  String get registerButton => 'إنشاء حساب';

  @override
  String get noAccount => 'جديد في FixIt؟';

  @override
  String get createAccount => 'إنشاء حساب';

  @override
  String get haveAccount => 'لديك حساب بالفعل؟';

  @override
  String get signIn => 'تسجيل الدخول';

  @override
  String get invalidCredentials => 'رقم الهاتف أو كلمة المرور غير صحيحة';

  @override
  String get phoneTaken => 'رقم الهاتف مسجّل بالفعل';

  @override
  String get noInternet =>
      'لا يوجد اتصال بالإنترنت. تحقق من الاتصال وحاول مرة أخرى.';

  @override
  String get phoneRequired => 'رقم الهاتف مطلوب';

  @override
  String get phoneInvalid => 'أدخل رقم هاتف صحيح (مثال: 01234567890)';

  @override
  String get passwordRequired => 'كلمة المرور مطلوبة';

  @override
  String get passwordTooShort => 'كلمة المرور يجب أن تكون 8 أحرف على الأقل';

  @override
  String get passwordTooLong => 'كلمة المرور يجب ألا تتجاوز 128 حرفًا';

  @override
  String get nameTooShort => 'الاسم يجب أن يكون حرفين على الأقل';

  @override
  String get nameTooLong => 'الاسم يجب ألا يتجاوز 60 حرفًا';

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

  @override
  String get profileTitle => 'الملف الشخصي';

  @override
  String get preferencesSection => 'التفضيلات';

  @override
  String get accountSection => 'الحساب';

  @override
  String get editName => 'تعديل الاسم';

  @override
  String get nameUpdated => 'تم تحديث الاسم بنجاح';

  @override
  String get myAddresses => 'عناويني';

  @override
  String get languageLabel => 'اللغة';

  @override
  String get themeLabel => 'المظهر';

  @override
  String get darkMode => 'داكن';

  @override
  String get lightMode => 'فاتح';

  @override
  String get save => 'حفظ';

  @override
  String get cancel => 'إلغاء';

  @override
  String get addressesTitle => 'عناويني';

  @override
  String get addAddress => 'إضافة عنوان';

  @override
  String get editAddress => 'تعديل العنوان';

  @override
  String get deleteAddress => 'حذف العنوان';

  @override
  String get addressDeleted => 'تم حذف العنوان';

  @override
  String get addressSaved => 'تم حفظ العنوان';

  @override
  String get noAddresses => 'لا توجد عناوين محفوظة بعد';

  @override
  String get noAddressesHint => 'أضف عنوانًا لحجز الإصلاحات بشكل أسرع.';

  @override
  String get addressLabelField => 'الاسم (مثل المنزل، العمل)';

  @override
  String get addressDetailsField => 'تفاصيل العنوان';

  @override
  String get cityLabel => 'المدينة';

  @override
  String get districtLabel => 'المنطقة';

  @override
  String get selectCity => 'اختر المدينة';

  @override
  String get selectDistrict => 'اختر المنطقة';

  @override
  String get deleteAddressConfirm => 'هل تريد حذف هذا العنوان؟';

  @override
  String get required => 'مطلوب';

  @override
  String get addressLabelTooLong => 'الاسم يجب ألا يتجاوز 40 حرفًا';

  @override
  String get addressDetailsTooLong => 'التفاصيل يجب ألا تتجاوز 300 حرف';
}
