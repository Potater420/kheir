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
  String get homeUrgentTitle => 'Urgent needs, real hope';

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
}
