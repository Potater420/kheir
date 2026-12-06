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

  @override
  String get currencyEgp => 'ج.م';

  @override
  String get donationTitleAmount => 'تبرعك يصنع فرق';

  @override
  String get donationTitleMethod => 'اختار طريقة الدفع';

  @override
  String get donationTitleReview => 'راجع تبرعك';

  @override
  String get donationTitleGateway => 'بوابة الدفع الآمنة';

  @override
  String get donationTitleSuccess => 'خيرك وصل.. شكرًا ليك';

  @override
  String get donationTitleFailed => 'تعذّر إتمام الدفع';

  @override
  String get donationTitlePending => 'جاري تأكيد الدفع';

  @override
  String get donationStepAmount => 'المبلغ';

  @override
  String get donationStepPayment => 'الدفع';

  @override
  String get donationStepConfirm => 'التأكيد';

  @override
  String donationCaseChip(String category, String code) {
    return '$category • حالة #$code';
  }

  @override
  String donationRemainingOfTarget(String remaining, String target) {
    return 'متبقي $remaining من هدف $target';
  }

  @override
  String get donationHowMuch => 'تحب تساهم بكام؟';

  @override
  String get donationOtherAmount => 'أو اكتب مبلغ تاني';

  @override
  String donationAmountRange(String min, String max) {
    return 'اكتب مبلغ بين $min و$max';
  }

  @override
  String get donationAnonymous => 'تبرع بدون إظهار اسمي';

  @override
  String get donationAnonymousNote => 'هيظهر اسمك في الإيصال الخاص بيك فقط';

  @override
  String get donationMessageLabel => 'رسالة دعم (اختياري)';

  @override
  String get donationAmountNotice =>
      'كل مساهمة بتقربنا من الهدف، مهما كان المبلغ.';

  @override
  String donationContinue(String amount) {
    return 'متابعة • $amount';
  }

  @override
  String get paymentCardTitle => 'بطاقة بنكية';

  @override
  String get paymentCardSubtitle => 'فيزا أو ماستركارد • بوابة دفع خارجية';

  @override
  String get paymentWalletTitle => 'محفظة إلكترونية';

  @override
  String get paymentWalletSubtitle => 'أي محفظة مصرية على رقم موبايلك';

  @override
  String get paymentFawryTitle => 'فوري';

  @override
  String get paymentFawrySubtitle => 'ادفع بالرقم المرجعي خلال 24 ساعة';

  @override
  String get paymentInstapayTitle => 'إنستا باي';

  @override
  String get paymentInstapaySubtitle => 'تحويل لحساب الجمعية ثم مراجعة الإثبات';

  @override
  String get donationSecureNotice =>
      'الدفع آمن ومشفّر. لا نحفظ بيانات البطاقة أبدًا؛ يتم إدخالها على بوابة الدفع فقط.';

  @override
  String get donationReviewButton => 'مراجعة التبرع';

  @override
  String get donationReviewHeading => 'خطوة أخيرة للخير';

  @override
  String get donationReviewSubtitle =>
      'راجع التفاصيل قبل الانتقال لبوابة الدفع الآمنة.';

  @override
  String get donationRowCase => 'الحالة';

  @override
  String get donationRowAmount => 'المبلغ';

  @override
  String get donationRowMethod => 'طريقة الدفع';

  @override
  String get donationRowDonor => 'اسم المتبرع';

  @override
  String donationNoFees(String amount) {
    return '$amount • بدون رسوم إضافية';
  }

  @override
  String get donationAnonymousDonor => 'متبرع مجهول';

  @override
  String donationYourMessage(String message) {
    return 'رسالتك: «$message»';
  }

  @override
  String get donationTermsNotice =>
      'بالاستمرار، توافق على شروط التبرع وسياسة الاسترداد.';

  @override
  String donationConfirmPay(String amount) {
    return 'تأكيد ودفع $amount';
  }

  @override
  String get gatewayExternalNotice => 'صفحة خارجية مشفرة • payments.example.eg';

  @override
  String get gatewaySecurePayment => 'دفع آمن';

  @override
  String get gatewayBeneficiary => 'الجمعية المستفيدة: أهل الخير';

  @override
  String get gatewayAreaTitle => 'مساحة بوابة الدفع';

  @override
  String get gatewayAreaMessage =>
      'سيتم إدخال بيانات البطاقة داخل صفحة مزوّد الدفع المعتمد، وليس داخل تطبيق خير.';

  @override
  String get gatewayContinue => 'متابعة الدفع لدى المزوّد';

  @override
  String get gatewayReturnNote => 'بعد إتمام العملية هترجع تلقائيًا إلى خير';

  @override
  String get gatewayBackWithoutPaying => 'العودة بدون دفع';

  @override
  String donationSuccessHeading(String amount) {
    return '$amount.. وأمل كبير';
  }

  @override
  String get donationSuccessMessage =>
      'تم الدفع وتأكيد استلام الجمعية. هنبلغك بكل جديد لحد وصول الدعم للمستفيد.';

  @override
  String get donationStatusConfirmed => 'مؤكد';

  @override
  String donationReceiptNumber(String number) {
    return 'إيصال #$number';
  }

  @override
  String donationPaidVia(String method) {
    return '$method • بوابة دفع خارجية';
  }

  @override
  String donationDonatedAs(String name) {
    return '$name • تبرع باسمك';
  }

  @override
  String get donationShareReceipt => 'مشاركة الإيصال';

  @override
  String get donationBackHome => 'العودة للرئيسية';

  @override
  String get donationTrack => 'تتبع تبرعي';

  @override
  String get donationFailedHeading => 'التبرع لسه ما تمش';

  @override
  String donationFailedMessage(String amount) {
    return 'البنك رفض العملية. لم يتم خصم $amount. تقدر تجرب تاني أو تختار طريقة دفع مختلفة.';
  }

  @override
  String donationAttempt(String number, String date) {
    return 'محاولة #$number • $date';
  }

  @override
  String get donationStatusFailed => 'فشل الدفع';

  @override
  String get donationChangeMethod => 'تغيير طريقة الدفع';

  @override
  String get donationContactSupport => 'تواصل مع الدعم';

  @override
  String get donationTryAgain => 'حاول مرة تانية';

  @override
  String get donationPendingHeading => 'تبرعك قيد المراجعة';

  @override
  String donationPendingMessage(String amount) {
    return 'استلمنا طلبك بقيمة $amount. بنستنى تأكيد مزوّد الدفع، وهنبعتلك إشعار أول ما يتأكد.';
  }

  @override
  String donationOrder(String number, String date) {
    return 'طلب #$number • $date';
  }

  @override
  String get donationStatusPending => 'قيد الانتظار';

  @override
  String get donationPendingNotice =>
      'ما تعيدش الدفع لنفس الطلب. التأكيد عادة بيتم خلال 15 دقيقة.';

  @override
  String get donationFollowStatus => 'متابعة حالة التبرع';

  @override
  String get profileMyDonations => 'تبرعاتي';

  @override
  String get donationStatusRefunded => 'مسترد';

  @override
  String get historyTitle => 'تبرعاتي.. حكايات خير';

  @override
  String get historyAll => 'كل التبرعات';

  @override
  String get historyFilterStatus => 'الحالة';

  @override
  String get historyFilterTitle => 'تصفية حسب الحالة';

  @override
  String historySummary(String total, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تبرع',
      many: '$count تبرعًا',
      few: '$count تبرعات',
      two: 'تبرعان',
      one: 'تبرع واحد',
      zero: 'لا تبرعات',
    );
    return 'إجمالي مؤكد $total · $_temp0';
  }

  @override
  String get historyEmptyTitle => 'لسه مفيش تبرعات';

  @override
  String get historyEmptyMessage => 'تبرعاتك هتظهر هنا.';

  @override
  String historyItemMeta(String number, String date) {
    return '#$number • $date';
  }

  @override
  String get detailTitle => 'تتبع تبرعك';

  @override
  String get detailJourney => 'رحلة تبرعك';

  @override
  String detailCharityLine(String code) {
    return 'جمعية أهل الخير • حالة #$code';
  }

  @override
  String detailPaidLine(String method, String date) {
    return 'دفع بـ$method • $date';
  }

  @override
  String get detailQuestion => 'عندي سؤال عن التبرع';

  @override
  String get detailDownload => 'تحميل الإيصال';

  @override
  String get detailShare => 'مشاركة';

  @override
  String get timelineCreated => 'تم إنشاء التبرع';

  @override
  String get timelineDone => 'تم الدفع بأمان';

  @override
  String get timelineReceived => 'أكدت الجمعية الاستلام';

  @override
  String get timelineDelivered => 'توصيل الدعم للمستفيد';

  @override
  String get timelineDeliveredNext => 'الخطوة التالية • هنبعتلك إشعار';

  @override
  String get timelineAwaiting => 'في انتظار مزوّد الدفع';

  @override
  String get timelineAwaitingHint => 'هنبعتلك إشعار أول ما يتأكد';

  @override
  String get timelineFailed => 'تم رفض الدفع';

  @override
  String get timelineRefunded => 'تم استرداد المبلغ';

  @override
  String get notificationsTitle => 'إشعارات الخير';

  @override
  String get notificationsMarkAll => 'تحديد الكل كمقروء';

  @override
  String notificationsNewCount(int count) {
    return '$count جديدة';
  }

  @override
  String get notificationsToday => 'النهارده';

  @override
  String get notificationsEarlier => 'قبل كده';

  @override
  String get notificationsEmptyTitle => 'مفيش إشعارات جديدة';

  @override
  String get notificationsEmptyMessage => 'الإشعارات الجديدة هتظهر هنا.';

  @override
  String get notificationsDismiss => 'إخفاء';

  @override
  String get timeNow => 'دلوقتي';

  @override
  String timeMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'منذ $count دقيقة',
      many: 'منذ $count دقيقة',
      few: 'منذ $count دقائق',
      two: 'منذ دقيقتين',
      one: 'منذ دقيقة',
    );
    return '$_temp0';
  }

  @override
  String timeHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'منذ $count ساعة',
      many: 'منذ $count ساعة',
      few: 'منذ $count ساعات',
      two: 'منذ ساعتين',
      one: 'منذ ساعة',
    );
    return '$_temp0';
  }

  @override
  String get pushView => 'عرض';
}
