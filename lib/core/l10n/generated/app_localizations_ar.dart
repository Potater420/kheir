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
  String get homeUrgentTitle => 'احتياج عاجل. أمل حقيقي.';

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

  @override
  String get profileTitle => 'حسابي وأثر الخير';

  @override
  String get profileRoleDonor => 'متبرع';

  @override
  String get profileRoleVolunteer => 'متطوع';

  @override
  String get profileStatDonated => 'ج.م تبرعات';

  @override
  String get profileStatCases => 'حالة';

  @override
  String get profileStatHours => 'ساعة تطوع';

  @override
  String get profileMenuDonationsHint => 'تابع رحلة كل تبرع';

  @override
  String get profileMenuEdit => 'تعديل الملف الشخصي';

  @override
  String get profileMenuEditHint => 'الاسم وبيانات التواصل';

  @override
  String get profileMenuSettings => 'الإعدادات';

  @override
  String get profileMenuSettingsHint => 'اللغة والمظهر والخصوصية';

  @override
  String get profileThanks => 'وجودك معانا بيخلي الخير يكبر. شكرًا ليك.';

  @override
  String get editPhotoTitle => 'صورة تعبّر عنك';

  @override
  String get editPhotoHint => 'تغيير الصورة أو حذفها • اختياري';

  @override
  String get editEmailLocked => 'البريد الإلكتروني ما بيتغيّرش من هنا.';

  @override
  String get editSave => 'حفظ التغييرات';

  @override
  String get editSaved => 'تم حفظ التغييرات';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get settingsAppPrefs => 'تفضيلات التطبيق';

  @override
  String get settingsLanguage => 'اللغة';

  @override
  String get settingsLanguageSystem => 'لغة الجهاز';

  @override
  String get settingsLanguageSheetTitle => 'اختار اللغة';

  @override
  String get settingsTheme => 'المظهر';

  @override
  String get settingsThemeSystem => 'زي الجهاز';

  @override
  String get settingsThemeLight => 'فاتح';

  @override
  String get settingsThemeDark => 'داكن';

  @override
  String get settingsThemeSheetTitle => 'اختار المظهر';

  @override
  String get settingsNotifications => 'تفضيلات الإشعارات';

  @override
  String get settingsNotificationsHint => 'التبرعات والحالات والحالات العاجلة';

  @override
  String get settingsHelpSection => 'الخصوصية والمساعدة';

  @override
  String get settingsAbout => 'عن خير';

  @override
  String get settingsTerms => 'شروط الاستخدام';

  @override
  String get settingsPrivacy => 'سياسة الخصوصية';

  @override
  String get settingsHelp => 'المساعدة والتواصل';

  @override
  String get settingsAccountSection => 'إدارة الحساب';

  @override
  String get settingsDelete => 'حذف الحساب';

  @override
  String settingsVersion(String version) {
    return 'خير • الإصدار $version';
  }

  @override
  String get logoutConfirmTitle => 'تسجيل الخروج؟';

  @override
  String get logoutConfirmMessage =>
      'هتحتاج تسجّل الدخول تاني عشان تستخدم حسابك.';

  @override
  String get logoutStay => 'خليني مسجّل';

  @override
  String get deleteTitle => 'حذف الحساب نهائيًا؟';

  @override
  String get deleteWarning => 'الإجراء ده لا يمكن التراجع عنه بعد التأكيد.';

  @override
  String get deleteBody =>
      'سيُحذف ملفك ونشاطك وطلبات التطوع. سجلات التبرعات المطلوبة قانونيًا ستُحتفظ بها بدون بيانات تعريف غير ضرورية.';

  @override
  String deleteConfirmLabel(String word) {
    return 'للتأكيد، اكتب «$word»';
  }

  @override
  String get deleteConfirmWord => 'حذف';

  @override
  String get deleteConfirmButton => 'تأكيد حذف حسابي';

  @override
  String get deleteKeepButton => 'الاحتفاظ بحسابي';

  @override
  String get notifPrefsNotice =>
      'إشعارات الدفع والأمان الأساسية متاحة دائمًا لحماية حسابك.';

  @override
  String get notifPrefDonations => 'تأكيدات التبرعات';

  @override
  String get notifPrefDonationsHint => 'إتمام الدفع وتأكيد استلام الجمعية';

  @override
  String get notifPrefCaseUpdates => 'تحديثات الحالات';

  @override
  String get notifPrefCaseUpdatesHint => 'حالات ساهمت فيها ووصول الدعم ليها';

  @override
  String get notifPrefUrgent => 'حالات عاجلة جديدة';

  @override
  String get notifPrefUrgentHint => 'ترشيحات حسب اهتماماتك';

  @override
  String get notifPrefVolunteering => 'فرص ومشاركات التطوع';

  @override
  String get notifPrefVolunteeringHint => 'قبول الطلب ومواعيد الفعاليات';

  @override
  String get notifPrefEmail => 'رسائل البريد الإلكتروني';

  @override
  String get notifPrefEmailHint => 'ملخص شهري لأثر مساهماتك';

  @override
  String get notifPrefsSave => 'حفظ التفضيلات';

  @override
  String get notifPrefsSaved => 'تم حفظ التفضيلات';

  @override
  String get aboutDescription =>
      'خير بيربط بين اللي عايز يعمل خير وحالات موثقة وفرص تطوع في مصر.';

  @override
  String get aboutCharityLine => 'بالشراكة مع جمعية أهل الخير';

  @override
  String get termsTitle1 => 'استخدام التطبيق';

  @override
  String get termsBody1 =>
      'خير بيخليك تتبرع لحالات موثقة وتشارك في فرص التطوع. من فضلك استخدمه بأمانة وبشكل قانوني.';

  @override
  String get termsTitle2 => 'التبرعات والاسترداد';

  @override
  String get termsBody2 =>
      'التبرعات بتروح للجمعية المسؤولة عن الحالة. التبرع اللي بيفشل أو بيتسترد بيرجع بنفس طريقة الدفع.';

  @override
  String get termsTitle3 => 'حسابك';

  @override
  String get termsBody3 =>
      'إنت مسؤول عن حماية كلمة المرور. تقدر تحذف حسابك في أي وقت من الإعدادات.';

  @override
  String get privacyTitle1 => 'البيانات اللي بنجمعها';

  @override
  String get privacyBody1 =>
      'اسمك وبريدك ورقم هاتفك ونشاط تبرعاتك وتطوعك، عشان نشغّل حسابك ونبعتلك الإيصالات.';

  @override
  String get privacyTitle2 => 'إزاي بنستخدمها';

  @override
  String get privacyBody2 =>
      'عشان نعالج التبرعات ونأكدها مع الجمعية ونبعتلك الإشعارات اللي إنت بتختارها. عمرنا ما بنحفظ بيانات البطاقة.';

  @override
  String get privacyTitle3 => 'اختياراتك';

  @override
  String get privacyBody3 =>
      'تقدر تغيّر بياناتك وتختار الإشعارات اللي توصلك وتحذف حسابك من الإعدادات.';

  @override
  String get helpFaqTitle => 'أسئلة بتتكرر';

  @override
  String get helpQuestion1 => 'إزاي أتابع تبرعي؟';

  @override
  String get helpAnswer1 =>
      'افتح حسابي، ثم تبرعاتي، واضغط على أي تبرع عشان تشوف كل خطوة في رحلته.';

  @override
  String get helpQuestion2 => 'الدفع اتخصم ولسه معلق';

  @override
  String get helpAnswer2 =>
      'استنى لحد 15 دقيقة، وبعدها تواصل مع الدعم برقم التبرع.';

  @override
  String get helpQuestion3 => 'أقدر أتبرع بدون إظهار اسمي؟';

  @override
  String get helpAnswer3 => 'أيوه. فعّل «تبرع بدون إظهار اسمي» في شاشة المبلغ.';

  @override
  String get helpContactEmail => 'help@kheir.example • بريد تجريبي';

  @override
  String get helpContactHours => 'بنرد خلال يوم عمل • السبت–الخميس، 9 ص–5 م';

  @override
  String get forgotHeading => 'هنرجعك لحسابك';

  @override
  String get forgotSubtitle =>
      'اكتب بريدك الإلكتروني المسجّل، وهنبعتلك رمز استعادة آمن.';

  @override
  String get forgotNotice => 'لو البريد مسجّل، هيوصلك رمز خلال دقيقة.';

  @override
  String get forgotBackToLogin => 'العودة لتسجيل الدخول';

  @override
  String get forgotSend => 'إرسال رمز الاستعادة';

  @override
  String get resetTitle => 'كلمة مرور جديدة';

  @override
  String get resetHeading => 'أمان جديد لحسابك';

  @override
  String get resetSubtitle => 'اختار كلمة مرور قوية ومختلفة عن القديمة.';

  @override
  String get resetNewPasswordLabel => 'كلمة المرور الجديدة';

  @override
  String get resetConfirmLabel => 'تأكيد كلمة المرور الجديدة';

  @override
  String get resetPasswordStrong => 'قوية ✓ • 8 أحرف، حرف كبير، رقم ورمز';

  @override
  String get resetNotice =>
      'بعد الحفظ، هنطلب منك تسجيل الدخول من جديد على كل الأجهزة.';

  @override
  String get resetSave => 'حفظ كلمة المرور';

  @override
  String get resetSuccess =>
      'تم تغيير كلمة المرور. سجّل الدخول بكلمة المرور الجديدة.';

  @override
  String get assistantTitle => 'مساعد خير';

  @override
  String get assistantSubtitle => 'مدعوم بالذكاء الاصطناعي • معاك في الخير';

  @override
  String get assistantSender => 'مساعد خير';

  @override
  String get assistantWelcomeHeading => 'أنا معاك في كل خطوة خير';

  @override
  String get assistantWelcomeSubtitle =>
      'اسألني عن تبرعاتك، أو خليني أساعدك تلاقي حالة مناسبة.';

  @override
  String get assistantInputHint => 'اكتب سؤالك هنا...';

  @override
  String get assistantThinking => 'بدوّر لك على أنسب إجابة…';

  @override
  String get assistantPromptDonation => 'تبرعي وصل فين؟';

  @override
  String get assistantPromptRecommend => 'رشحلي حالة أتبرع لها';

  @override
  String get assistantPromptUrgent => 'وريني الحالات العاجلة';

  @override
  String get assistantPromptHealth => 'ابحث عن حالات دعم صحي';

  @override
  String get assistantContactSupport => 'تواصل مع فريق الدعم';

  @override
  String get assistantCanHelpWith => 'أقدر أساعدك في:';

  @override
  String assistantGreeting(String name) {
    return 'أهلًا يا $name! أقدر أساعدك في إيه النهارده؟';
  }

  @override
  String get assistantNoDonations =>
      'لسه ما عملتش أي تبرع. أقدر أرشحلك حالة تبدأ بيها.';

  @override
  String assistantDonationConfirmed(
    String name,
    String amount,
    String caseTitle,
  ) {
    return 'أهلًا يا $name! تبرعك بـ$amount لحالة $caseTitle اتأكد استلامه في الجمعية. دي آخر التفاصيل:';
  }

  @override
  String assistantDonationPending(String amount, String caseTitle) {
    return 'تبرعك بـ$amount لحالة $caseTitle لسه في انتظار تأكيد مزوّد الدفع. دي التفاصيل:';
  }

  @override
  String assistantDonationFailed(String amount, String caseTitle) {
    return 'تبرعك بـ$amount لحالة $caseTitle ما تمش ولم يتم خصم أي مبلغ. دي التفاصيل:';
  }

  @override
  String assistantDonationRefunded(String amount, String caseTitle) {
    return 'تبرعك بـ$amount لحالة $caseTitle اتسترد. دي التفاصيل:';
  }

  @override
  String assistantRecommend(String caseTitle, String remaining) {
    return 'رشحتلك الحالة دي: $caseTitle. لسه محتاجة $remaining عشان تكتمل.';
  }

  @override
  String get assistantUrgentIntro =>
      'دي الحالات العاجلة اللي محتاجة دعم دلوقتي:';

  @override
  String get assistantHealthIntro => 'دي حالات دعم صحي ممكن تهمك:';

  @override
  String get assistantNoCases => 'ملقيتش حالة مناسبة دلوقتي.';

  @override
  String assistantConfirmIntro(String amount, String caseTitle) {
    return 'أقدر أبدأ تبرع بقيمة $amount لحالة $caseTitle. راجعه الأول وبعدها كمّل للدفع.';
  }

  @override
  String get assistantVolunteerSoon =>
      'التطوع لسه مش متاح في التطبيق. دلوقتي أقدر أساعدك في التبرعات والحالات.';

  @override
  String get assistantMedical =>
      'مقدرش أساعدك في ده. أنا مش بديل للطبيب، ومش بقدّم تشخيص أو نصيحة طبية. الأفضل تراجع طبيب متخصص.';

  @override
  String get assistantMedicalSafety =>
      'لو في حالة طبية طارئة اتصل بالإسعاف 123.';

  @override
  String get assistantUnknown =>
      'أقدر أساعدك في التبرعات والحالات وحسابك في خير بس. جرّب واحد من دول:';

  @override
  String get assistantError => 'حصلت مشكلة. جرّب تاني.';

  @override
  String assistantCardHeadline(String amount, String status) {
    return '$amount • $status';
  }

  @override
  String get assistantNextStep => 'الخطوة الجاية: توصيل الدعم للمستفيد';

  @override
  String get assistantViewJourney => 'عرض رحلة التبرع';

  @override
  String get assistantSource => 'المصدر: سجل تبرعاتك • آخر تحديث دلوقتي';

  @override
  String get assistantCaseDetails => 'تفاصيل الحالة والتبرع';

  @override
  String get assistantSuggestionNote => 'الترشيح اقتراح، والاختيار دايمًا ليك.';

  @override
  String get assistantReviewConfirm => 'راجع وأكّد';

  @override
  String get assistantConfirmTitle => 'هل تريد تأكيد هذه العملية؟';

  @override
  String assistantConfirmDonation(String amount) {
    return 'تبرع بقيمة $amount';
  }

  @override
  String assistantConfirmDonor(String name) {
    return 'باسم $name • عبر بوابة دفع خارجية';
  }

  @override
  String get assistantConfirmNote =>
      'سنفتح مراجعة التبرع ثم بوابة الدفع. لن يتم خصم أي مبلغ قبل إتمام الدفع بنفسك.';

  @override
  String get assistantConfirmContinue => 'تأكيد ومتابعة للدفع';

  @override
  String get assistantCancel => 'إلغاء';

  @override
  String get assistantLimitHeading => 'دقيقة ونكمل مع بعض';

  @override
  String assistantLimitMessage(String time) {
    return 'وصلت للحد المؤقت للرسائل. جرّب تاني بعد $time. محادثتك محفوظة ومفيش عملية دفع اتنفذت.';
  }

  @override
  String assistantLimitButton(String time) {
    return 'إرسال متاح بعد $time';
  }

  @override
  String get assistantLimitBrowse => 'تصفح الحالات بنفسك';

  @override
  String get assistantLimitNote => 'تقدر تتابع تبرعاتك من حسابك في أي وقت.';

  @override
  String get assistantHistoryTitle => 'محادثاتي مع خير';

  @override
  String get assistantHistorySearch => 'ابحث في محادثاتي...';

  @override
  String assistantHistoryMeta(String time, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count رسالة',
      many: '$count رسالة',
      few: '$count رسائل',
      two: 'رسالتان',
      one: 'رسالة واحدة',
    );
    return '$time • $_temp0';
  }

  @override
  String get assistantHistoryEmpty => 'لسه مفيش محادثات';

  @override
  String get assistantClearCurrent => 'مسح المحادثة الحالية';

  @override
  String get assistantNewChat => 'محادثة جديدة';

  @override
  String get assistantClearTitle => 'مسح المحادثة دي؟';

  @override
  String get assistantClearMessage =>
      'الرسائل هتتمسح من الموبايل ده. تبرعاتك وحسابك مش هيتأثروا.';

  @override
  String get assistantClearConfirm => 'مسح';

  @override
  String get assistantCurrentTag => 'الحالية';

  @override
  String get assistantYesterday => 'امبارح';

  @override
  String get assistantThisWeek => 'الأسبوع ده';

  @override
  String get assistantRename => 'إعادة تسمية';

  @override
  String get assistantRenameTitle => 'إعادة تسمية المحادثة';

  @override
  String get assistantRenameHint => 'اسم المحادثة';

  @override
  String get assistantSave => 'حفظ';

  @override
  String get assistantDelete => 'حذف';

  @override
  String get assistantChatDeleted => 'تم حذف المحادثة';

  @override
  String get assistantUndo => 'تراجع';

  @override
  String get assistantDeleteAll => 'حذف كل المحادثات';

  @override
  String get assistantDeleteAllTitle => 'حذف كل المحادثات؟';

  @override
  String get assistantDeleteAllMessage =>
      'كل المحادثات هتتمسح من الموبايل ده. تبرعاتك وحسابك مش هيتأثروا.';

  @override
  String get assistantHistoryEmptyMessage => 'محادثاتك مع المساعد هتظهر هنا.';

  @override
  String get assistantStartChat => 'ابدأ محادثة';

  @override
  String assistantTopicDonation(String id) {
    return 'تبرع $id';
  }

  @override
  String get assistantTopicRecommend => 'ترشيح حالة';

  @override
  String get assistantTopicUrgent => 'حالات عاجلة';

  @override
  String get assistantTopicHealth => 'حالات صحية';

  @override
  String assistantTopicDonate(String amount) {
    return 'تبرع بقيمة $amount';
  }

  @override
  String get assistantTopicVolunteer => 'التطوع';

  @override
  String get assistantTopicMedical => 'سؤال صحي';

  @override
  String get settingsDiagnostics => 'التشخيص';

  @override
  String get settingsDeveloperUnlocked => 'تم تفعيل أدوات المطوّر';

  @override
  String settingsDeveloperTaps(int count) {
    return 'باقي $count ضغطات لتفعيل أدوات المطوّر';
  }

  @override
  String get stateErrorTitle => 'حصلت مشكلة بسيطة';

  @override
  String get stateOfflineTitle => 'مفيش اتصال بالإنترنت';

  @override
  String stateHelpCode(String code) {
    return 'رمز المساعدة: $code • حاول بعد لحظات';
  }

  @override
  String get casesClearFilters => 'مسح الفلاتر';

  @override
  String get historyBrowseCases => 'تصفح الحالات';

  @override
  String get offlineBanner =>
      'إنت مش متصل بالإنترنت. ممكن حاجات ما تشتغلش لحد ما ترجع.';

  @override
  String get updateTitle => 'حدّث خير عشان تكمل';

  @override
  String get updateMessage =>
      'النسخة دي مش مدعومة. حدّث التطبيق عشان تفضل تبرعاتك وحسابك آمنين.';

  @override
  String get updateButton => 'حدّث دلوقتي';

  @override
  String updateVersion(String current, String minimum) {
    return 'نسختك $current • المطلوبة $minimum';
  }

  @override
  String get sessionExpiredHeading => 'انتهت جلستك';

  @override
  String get sessionExpiredMessage =>
      'لأمانك، سجّل الدخول تاني. ما ضاعش حاجة: بياناتك وتبرعاتك محفوظة.';

  @override
  String get sessionExpiredButton => 'سجّل الدخول تاني';

  @override
  String get filtersButton => 'فلاتر';

  @override
  String get filtersCasesTitle => 'فلترة الحالات';

  @override
  String get filtersCategory => 'الفئة';

  @override
  String get filtersPriority => 'الأولوية';

  @override
  String get filtersAllCases => 'كل الحالات';

  @override
  String get filtersUrgentOnly => 'عاجلة فقط';

  @override
  String get filtersFunding => 'حالة التمويل';

  @override
  String get filtersActive => 'نشطة';

  @override
  String get filtersMaxRemaining => 'المبلغ المتبقي حتى';

  @override
  String get filtersAnyAmount => 'أي مبلغ';

  @override
  String get filtersShowResults => 'عرض النتائج';

  @override
  String filtersShowCases(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'عرض $count حالة',
      many: 'عرض $count حالة',
      few: 'عرض $count حالات',
      two: 'عرض حالتين',
      one: 'عرض حالة واحدة',
      zero: 'مفيش حالات مطابقة',
    );
    return '$_temp0';
  }

  @override
  String get filtersDonationsTitle => 'فلترة التبرعات';

  @override
  String get filtersDonationStatus => 'حالة التبرع';

  @override
  String get filtersFromDate => 'من تاريخ';

  @override
  String get filtersToDate => 'إلى تاريخ';

  @override
  String get filtersSelectDate => 'اختار تاريخ';

  @override
  String filtersShowDonations(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'عرض $count تبرع',
      many: 'عرض $count تبرعًا',
      few: 'عرض $count تبرعات',
      two: 'عرض تبرعين',
      one: 'عرض تبرع واحد',
      zero: 'مفيش تبرعات مطابقة',
    );
    return '$_temp0';
  }

  @override
  String get caseDonateLabel => 'ساهم في إكمال الحالة';

  @override
  String caseDonateCaption(String remaining) {
    return 'لسه محتاجة $remaining';
  }

  @override
  String get caseStoryTitle => 'على لسان صاحب الحالة';

  @override
  String get guestBrowse => 'تصفح بدون حساب';

  @override
  String get guestGateTitle => 'سجّل الدخول عشان تكمل';

  @override
  String get guestGateMessage =>
      'اعمل حساب مجاني أو سجّل دخولك عشان تتبرع. تصفح الحالات مش محتاج حساب.';

  @override
  String get guestNotNow => 'مش دلوقتي';

  @override
  String get guestCardTitle => 'كن جزءًا من الحكاية';

  @override
  String get guestCardMessage =>
      'اعمل حساب عشان تتبرع وتتابع كل تبرع وتشوف أثرك.';

  @override
  String get guestProfileTitle => 'انضم لخير';

  @override
  String get homeGreetingGuest => 'أهلًا بيك في خير';

  @override
  String get assistantGuestDonation =>
      'عشان تشوف تبرعاتك لازم تسجّل الدخول الأول. لسه أقدر أساعدك تلاقي حالة.';

  @override
  String get assistantSignIn => 'سجّل الدخول أو اعمل حساب';

  @override
  String get onboardingWelcome => 'أهلًا بيك في خير';

  @override
  String get onboardingSkip => 'تخطي';

  @override
  String get onboardingNext => 'التالي';

  @override
  String get onboardingCaption1 => 'حالة موثّقة.. وأمل جديد';

  @override
  String get onboardingTitle1 => 'الخير أقرب مما تتخيل';

  @override
  String get onboardingBody1 =>
      'حالات موثّقة من جمعيات موثوقة. اختار القضية اللي قريبة من قلبك وابدأ حكاية خير.';

  @override
  String get onboardingCaption2 => 'خيرك في أيد أمينة';

  @override
  String get onboardingTitle2 => 'تبرع بأمان.. واطمئن';

  @override
  String get onboardingBody2 =>
      'طرق دفع آمنة وتفاصيل واضحة لكل حالة. بيانات بطاقتك لا تُحفظ عندنا أبدًا.';

  @override
  String get onboardingCaption3 => 'كل تبرع.. حكاية بتكمل';

  @override
  String get onboardingTitle3 => 'شوف أثر كل مساهمة';

  @override
  String get onboardingBody3 =>
      'من أول تبرع لحد وصول الدعم، تابع كل خطوة واعرف إزاي فرّقت في حياة إنسان.';

  @override
  String get guestSignUp => 'إنشاء حساب';

  @override
  String get thanksTitle => 'رسائل الشكر';

  @override
  String get thanksProfileHint => 'رسائل من اللي ساعدتهم';

  @override
  String get thanksEmptyTitle => 'لسه مفيش رسائل شكر';

  @override
  String get thanksEmptyMessage =>
      'لما حد ساعدته يبعتلك شكر، رسالته هتظهر هنا.';

  @override
  String get thanksNotFound => 'الرسالة دي مش متاحة';

  @override
  String thanksHomeTitle(String name) {
    return '$name بعتلك رسالة شكر';
  }

  @override
  String get thanksRoleBeneficiary => 'صاحب الحالة';

  @override
  String get thanksRoleFamily => 'من الأسرة';

  @override
  String get thanksRoleCharity => 'فريق الجمعية';

  @override
  String get thanksAboutCase => 'عن الحالة';

  @override
  String get thanksViewCase => 'عرض الحالة';

  @override
  String get thanksViewDonation => 'عرض تبرعك';

  @override
  String get thanksFooter => 'شكرًا لأنك جزء من الحكاية.';
}
