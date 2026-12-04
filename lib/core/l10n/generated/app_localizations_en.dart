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
}
