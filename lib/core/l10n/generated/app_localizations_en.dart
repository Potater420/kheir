// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Kheir';

  @override
  String get appTagline => 'Together for each other';

  @override
  String get splashFooter => 'Smart donation and volunteering platform';

  @override
  String get loginTitle => 'Welcome back';

  @override
  String get loginHeading => 'Your good continues with us';

  @override
  String get loginSubtitle =>
      'Sign in to follow your donations and nearby ways to help.';

  @override
  String get loginButton => 'Log in';

  @override
  String get forgotPassword => 'Forgot your password?';

  @override
  String get privacyNotice =>
      'Your data is encrypted and protected. Your privacy comes first.';

  @override
  String get noAccountPrompt => 'New here?';

  @override
  String get createAccountAction => 'Create an account';

  @override
  String get registerTitle => 'New account, new impact';

  @override
  String get registerSubtitle => 'One simple step brings us together for good';

  @override
  String get registerButton => 'Create account';

  @override
  String get passwordRequirements =>
      'At least 8 characters, an uppercase letter, a number and a symbol';

  @override
  String get termsConsent => 'I agree to the Terms of Use and Privacy Policy';

  @override
  String get haveAccountPrompt => 'Already have an account?';

  @override
  String get loginAction => 'Log in';

  @override
  String get fullNameLabel => 'Full name';

  @override
  String get emailLabel => 'Email';

  @override
  String get passwordLabel => 'Password';

  @override
  String get confirmPasswordLabel => 'Confirm password';

  @override
  String get validationEmailRequired => 'Enter your email';

  @override
  String get validationEmailInvalid => 'Enter a valid email address';

  @override
  String get validationPasswordRequired => 'Enter your password';

  @override
  String get validationPasswordWeak =>
      'Password must be at least 8 characters with an uppercase letter, a number and a symbol';

  @override
  String get validationNameRequired => 'Enter your full name';

  @override
  String get validationPasswordMismatch => 'Passwords do not match';

  @override
  String get validationTermsRequired =>
      'You need to accept the terms to continue';

  @override
  String get errorInvalidCredentials => 'Incorrect email or password.';

  @override
  String get errorEmailInUse => 'This email is already registered.';

  @override
  String get errorNetwork =>
      'No internet connection. Check your network and try again.';

  @override
  String get errorUnknown => 'Something went wrong. Please try again.';

  @override
  String get showPassword => 'Show password';

  @override
  String get hidePassword => 'Hide password';

  @override
  String get homePlaceholderTitle => 'You are signed in';

  @override
  String get homePlaceholderMessage =>
      'The home screen is coming in a later phase.';

  @override
  String get logoutButton => 'Log out';

  @override
  String get phoneLabel => 'Phone number';

  @override
  String get validationPhoneInvalid => 'Enter a valid phone number.';

  @override
  String get identifierLabel => 'Email or phone number';

  @override
  String get validationIdentifierRequired => 'Enter your email or phone number';

  @override
  String get validationIdentifierInvalid =>
      'Enter a valid email or phone number';

  @override
  String get validationPasswordTooShort =>
      'Password must be at least 8 characters';

  @override
  String get errorSessionExpired =>
      'Your session has expired. Please log in again.';

  @override
  String get errorForbidden => 'You don\'t have permission to do that.';

  @override
  String get errorTooManyRequests =>
      'Too many attempts. Please try again later.';

  @override
  String get errorServer => 'The server had a problem. Please try again later.';

  @override
  String get verifyTitle => 'Verify your email';

  @override
  String get verifyHeading => 'We sent you a code';

  @override
  String verifyInstruction(int count, String email) {
    return 'Enter the $count-digit code sent to $email';
  }

  @override
  String verifyResendIn(String time) {
    return 'Resend code in $time';
  }

  @override
  String get verifyResend => 'Resend code';

  @override
  String get verifyChangeEmail => 'Change email';

  @override
  String get verifySecurityNotice =>
      'Never share this code with anyone, even if they say they\'re from Kheir.';

  @override
  String get verifyConfirm => 'Confirm and continue';

  @override
  String get verifyIncomplete => 'Enter the full code';

  @override
  String get navHome => 'Home';

  @override
  String get navCases => 'Cases';

  @override
  String get navAssistant => 'Assistant';

  @override
  String get navVolunteer => 'Volunteer';

  @override
  String get navProfile => 'Profile';

  @override
  String get comingSoonTitle => 'Coming soon';

  @override
  String get comingSoonMessage => 'This part of the app is being built.';

  @override
  String get commonRetry => 'Try again';

  @override
  String amountEgp(String amount) {
    return 'EGP $amount';
  }

  @override
  String homeGreeting(String name) {
    return 'Hello, $name';
  }

  @override
  String get homeImpactTitle => 'Your kindness so far';

  @override
  String homeImpactDetail(int cases, int hours) {
    return '$cases cases · $hours volunteer hours';
  }

  @override
  String get homeAssistantPrompt => 'Ask: Where is my donation?';

  @override
  String get homeUrgentTitle => 'Urgent needs. Real hope.';

  @override
  String get categoryAll => 'All';

  @override
  String get categoryHealth => 'Health';

  @override
  String get categoryEducation => 'Education';

  @override
  String get categoryFood => 'Food';

  @override
  String get categoryHousing => 'Housing';

  @override
  String get statusUrgent => 'Urgent';

  @override
  String get statusCompleted => 'Completed';

  @override
  String get statusClosed => 'Closed';

  @override
  String get casesTitle => 'Cases that deserve a chance';

  @override
  String get casesSearchHint => 'Search by case name or city...';

  @override
  String casesVerifiedCount(int count) {
    return '$count verified cases';
  }

  @override
  String get casesSortUrgent => 'Most urgent first';

  @override
  String get casesEmptyTitle => 'No cases found';

  @override
  String get casesEmptyMessage => 'Try a different search or category.';

  @override
  String get caseDetailTitle => 'Case details';

  @override
  String get caseVerifiedBadge => 'Verified by Kheir';

  @override
  String caseRaisedOfTarget(String raised, String target) {
    return '$raised of $target';
  }

  @override
  String caseRemainingFunded(String remaining, int percent) {
    return '$remaining remaining · $percent% funded';
  }

  @override
  String get caseUpdatesTitle => 'Latest updates';

  @override
  String caseDonateNow(String amount) {
    return 'Donate now · $amount remaining';
  }

  @override
  String get caseCompletedNote => 'This case is fully funded. Thank you!';

  @override
  String get caseClosedNote => 'This case is closed.';

  @override
  String get currencyEgp => 'EGP';

  @override
  String get donationTitleAmount => 'Your donation makes a difference';

  @override
  String get donationTitleMethod => 'Choose payment method';

  @override
  String get donationTitleReview => 'Review your donation';

  @override
  String get donationTitleGateway => 'Secure payment gateway';

  @override
  String get donationTitleSuccess => 'Your kindness arrived.. thank you';

  @override
  String get donationTitleFailed => 'Payment could not be completed';

  @override
  String get donationTitlePending => 'Confirming payment';

  @override
  String get donationStepAmount => 'Amount';

  @override
  String get donationStepPayment => 'Payment';

  @override
  String get donationStepConfirm => 'Confirm';

  @override
  String donationCaseChip(String category, String code) {
    return '$category • Case #$code';
  }

  @override
  String donationRemainingOfTarget(String remaining, String target) {
    return '$remaining remaining of a $target goal';
  }

  @override
  String get donationHowMuch => 'How much would you like to give?';

  @override
  String get donationOtherAmount => 'Or enter another amount';

  @override
  String donationAmountRange(String min, String max) {
    return 'Enter an amount between $min and $max';
  }

  @override
  String get donationAnonymous => 'Donate without showing my name';

  @override
  String get donationAnonymousNote =>
      'Your name will only appear on your own receipt';

  @override
  String get donationMessageLabel => 'Support message (optional)';

  @override
  String get donationAmountNotice =>
      'Every contribution brings us closer to the goal, whatever the amount.';

  @override
  String donationContinue(String amount) {
    return 'Continue • $amount';
  }

  @override
  String get paymentCardTitle => 'Bank card';

  @override
  String get paymentCardSubtitle =>
      'Visa or Mastercard • external payment gateway';

  @override
  String get paymentWalletTitle => 'E-wallet';

  @override
  String get paymentWalletSubtitle =>
      'Any Egyptian wallet on your mobile number';

  @override
  String get paymentFawryTitle => 'Fawry';

  @override
  String get paymentFawrySubtitle =>
      'Pay with a reference number within 24 hours';

  @override
  String get paymentInstapayTitle => 'InstaPay';

  @override
  String get paymentInstapaySubtitle =>
      'Transfer to the charity account, then proof is reviewed';

  @override
  String get donationSecureNotice =>
      'Payment is secure and encrypted. We never store card details; they are entered on the payment gateway only.';

  @override
  String get donationReviewButton => 'Review donation';

  @override
  String get donationReviewHeading => 'One last step for good';

  @override
  String get donationReviewSubtitle =>
      'Review the details before moving to the secure payment gateway.';

  @override
  String get donationRowCase => 'Case';

  @override
  String get donationRowAmount => 'Amount';

  @override
  String get donationRowMethod => 'Payment method';

  @override
  String get donationRowDonor => 'Donor name';

  @override
  String donationNoFees(String amount) {
    return '$amount • no extra fees';
  }

  @override
  String get donationAnonymousDonor => 'Anonymous donor';

  @override
  String donationYourMessage(String message) {
    return 'Your message: “$message”';
  }

  @override
  String get donationTermsNotice =>
      'By continuing, you agree to the donation terms and refund policy.';

  @override
  String donationConfirmPay(String amount) {
    return 'Confirm and pay $amount';
  }

  @override
  String get gatewayExternalNotice =>
      'External encrypted page • payments.example.eg';

  @override
  String get gatewaySecurePayment => 'Secure payment';

  @override
  String get gatewayBeneficiary => 'Beneficiary charity: Ahl Al Khair';

  @override
  String get gatewayAreaTitle => 'Payment gateway area';

  @override
  String get gatewayAreaMessage =>
      'Card details are entered on the approved payment provider\'s page, not inside the Kheir app.';

  @override
  String get gatewayContinue => 'Continue payment with provider';

  @override
  String get gatewayReturnNote =>
      'After completing, you will return to Kheir automatically';

  @override
  String get gatewayBackWithoutPaying => 'Back without paying';

  @override
  String donationSuccessHeading(String amount) {
    return '$amount.. and great hope';
  }

  @override
  String get donationSuccessMessage =>
      'Payment done and the charity confirmed receipt. We will keep you posted until the support reaches the beneficiary.';

  @override
  String get donationStatusConfirmed => 'Confirmed';

  @override
  String donationReceiptNumber(String number) {
    return 'Receipt #$number';
  }

  @override
  String donationPaidVia(String method) {
    return '$method • external payment gateway';
  }

  @override
  String donationDonatedAs(String name) {
    return '$name • donated under your name';
  }

  @override
  String get donationShareReceipt => 'Share receipt';

  @override
  String get donationBackHome => 'Back to home';

  @override
  String get donationTrack => 'Track my donation';

  @override
  String get donationFailedHeading => 'Donation not completed';

  @override
  String donationFailedMessage(String amount) {
    return 'The bank declined the operation. $amount was not charged. You can try again or choose a different payment method.';
  }

  @override
  String donationAttempt(String number, String date) {
    return 'Attempt #$number • $date';
  }

  @override
  String get donationStatusFailed => 'Payment failed';

  @override
  String get donationChangeMethod => 'Change payment method';

  @override
  String get donationContactSupport => 'Contact support';

  @override
  String get donationTryAgain => 'Try again';

  @override
  String get donationPendingHeading => 'Your donation is under review';

  @override
  String donationPendingMessage(String amount) {
    return 'We received your $amount request. We are waiting for the payment provider\'s confirmation and will notify you once it is confirmed.';
  }

  @override
  String donationOrder(String number, String date) {
    return 'Order #$number • $date';
  }

  @override
  String get donationStatusPending => 'Pending';

  @override
  String get donationPendingNotice =>
      'Do not pay again for the same order. Confirmation usually takes up to 15 minutes.';

  @override
  String get donationFollowStatus => 'Follow donation status';

  @override
  String get profileMyDonations => 'My donations';

  @override
  String get donationStatusRefunded => 'Refunded';

  @override
  String get historyTitle => 'My donations.. stories of good';

  @override
  String get historyAll => 'All donations';

  @override
  String get historyFilterStatus => 'Status';

  @override
  String get historyFilterTitle => 'Filter by status';

  @override
  String historySummary(String total, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count donations',
      one: '1 donation',
    );
    return 'Confirmed total $total · $_temp0';
  }

  @override
  String get historyEmptyTitle => 'No donations yet';

  @override
  String get historyEmptyMessage => 'Your donations will appear here.';

  @override
  String historyItemMeta(String number, String date) {
    return '#$number • $date';
  }

  @override
  String get detailTitle => 'Track your donation';

  @override
  String get detailJourney => 'Your donation journey';

  @override
  String detailCharityLine(String code) {
    return 'Ahl Al Khair charity • Case #$code';
  }

  @override
  String detailPaidLine(String method, String date) {
    return 'Paid with $method • $date';
  }

  @override
  String get detailQuestion => 'I have a question about this donation';

  @override
  String get detailDownload => 'Download receipt';

  @override
  String get detailShare => 'Share';

  @override
  String get timelineCreated => 'Donation created';

  @override
  String get timelineDone => 'Paid securely';

  @override
  String get timelineReceived => 'Charity confirmed receipt';

  @override
  String get timelineDelivered => 'Support delivered to the beneficiary';

  @override
  String get timelineDeliveredNext => 'Next step • we will notify you';

  @override
  String get timelineAwaiting => 'Waiting for the payment provider';

  @override
  String get timelineAwaitingHint => 'We will notify you once it is confirmed';

  @override
  String get timelineFailed => 'Payment was declined';

  @override
  String get timelineRefunded => 'Amount refunded';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get notificationsMarkAll => 'Mark all as read';

  @override
  String notificationsNewCount(int count) {
    return '$count new';
  }

  @override
  String get notificationsToday => 'Today';

  @override
  String get notificationsEarlier => 'Earlier';

  @override
  String get notificationsEmptyTitle => 'You are all caught up';

  @override
  String get notificationsEmptyMessage =>
      'New notifications will show up here.';

  @override
  String get notificationsDismiss => 'Dismiss';

  @override
  String get timeNow => 'Just now';

  @override
  String timeMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutes ago',
      one: '1 minute ago',
    );
    return '$_temp0';
  }

  @override
  String timeHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hours ago',
      one: '1 hour ago',
    );
    return '$_temp0';
  }

  @override
  String get pushView => 'View';

  @override
  String get profileTitle => 'My account and impact';

  @override
  String get profileRoleDonor => 'Donor';

  @override
  String get profileRoleVolunteer => 'Volunteer';

  @override
  String get profileStatDonated => 'EGP donated';

  @override
  String get profileStatCases => 'Cases';

  @override
  String get profileStatHours => 'Volunteer hours';

  @override
  String get profileMenuDonationsHint => 'Follow every donation\'s journey';

  @override
  String get profileMenuEdit => 'Edit profile';

  @override
  String get profileMenuEditHint => 'Name and contact details';

  @override
  String get profileMenuSettings => 'Settings';

  @override
  String get profileMenuSettingsHint => 'Language, appearance and privacy';

  @override
  String get profileThanks =>
      'Your presence with Kheir makes good grow. Thank you!';

  @override
  String get editPhotoTitle => 'A picture that represents you';

  @override
  String get editPhotoHint => 'Change or remove the photo • optional';

  @override
  String get editEmailLocked => 'Your email can\'t be changed from here.';

  @override
  String get editSave => 'Save changes';

  @override
  String get editSaved => 'Changes saved';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsAppPrefs => 'App preferences';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsLanguageSystem => 'Phone language';

  @override
  String get settingsLanguageSheetTitle => 'Choose language';

  @override
  String get settingsTheme => 'Appearance';

  @override
  String get settingsThemeSystem => 'Same as phone';

  @override
  String get settingsThemeLight => 'Light';

  @override
  String get settingsThemeDark => 'Dark';

  @override
  String get settingsThemeSheetTitle => 'Choose appearance';

  @override
  String get settingsNotifications => 'Notification preferences';

  @override
  String get settingsNotificationsHint => 'Donations, cases and urgent needs';

  @override
  String get settingsHelpSection => 'Privacy and help';

  @override
  String get settingsAbout => 'About Kheir';

  @override
  String get settingsTerms => 'Terms of use';

  @override
  String get settingsPrivacy => 'Privacy policy';

  @override
  String get settingsHelp => 'Help and contact';

  @override
  String get settingsAccountSection => 'Account management';

  @override
  String get settingsDelete => 'Delete account';

  @override
  String settingsVersion(String version) {
    return 'Kheir • Version $version';
  }

  @override
  String get logoutConfirmTitle => 'Log out?';

  @override
  String get logoutConfirmMessage =>
      'You will need to sign in again to use your account.';

  @override
  String get logoutStay => 'Stay signed in';

  @override
  String get deleteTitle => 'Delete account permanently?';

  @override
  String get deleteWarning => 'This can\'t be undone once confirmed.';

  @override
  String get deleteBody =>
      'Your profile, activity and volunteering requests will be deleted. Donation records required by law are kept without unnecessary identifying details.';

  @override
  String deleteConfirmLabel(String word) {
    return 'To confirm, type “$word”';
  }

  @override
  String get deleteConfirmWord => 'delete';

  @override
  String get deleteConfirmButton => 'Confirm account deletion';

  @override
  String get deleteKeepButton => 'Keep my account';

  @override
  String get notifPrefsNotice =>
      'Essential payment and security notifications are always on to protect your account.';

  @override
  String get notifPrefDonations => 'Donation confirmations';

  @override
  String get notifPrefDonationsHint =>
      'Payment completion and charity receipt confirmation';

  @override
  String get notifPrefCaseUpdates => 'Case updates';

  @override
  String get notifPrefCaseUpdatesHint =>
      'Cases you supported and how the support reached them';

  @override
  String get notifPrefUrgent => 'New urgent cases';

  @override
  String get notifPrefUrgentHint => 'Suggestions based on your interests';

  @override
  String get notifPrefVolunteering => 'Volunteering opportunities';

  @override
  String get notifPrefVolunteeringHint => 'Request approvals and event times';

  @override
  String get notifPrefEmail => 'Email messages';

  @override
  String get notifPrefEmailHint => 'A monthly summary of your impact';

  @override
  String get notifPrefsSave => 'Save preferences';

  @override
  String get notifPrefsSaved => 'Preferences saved';

  @override
  String get aboutDescription =>
      'Kheir connects people who want to do good with verified charity cases and volunteering opportunities across Egypt.';

  @override
  String get aboutCharityLine => 'In partnership with Ahl Al Khair charity';

  @override
  String get termsTitle1 => 'Using the app';

  @override
  String get termsBody1 =>
      'Kheir lets you donate to verified cases and join volunteering opportunities. Please use it honestly and lawfully.';

  @override
  String get termsTitle2 => 'Donations and refunds';

  @override
  String get termsBody2 =>
      'Donations go to the charity running the case. A donation that fails or is refunded is returned through the same payment method.';

  @override
  String get termsTitle3 => 'Your account';

  @override
  String get termsBody3 =>
      'You are responsible for keeping your password safe. You can delete your account at any time from Settings.';

  @override
  String get privacyTitle1 => 'What we collect';

  @override
  String get privacyBody1 =>
      'Your name, email, phone number and your donation and volunteering activity, so we can run your account and send receipts.';

  @override
  String get privacyTitle2 => 'How we use it';

  @override
  String get privacyBody2 =>
      'To process donations, confirm them with the charity and send the notifications you choose. We never store card details.';

  @override
  String get privacyTitle3 => 'Your choices';

  @override
  String get privacyBody3 =>
      'You can change your details, choose which notifications you receive, and delete your account from Settings.';

  @override
  String get helpFaqTitle => 'Frequently asked questions';

  @override
  String get helpQuestion1 => 'How do I track my donation?';

  @override
  String get helpAnswer1 =>
      'Open Profile, then My donations, and tap a donation to see every step of its journey.';

  @override
  String get helpQuestion2 => 'My payment was deducted but it is still pending';

  @override
  String get helpAnswer2 =>
      'Wait up to 15 minutes, then contact support with your donation number.';

  @override
  String get helpQuestion3 => 'Can I donate without showing my name?';

  @override
  String get helpAnswer3 =>
      'Yes. Switch on \"Donate without showing my name\" on the amount screen.';

  @override
  String get helpContactEmail => 'help@kheir.example • test address';

  @override
  String get helpContactHours =>
      'We reply within a working day • Sat–Thu, 9 AM–5 PM';

  @override
  String get forgotHeading => 'We will get you back in';

  @override
  String get forgotSubtitle =>
      'Enter your registered email and we will send you a secure recovery code.';

  @override
  String get forgotNotice =>
      'If the email is registered, the code arrives within a minute.';

  @override
  String get forgotBackToLogin => 'Back to log in';

  @override
  String get forgotSend => 'Send recovery code';

  @override
  String get resetTitle => 'New password';

  @override
  String get resetHeading => 'New security for your account';

  @override
  String get resetSubtitle =>
      'Choose a strong password that is different from the old one.';

  @override
  String get resetNewPasswordLabel => 'New password';

  @override
  String get resetConfirmLabel => 'Confirm new password';

  @override
  String get resetPasswordStrong =>
      'Strong ✓ • 8 characters, an uppercase letter, a number and a symbol';

  @override
  String get resetNotice =>
      'After saving, you will be asked to sign in again on all your devices.';

  @override
  String get resetSave => 'Save password';

  @override
  String get resetSuccess =>
      'Password changed. Sign in with your new password.';

  @override
  String get assistantTitle => 'Kheir Assistant';

  @override
  String get assistantSubtitle => 'Powered by AI • with you in Kheir';

  @override
  String get assistantSender => 'Kheir assistant';

  @override
  String get assistantWelcomeHeading => 'I am with you at every step of good';

  @override
  String get assistantWelcomeSubtitle =>
      'Ask about your donations, or let me help you find a case that suits you.';

  @override
  String get assistantInputHint => 'Type your question here...';

  @override
  String get assistantThinking => 'Finding the best answer for you…';

  @override
  String get assistantPromptDonation => 'Where is my donation?';

  @override
  String get assistantPromptRecommend => 'Suggest a case for me to donate to';

  @override
  String get assistantPromptUrgent => 'Show me urgent cases';

  @override
  String get assistantPromptHealth => 'Search for health-support cases';

  @override
  String get assistantContactSupport => 'Contact the support team';

  @override
  String get assistantCanHelpWith => 'I can help with:';

  @override
  String assistantGreeting(String name) {
    return 'Hello $name! How can I help you today?';
  }

  @override
  String get assistantNoDonations =>
      'You have not made any donations yet. I can suggest a case to start with.';

  @override
  String assistantDonationConfirmed(
    String name,
    String amount,
    String caseTitle,
  ) {
    return 'Hello $name! Your $amount donation to $caseTitle was received by the charity. Here are the latest details:';
  }

  @override
  String assistantDonationPending(String amount, String caseTitle) {
    return 'Your $amount donation to $caseTitle is still waiting for the payment provider\'s confirmation. Here are the details:';
  }

  @override
  String assistantDonationFailed(String amount, String caseTitle) {
    return 'Your $amount donation to $caseTitle did not go through, and nothing was charged. Here are the details:';
  }

  @override
  String assistantDonationRefunded(String amount, String caseTitle) {
    return 'Your $amount donation to $caseTitle was refunded. Here are the details:';
  }

  @override
  String assistantRecommend(String caseTitle, String remaining) {
    return 'I picked this case for you: $caseTitle. $remaining is still needed to complete it.';
  }

  @override
  String get assistantUrgentIntro =>
      'Here are the urgent cases that need support right now:';

  @override
  String get assistantHealthIntro =>
      'Here are health-support cases you may care about:';

  @override
  String get assistantNoCases => 'I could not find a matching case right now.';

  @override
  String assistantConfirmIntro(String amount, String caseTitle) {
    return 'I can start a donation of $amount to $caseTitle. Review it first, then continue to payment.';
  }

  @override
  String get assistantVolunteerSoon =>
      'Volunteering is not available in the app yet. For now I can help with donations and cases.';

  @override
  String get assistantMedical =>
      'I can\'t help with that. I am not a replacement for a doctor and I do not diagnose or give medical advice. Please see a specialist.';

  @override
  String get assistantMedicalSafety => 'In a medical emergency, call 123.';

  @override
  String get assistantUnknown =>
      'I can only help with donations, cases and your Kheir account. Try one of these:';

  @override
  String get assistantError => 'Something went wrong. Please try again.';

  @override
  String assistantCardHeadline(String amount, String status) {
    return '$amount • $status';
  }

  @override
  String get assistantNextStep =>
      'Next step: support delivered to the beneficiary';

  @override
  String get assistantViewJourney => 'View donation journey';

  @override
  String get assistantSource =>
      'Source: your donation record • updated just now';

  @override
  String get assistantCaseDetails => 'Case details and donate';

  @override
  String get assistantSuggestionNote =>
      'This is a suggestion. The choice is always yours.';

  @override
  String get assistantReviewConfirm => 'Review and confirm';

  @override
  String get assistantConfirmTitle => 'Do you want to confirm this operation?';

  @override
  String assistantConfirmDonation(String amount) {
    return 'Donation of $amount';
  }

  @override
  String assistantConfirmDonor(String name) {
    return 'In the name of $name • via an external payment gateway';
  }

  @override
  String get assistantConfirmNote =>
      'We will open the donation review, then the payment gateway. Nothing is charged until you complete the payment yourself.';

  @override
  String get assistantConfirmContinue => 'Confirm and continue to payment';

  @override
  String get assistantCancel => 'Cancel';

  @override
  String get assistantLimitHeading => 'One minute and we continue';

  @override
  String assistantLimitMessage(String time) {
    return 'You reached the temporary message limit. Try again in $time. Your chat is saved and no payment was made.';
  }

  @override
  String assistantLimitButton(String time) {
    return 'Sending available in $time';
  }

  @override
  String get assistantLimitBrowse => 'Browse cases yourself';

  @override
  String get assistantLimitNote =>
      'You can follow your donations from your account at any time.';

  @override
  String get assistantHistoryTitle => 'My chats with Kheir';

  @override
  String get assistantHistorySearch => 'Search my chats...';

  @override
  String assistantHistoryMeta(String time, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messages',
      one: '1 message',
    );
    return '$time • $_temp0';
  }

  @override
  String get assistantHistoryEmpty => 'No chats yet';

  @override
  String get assistantClearCurrent => 'Clear current chat';

  @override
  String get assistantNewChat => 'New chat';

  @override
  String get assistantClearTitle => 'Clear this conversation?';

  @override
  String get assistantClearMessage =>
      'The messages will be deleted from this phone. Your donations and account are not affected.';

  @override
  String get assistantClearConfirm => 'Clear';

  @override
  String get assistantCurrentTag => 'Current';

  @override
  String get assistantYesterday => 'Yesterday';

  @override
  String get assistantThisWeek => 'This week';

  @override
  String get assistantRename => 'Rename';

  @override
  String get assistantRenameTitle => 'Rename chat';

  @override
  String get assistantRenameHint => 'Chat name';

  @override
  String get assistantSave => 'Save';

  @override
  String get assistantDelete => 'Delete';

  @override
  String get assistantChatDeleted => 'Chat deleted';

  @override
  String get assistantUndo => 'Undo';

  @override
  String get assistantDeleteAll => 'Delete all chats';

  @override
  String get assistantDeleteAllTitle => 'Delete all chats?';

  @override
  String get assistantDeleteAllMessage =>
      'Every conversation will be deleted from this phone. Your donations and account are not affected.';

  @override
  String get assistantHistoryEmptyMessage =>
      'Your conversations with the assistant will appear here.';

  @override
  String get assistantStartChat => 'Start a chat';

  @override
  String assistantTopicDonation(String id) {
    return 'Donation $id';
  }

  @override
  String get assistantTopicRecommend => 'Case suggestion';

  @override
  String get assistantTopicUrgent => 'Urgent cases';

  @override
  String get assistantTopicHealth => 'Health cases';

  @override
  String assistantTopicDonate(String amount) {
    return 'Donation of $amount';
  }

  @override
  String get assistantTopicVolunteer => 'Volunteering';

  @override
  String get assistantTopicMedical => 'Health question';

  @override
  String get settingsDiagnostics => 'Diagnostics';

  @override
  String get settingsDeveloperUnlocked => 'Developer tools unlocked';

  @override
  String settingsDeveloperTaps(int count) {
    return '$count more taps to unlock developer tools';
  }

  @override
  String get stateErrorTitle => 'Something went wrong';

  @override
  String get stateOfflineTitle => 'No internet connection';

  @override
  String stateHelpCode(String code) {
    return 'Help code: $code • try again in a moment';
  }

  @override
  String get casesClearFilters => 'Clear filters';

  @override
  String get historyBrowseCases => 'Browse cases';

  @override
  String get offlineBanner =>
      'You are offline. Some things will not work until you reconnect.';

  @override
  String get updateTitle => 'Update Kheir to continue';

  @override
  String get updateMessage =>
      'This version is no longer supported. Please update to keep your donations and account safe.';

  @override
  String get updateButton => 'Update now';

  @override
  String updateVersion(String current, String minimum) {
    return 'Your version $current • required $minimum';
  }

  @override
  String get sessionExpiredHeading => 'Your session has ended';

  @override
  String get sessionExpiredMessage =>
      'For your security, please sign in again. Nothing was lost: your data and donations are safe.';

  @override
  String get sessionExpiredButton => 'Sign in again';

  @override
  String get filtersButton => 'Filters';

  @override
  String get filtersCasesTitle => 'Filter cases';

  @override
  String get filtersCategory => 'Category';

  @override
  String get filtersPriority => 'Priority';

  @override
  String get filtersAllCases => 'All cases';

  @override
  String get filtersUrgentOnly => 'Urgent only';

  @override
  String get filtersFunding => 'Funding status';

  @override
  String get filtersActive => 'Active';

  @override
  String get filtersMaxRemaining => 'Remaining amount up to';

  @override
  String get filtersAnyAmount => 'Any amount';

  @override
  String get filtersShowResults => 'Show results';

  @override
  String filtersShowCases(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Show $count cases',
      one: 'Show 1 case',
      zero: 'No cases match',
    );
    return '$_temp0';
  }

  @override
  String get filtersDonationsTitle => 'Filter donations';

  @override
  String get filtersDonationStatus => 'Donation status';

  @override
  String get filtersFromDate => 'From date';

  @override
  String get filtersToDate => 'To date';

  @override
  String get filtersSelectDate => 'Select a date';

  @override
  String filtersShowDonations(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Show $count donations',
      one: 'Show 1 donation',
      zero: 'No donations match',
    );
    return '$_temp0';
  }

  @override
  String get caseDonateLabel => 'Help complete this case';

  @override
  String caseDonateCaption(String remaining) {
    return '$remaining still needed';
  }

  @override
  String get caseStoryTitle => 'In their own words';

  @override
  String get guestBrowse => 'Browse without an account';

  @override
  String get guestGateTitle => 'Sign in to continue';

  @override
  String get guestGateMessage =>
      'Create a free account or log in to donate. Browsing cases never needs an account.';

  @override
  String get guestNotNow => 'Not now';

  @override
  String get guestCardTitle => 'Be part of the story';

  @override
  String get guestCardMessage =>
      'Create an account to donate, follow every donation and see your impact.';

  @override
  String get guestProfileTitle => 'Join Kheir';

  @override
  String get homeGreetingGuest => 'Welcome to Kheir';

  @override
  String get assistantGuestDonation =>
      'To see your donations you need to sign in first. I can still help you find a case.';

  @override
  String get assistantSignIn => 'Sign in or create an account';

  @override
  String get onboardingWelcome => 'Welcome to Kheir';

  @override
  String get onboardingSkip => 'Skip';

  @override
  String get onboardingNext => 'Next';

  @override
  String get onboardingCaption1 => 'A verified case.. and new hope';

  @override
  String get onboardingTitle1 => 'Good is closer than you think';

  @override
  String get onboardingBody1 =>
      'Cases verified by trusted charities. Pick a cause close to your heart and start a story of good.';

  @override
  String get onboardingCaption2 => 'Your kheir is in safe hands';

  @override
  String get onboardingTitle2 => 'Give safely.. and relax';

  @override
  String get onboardingBody2 =>
      'Secure payment methods and clear details for every case. Your card details are never stored with us.';

  @override
  String get onboardingCaption3 => 'Every donation.. a story that continues';

  @override
  String get onboardingTitle3 => 'See the impact of every contribution';

  @override
  String get onboardingBody3 =>
      'From your first donation until the support arrives, follow every step and see how you changed someone\'s life.';

  @override
  String get guestSignUp => 'Sign up';

  @override
  String get thanksTitle => 'Thank-you messages';

  @override
  String get thanksProfileHint => 'Notes from the people you helped';

  @override
  String get thanksEmptyTitle => 'No thank-you messages yet';

  @override
  String get thanksEmptyMessage =>
      'When someone you helped says thank you, their message will appear here.';

  @override
  String get thanksNotFound => 'This message is no longer available';

  @override
  String thanksHomeTitle(String name) {
    return '$name sent you a thank-you';
  }

  @override
  String get thanksRoleBeneficiary => 'Beneficiary';

  @override
  String get thanksRoleFamily => 'Family';

  @override
  String get thanksRoleCharity => 'Charity team';

  @override
  String get thanksAboutCase => 'About this case';

  @override
  String get thanksViewCase => 'View the case';

  @override
  String get thanksViewDonation => 'View your donation';

  @override
  String get thanksFooter => 'Thank you for being part of the story.';
}
