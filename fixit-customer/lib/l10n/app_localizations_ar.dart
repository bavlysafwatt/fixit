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

  @override
  String get newJob => 'طلب جديد';

  @override
  String get categoryLabel => 'الفئة';

  @override
  String get selectCategory => 'اختر الفئة';

  @override
  String get locationSection => 'الموقع';

  @override
  String get jobDetailsSection => 'تفاصيل الطلب';

  @override
  String get descriptionLabel => 'صف المشكلة';

  @override
  String get chooseDateTime => 'اختر التاريخ والوقت';

  @override
  String get clear => 'مسح';

  @override
  String get photosLabel => 'الصور';

  @override
  String get addPhoto => 'إضافة صورة';

  @override
  String get jobCreated => 'تم إنشاء الطلب';

  @override
  String get jobCreatedPhotosFailed => 'تم إنشاء الطلب لكن فشل رفع بعض الصور';

  @override
  String get photoTooLarge => 'كل صورة يجب ألا تتجاوز 5 ميجابايت';

  @override
  String get maxPhotosReached => 'يمكنك إضافة 5 صور كحد أقصى';

  @override
  String get savedAddressesLabel => 'العناوين المحفوظة';

  @override
  String get descriptionTooShort => 'الوصف يجب أن يكون 10 أحرف على الأقل';

  @override
  String get descriptionTooLong => 'الوصف يجب ألا يتجاوز 2000 حرف';

  @override
  String get preferredTimeFuture => 'الوقت المفضل يجب أن يكون في المستقبل';

  @override
  String get createJobButton => 'إنشاء الطلب';

  @override
  String get jobDetailsTitle => 'تفاصيل الطلب';

  @override
  String get editJob => 'تعديل الطلب';

  @override
  String get cancelJob => 'إلغاء الطلب';

  @override
  String get cancelJobConfirm => 'هل أنت متأكد من إلغاء هذا الطلب؟';

  @override
  String get jobCancelled => 'تم إلغاء الطلب';

  @override
  String get jobUpdated => 'تم تحديث الطلب';

  @override
  String get reviewJob => 'تقييم الطلب';

  @override
  String get reviewSubmitted => 'شكرًا على تقييمك';

  @override
  String get reviewCommentLabel => 'تعليق (اختياري)';

  @override
  String get submitReview => 'إرسال التقييم';

  @override
  String get noJobs => 'لا توجد طلبات بعد';

  @override
  String get noJobsHint => 'أنشئ أول طلب إصلاح.';

  @override
  String get allJobs => 'الكل';

  @override
  String get statusPending => 'قيد الانتظار';

  @override
  String get statusAccepted => 'تم القبول';

  @override
  String get statusOnTheWay => 'في الطريق';

  @override
  String get statusInProgress => 'جاري العمل';

  @override
  String get statusCompleted => 'مكتمل';

  @override
  String get statusCancelled => 'ملغي';

  @override
  String get timelineTitle => 'سجل الحالة';

  @override
  String get technicianLabel => 'الفني';

  @override
  String get noRatings => 'لا توجد تقييمات بعد';

  @override
  String get preferredTimeLabel => 'الوقت المفضل (اختياري)';

  @override
  String get welcomeBack => 'مرحبًا بعودتك';

  @override
  String get homeSubtitle => 'ما الذي يحتاج إصلاحًا اليوم؟';

  @override
  String get chatTitle => 'المحادثة';

  @override
  String get chatClosed => 'هذه المحادثة مغلقة';

  @override
  String get messageHint => 'اكتب رسالة';

  @override
  String get noMessages => 'لا توجد رسائل بعد';

  @override
  String get newMessage => 'رسالة جديدة';

  @override
  String get showPassword => 'إظهار كلمة المرور';

  @override
  String get hidePassword => 'إخفاء كلمة المرور';

  @override
  String get send => 'إرسال';
}
