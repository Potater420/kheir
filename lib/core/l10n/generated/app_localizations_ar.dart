// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'خير';

  @override
  String get appTagline => 'كلنا لبعض';

  @override
  String get splashFooter => 'منصة التبرع والتطوع الذكية';

  @override
  String get loginTitle => 'رجوعك خير';

  @override
  String get loginHeading => 'خيرك بيكمل معانا';

  @override
  String get loginSubtitle =>
      'ادخل حسابك وتابع تبرعاتك وفرص الخير القريبة منك.';

  @override
  String get loginButton => 'تسجيل الدخول';

  @override
  String get forgotPassword => 'نسيت كلمة المرور؟';

  @override
  String get privacyNotice => 'بياناتك مشفرة ومحمية. خصوصيتك أولوية.';

  @override
  String get noAccountPrompt => 'لسه جديد؟';

  @override
  String get createAccountAction => 'إنشاء حساب';

  @override
  String get registerTitle => 'حساب جديد.. وأثر جديد';

  @override
  String get registerSubtitle => 'خطوة بسيطة تجمعنا على الخير';

  @override
  String get registerButton => 'إنشاء حساب';

  @override
  String get passwordRequirements => '8 أحرف على الأقل، حرف كبير ورقم ورمز';

  @override
  String get termsConsent => 'أوافق على شروط الاستخدام وسياسة الخصوصية';

  @override
  String get haveAccountPrompt => 'عندك حساب؟';

  @override
  String get loginAction => 'تسجيل الدخول';

  @override
  String get fullNameLabel => 'الاسم بالكامل';

  @override
  String get emailLabel => 'البريد الإلكتروني';

  @override
  String get passwordLabel => 'كلمة المرور';

  @override
  String get confirmPasswordLabel => 'تأكيد كلمة المرور';

  @override
  String get validationEmailRequired => 'اكتب بريدك الإلكتروني';

  @override
  String get validationEmailInvalid => 'اكتب بريد إلكتروني صحيح';

  @override
  String get validationPasswordRequired => 'اكتب كلمة المرور';

  @override
  String get validationPasswordWeak =>
      'كلمة المرور لازم تكون 8 أحرف على الأقل وفيها حرف كبير ورقم ورمز';

  @override
  String get validationNameRequired => 'اكتب اسمك بالكامل';

  @override
  String get validationPasswordMismatch => 'كلمتا المرور غير متطابقتين';

  @override
  String get validationTermsRequired => 'لازم توافق على الشروط عشان تكمل';

  @override
  String get errorInvalidCredentials =>
      'البريد الإلكتروني أو كلمة المرور غير صحيحة.';

  @override
  String get errorEmailInUse => 'هذا البريد الإلكتروني مسجل بالفعل.';

  @override
  String get errorNetwork =>
      'لا يوجد اتصال بالإنترنت. تأكد من الشبكة وحاول تاني.';

  @override
  String get errorUnknown => 'حصلت مشكلة. حاول مرة تانية.';

  @override
  String get showPassword => 'إظهار كلمة المرور';

  @override
  String get hidePassword => 'إخفاء كلمة المرور';

  @override
  String get homePlaceholderTitle => 'تم تسجيل دخولك بنجاح';

  @override
  String get homePlaceholderMessage => 'الشاشة الرئيسية جاية في مرحلة لاحقة.';

  @override
  String get logoutButton => 'تسجيل الخروج';

  @override
  String get phoneLabel => 'رقم الهاتف';

  @override
  String get validationPhoneInvalid => 'اكتب رقم هاتف صحيح.';

  @override
  String get identifierLabel => 'البريد الإلكتروني أو رقم الهاتف';

  @override
  String get validationIdentifierRequired =>
      'اكتب بريدك الإلكتروني أو رقم هاتفك';

  @override
  String get validationIdentifierInvalid =>
      'اكتب بريد إلكتروني أو رقم هاتف صحيح';

  @override
  String get validationPasswordTooShort =>
      'كلمة المرور لازم تكون 8 أحرف على الأقل';

  @override
  String get errorSessionExpired => 'انتهت جلستك. سجّل الدخول مرة تانية.';

  @override
  String get errorForbidden => 'مش مسموح لك تعمل ده.';

  @override
  String get errorTooManyRequests => 'محاولات كتير. حاول مرة تانية بعد شوية.';

  @override
  String get errorServer => 'حصلت مشكلة في السيرفر. حاول بعد شوية.';

  @override
  String get verifyTitle => 'تأكيد البريد الإلكتروني';

  @override
  String get verifyHeading => 'بعتنالك رمز التحقق';

  @override
  String verifyInstruction(int count, String email) {
    return 'اكتب الرمز المكوّن من $count أرقام المرسل إلى $email';
  }

  @override
  String verifyResendIn(String time) {
    return 'إعادة إرسال الرمز خلال $time';
  }

  @override
  String get verifyResend => 'إعادة إرسال الرمز';

  @override
  String get verifyChangeEmail => 'تغيير البريد الإلكتروني';

  @override
  String get verifySecurityNotice =>
      'ما تشاركش رمز التحقق مع أي شخص، حتى لو قال إنه من خير.';

  @override
  String get verifyConfirm => 'تأكيد ومتابعة';

  @override
  String get verifyIncomplete => 'اكتب الرمز كامل';

  @override
  String get navHome => 'الرئيسية';

  @override
  String get navCases => 'الحالات';

  @override
  String get navAssistant => 'المساعد';

  @override
  String get navVolunteer => 'تطوع';

  @override
  String get navProfile => 'حسابي';

  @override
  String get comingSoonTitle => 'قريبًا';

  @override
  String get comingSoonMessage => 'الجزء ده لسه بنشتغل عليه.';

  @override
  String get commonRetry => 'حاول تاني';

  @override
  String amountEgp(String amount) {
    return '$amount ج.م';
  }

  @override
  String homeGreeting(String name) {
    return 'أهلاً يا $name';
  }

  @override
  String get homeImpactTitle => 'خيرك لحد دلوقتي';

  @override
  String homeImpactDetail(int cases, int hours) {
    return '$cases حالة · $hours ساعة تطوع';
  }

  @override
  String get homeAssistantPrompt => 'اسأل: فين تبرعي؟';

  @override
  String get homeUrgentTitle => 'حالات محتاجة دعمك دلوقتي';

  @override
  String get categoryAll => 'الكل';

  @override
  String get categoryHealth => 'صحة';

  @override
  String get categoryEducation => 'تعليم';

  @override
  String get categoryFood => 'غذاء';

  @override
  String get categoryHousing => 'سكن';

  @override
  String get statusUrgent => 'عاجلة';

  @override
  String get statusCompleted => 'مكتملة';

  @override
  String get statusClosed => 'مغلقة';

  @override
  String get casesTitle => 'حالات تستاهل فرصة';

  @override
  String get casesSearchHint => 'ابحث باسم الحالة أو المدينة...';

  @override
  String casesVerifiedCount(int count) {
    return '$count حالة موثقة';
  }

  @override
  String get casesSortUrgent => 'الأكثر إلحاحًا أولًا';

  @override
  String get casesEmptyTitle => 'مفيش حالات مطابقة';

  @override
  String get casesEmptyMessage => 'جرّب بحث أو فئة تانية.';

  @override
  String get caseDetailTitle => 'تفاصيل الحالة';

  @override
  String get caseVerifiedBadge => 'موثّقة من خير';

  @override
  String caseRaisedOfTarget(String raised, String target) {
    return '$raised من $target';
  }

  @override
  String caseRemainingFunded(String remaining, int percent) {
    return 'متبقي $remaining · اكتمل $percent٪';
  }

  @override
  String get caseUpdatesTitle => 'آخر التحديثات';

  @override
  String caseDonateNow(String amount) {
    return 'تبرع الآن • متبقي $amount';
  }

  @override
  String get caseCompletedNote => 'الحالة اكتمل تمويلها. شكرًا ليك!';

  @override
  String get caseClosedNote => 'الحالة دي اتقفلت.';
}
