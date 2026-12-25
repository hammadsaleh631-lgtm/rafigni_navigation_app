// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'رفيقني';

  @override
  String get whereToNext => 'إلى أين وجهتك القادمة،\nأحمد؟';

  @override
  String get discoverTravel =>
      'اكتشف رحلات سلسة عبر الجزائر مع رحلات مشتركة وراحة متميزة.';

  @override
  String get searchRides => 'البحث عن رحلات';

  @override
  String get confirmBooking => 'تأكيد الحجز';

  @override
  String get offerRide => 'عرض رحلة';

  @override
  String get activeRoutes => 'المسارات النشطة بالقرب منك';

  @override
  String get trendingDestinations => 'الوجهات الرائجة';

  @override
  String get tripInformation => 'معلومات الرحلة';

  @override
  String get selectSeats => 'اختر المقاعد';

  @override
  String get totalPrice => 'السعر الإجمالي';

  @override
  String get typeMessage => 'اكتب رسالتك...';

  @override
  String get bookingRequestSent => 'تم إرسال طلب الحجز!';

  @override
  String get rideCreatedSuccess => 'تم إنشاء الرحلة بنجاح!';

  @override
  String get inboxTitle => 'الرسائل';

  @override
  String get inboxSubtitle => 'رسائل السائقين والركاب.';

  @override
  String get noMessages => 'لا توجد رسائل';

  @override
  String get contactDriverHint => 'عند التواصل مع السائق، ستظهر الرسائل هنا.';

  @override
  String get scrollToStart => 'اسحب للبدء';

  @override
  String get activeRoutesNearYou => 'طرق نشطة بالقرب منك';

  @override
  String get realTimeAvailability => 'توافر الرحلات في الوقت الحقيقي.';

  @override
  String get viewFullMap => 'عرض الخريطة كاملة';

  @override
  String get activeHub => 'مركز نشط';

  @override
  String get frequentConnections => 'الاتصالات الأكثر تكرارًا هذا الأسبوع.';

  @override
  String get noRidesFound => 'لم يتم العثور على رحلات نشطة.';

  @override
  String get profileVerifiedMember => 'عضو موثق';

  @override
  String get profileTraveler => 'مسافر';

  @override
  String get profileTotalRides => 'إجمالي الرحلات';

  @override
  String get profileRating => 'التقييم';

  @override
  String get profileKmTraveled => 'كم مقطوعة';

  @override
  String get profileAccount => 'الحساب';

  @override
  String get profileEditProfile => 'تعديل الملف الشخصي';

  @override
  String get profileEditProfileSubtitle => 'الاسم، الصورة، رقم الهاتف';

  @override
  String get profileVerification => 'التوثيق';

  @override
  String get profileVerificationSubtitle => 'الهوية ورخصة القيادة';

  @override
  String get profilePaymentMethods => 'طرق الدفع';

  @override
  String get profilePaymentMethodsSubtitle => 'البطاقات والمحافظ الإلكترونية';

  @override
  String get profileNotifications => 'التنبيهات';

  @override
  String get profileNotificationsSubtitle => 'تنبيهات التطبيق، SMS، إيميل';

  @override
  String get profileLanguage => 'اللغة';

  @override
  String get profileHelpSupport => 'المساعدة والدعم';

  @override
  String get profileSession => 'الجلسة';

  @override
  String get profileLogOut => 'تسجيل الخروج';

  @override
  String get profileLogOutConfirmTitle => 'تسجيل الخروج';

  @override
  String get profileLogOutConfirmMessage =>
      'هل أنت متأكد أنك تريد تسجيل الخروج؟';

  @override
  String get profileCancel => 'إلغاء';

  @override
  String get myRidesTitle => 'رحلاتي';

  @override
  String get myRidesSubtitle => 'تتبع وإدارة سجل رحلاتك.';

  @override
  String get filterAll => 'الكل';

  @override
  String get filterUpcoming => 'القادمة';

  @override
  String get filterCompleted => 'المكتملة';

  @override
  String get filterCancelled => 'الملغاة';

  @override
  String noRidesFilterMessage(Object filter) {
    return 'الرحلات التي تطابق \"$filter\" ستظهر هنا.';
  }
}
