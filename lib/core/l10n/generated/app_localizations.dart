import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Kheir'**
  String get appName;

  /// No description provided for @appTagline.
  ///
  /// In en, this message translates to:
  /// **'Together for each other'**
  String get appTagline;

  /// No description provided for @splashFooter.
  ///
  /// In en, this message translates to:
  /// **'Smart donation and volunteering platform'**
  String get splashFooter;

  /// No description provided for @loginTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get loginTitle;

  /// No description provided for @loginHeading.
  ///
  /// In en, this message translates to:
  /// **'Your good continues with us'**
  String get loginHeading;

  /// No description provided for @loginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to follow your donations and nearby ways to help.'**
  String get loginSubtitle;

  /// No description provided for @loginButton.
  ///
  /// In en, this message translates to:
  /// **'Log in'**
  String get loginButton;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot your password?'**
  String get forgotPassword;

  /// No description provided for @privacyNotice.
  ///
  /// In en, this message translates to:
  /// **'Your data is encrypted and protected. Your privacy comes first.'**
  String get privacyNotice;

  /// No description provided for @noAccountPrompt.
  ///
  /// In en, this message translates to:
  /// **'New here?'**
  String get noAccountPrompt;

  /// No description provided for @createAccountAction.
  ///
  /// In en, this message translates to:
  /// **'Create an account'**
  String get createAccountAction;

  /// No description provided for @registerTitle.
  ///
  /// In en, this message translates to:
  /// **'New account, new impact'**
  String get registerTitle;

  /// No description provided for @registerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'One simple step brings us together for good'**
  String get registerSubtitle;

  /// No description provided for @registerButton.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get registerButton;

  /// No description provided for @passwordRequirements.
  ///
  /// In en, this message translates to:
  /// **'At least 8 characters, an uppercase letter, a number and a symbol'**
  String get passwordRequirements;

  /// No description provided for @termsConsent.
  ///
  /// In en, this message translates to:
  /// **'I agree to the Terms of Use and Privacy Policy'**
  String get termsConsent;

  /// No description provided for @haveAccountPrompt.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get haveAccountPrompt;

  /// No description provided for @loginAction.
  ///
  /// In en, this message translates to:
  /// **'Log in'**
  String get loginAction;

  /// No description provided for @fullNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get fullNameLabel;

  /// No description provided for @emailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get emailLabel;

  /// No description provided for @passwordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get passwordLabel;

  /// No description provided for @confirmPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get confirmPasswordLabel;

  /// No description provided for @validationEmailRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter your email'**
  String get validationEmailRequired;

  /// No description provided for @validationEmailInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address'**
  String get validationEmailInvalid;

  /// No description provided for @validationPasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get validationPasswordRequired;

  /// No description provided for @validationPasswordWeak.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 8 characters with an uppercase letter, a number and a symbol'**
  String get validationPasswordWeak;

  /// No description provided for @validationNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter your full name'**
  String get validationNameRequired;

  /// No description provided for @validationPasswordMismatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get validationPasswordMismatch;

  /// No description provided for @validationTermsRequired.
  ///
  /// In en, this message translates to:
  /// **'You need to accept the terms to continue'**
  String get validationTermsRequired;

  /// No description provided for @errorInvalidCredentials.
  ///
  /// In en, this message translates to:
  /// **'Incorrect email or password.'**
  String get errorInvalidCredentials;

  /// No description provided for @errorEmailInUse.
  ///
  /// In en, this message translates to:
  /// **'This email is already registered.'**
  String get errorEmailInUse;

  /// No description provided for @errorNetwork.
  ///
  /// In en, this message translates to:
  /// **'No internet connection. Check your network and try again.'**
  String get errorNetwork;

  /// No description provided for @errorUnknown.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get errorUnknown;

  /// No description provided for @showPassword.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get showPassword;

  /// No description provided for @hidePassword.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get hidePassword;

  /// No description provided for @homePlaceholderTitle.
  ///
  /// In en, this message translates to:
  /// **'You are signed in'**
  String get homePlaceholderTitle;

  /// No description provided for @homePlaceholderMessage.
  ///
  /// In en, this message translates to:
  /// **'The home screen is coming in a later phase.'**
  String get homePlaceholderMessage;

  /// No description provided for @logoutButton.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get logoutButton;

  /// No description provided for @phoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get phoneLabel;

  /// No description provided for @validationPhoneInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid phone number.'**
  String get validationPhoneInvalid;

  /// No description provided for @identifierLabel.
  ///
  /// In en, this message translates to:
  /// **'Email or phone number'**
  String get identifierLabel;

  /// No description provided for @validationIdentifierRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter your email or phone number'**
  String get validationIdentifierRequired;

  /// No description provided for @validationIdentifierInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email or phone number'**
  String get validationIdentifierInvalid;

  /// No description provided for @validationPasswordTooShort.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 8 characters'**
  String get validationPasswordTooShort;

  /// No description provided for @errorSessionExpired.
  ///
  /// In en, this message translates to:
  /// **'Your session has expired. Please log in again.'**
  String get errorSessionExpired;

  /// No description provided for @errorForbidden.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have permission to do that.'**
  String get errorForbidden;

  /// No description provided for @errorTooManyRequests.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Please try again later.'**
  String get errorTooManyRequests;

  /// No description provided for @errorServer.
  ///
  /// In en, this message translates to:
  /// **'The server had a problem. Please try again later.'**
  String get errorServer;

  /// No description provided for @verifyTitle.
  ///
  /// In en, this message translates to:
  /// **'Verify your email'**
  String get verifyTitle;

  /// No description provided for @verifyHeading.
  ///
  /// In en, this message translates to:
  /// **'We sent you a code'**
  String get verifyHeading;

  /// No description provided for @verifyInstruction.
  ///
  /// In en, this message translates to:
  /// **'Enter the {count}-digit code sent to {email}'**
  String verifyInstruction(int count, String email);

  /// No description provided for @verifyResendIn.
  ///
  /// In en, this message translates to:
  /// **'Resend code in {time}'**
  String verifyResendIn(String time);

  /// No description provided for @verifyResend.
  ///
  /// In en, this message translates to:
  /// **'Resend code'**
  String get verifyResend;

  /// No description provided for @verifyChangeEmail.
  ///
  /// In en, this message translates to:
  /// **'Change email'**
  String get verifyChangeEmail;

  /// No description provided for @verifySecurityNotice.
  ///
  /// In en, this message translates to:
  /// **'Never share this code with anyone, even if they say they\'re from Kheir.'**
  String get verifySecurityNotice;

  /// No description provided for @verifyConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm and continue'**
  String get verifyConfirm;

  /// No description provided for @verifyIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Enter the full code'**
  String get verifyIncomplete;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navCases.
  ///
  /// In en, this message translates to:
  /// **'Cases'**
  String get navCases;

  /// No description provided for @navAssistant.
  ///
  /// In en, this message translates to:
  /// **'Assistant'**
  String get navAssistant;

  /// No description provided for @navVolunteer.
  ///
  /// In en, this message translates to:
  /// **'Volunteer'**
  String get navVolunteer;

  /// No description provided for @navProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// No description provided for @comingSoonTitle.
  ///
  /// In en, this message translates to:
  /// **'Coming soon'**
  String get comingSoonTitle;

  /// No description provided for @comingSoonMessage.
  ///
  /// In en, this message translates to:
  /// **'This part of the app is being built.'**
  String get comingSoonMessage;

  /// No description provided for @commonRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get commonRetry;

  /// No description provided for @amountEgp.
  ///
  /// In en, this message translates to:
  /// **'EGP {amount}'**
  String amountEgp(String amount);

  /// No description provided for @homeGreeting.
  ///
  /// In en, this message translates to:
  /// **'Hello, {name}'**
  String homeGreeting(String name);

  /// No description provided for @homeImpactTitle.
  ///
  /// In en, this message translates to:
  /// **'Your kindness so far'**
  String get homeImpactTitle;

  /// No description provided for @homeImpactDetail.
  ///
  /// In en, this message translates to:
  /// **'{cases} cases · {hours} volunteer hours'**
  String homeImpactDetail(int cases, int hours);

  /// No description provided for @homeAssistantPrompt.
  ///
  /// In en, this message translates to:
  /// **'Ask: Where is my donation?'**
  String get homeAssistantPrompt;

  /// No description provided for @homeUrgentTitle.
  ///
  /// In en, this message translates to:
  /// **'Urgent needs. Real hope.'**
  String get homeUrgentTitle;

  /// No description provided for @categoryAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get categoryAll;

  /// No description provided for @categoryHealth.
  ///
  /// In en, this message translates to:
  /// **'Health'**
  String get categoryHealth;

  /// No description provided for @categoryEducation.
  ///
  /// In en, this message translates to:
  /// **'Education'**
  String get categoryEducation;

  /// No description provided for @categoryFood.
  ///
  /// In en, this message translates to:
  /// **'Food'**
  String get categoryFood;

  /// No description provided for @categoryHousing.
  ///
  /// In en, this message translates to:
  /// **'Housing'**
  String get categoryHousing;

  /// No description provided for @statusUrgent.
  ///
  /// In en, this message translates to:
  /// **'Urgent'**
  String get statusUrgent;

  /// No description provided for @statusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get statusCompleted;

  /// No description provided for @statusClosed.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get statusClosed;

  /// No description provided for @casesTitle.
  ///
  /// In en, this message translates to:
  /// **'Cases that deserve a chance'**
  String get casesTitle;

  /// No description provided for @casesSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search by case name or city...'**
  String get casesSearchHint;

  /// No description provided for @casesVerifiedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} verified cases'**
  String casesVerifiedCount(int count);

  /// No description provided for @casesSortUrgent.
  ///
  /// In en, this message translates to:
  /// **'Most urgent first'**
  String get casesSortUrgent;

  /// No description provided for @casesEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No cases found'**
  String get casesEmptyTitle;

  /// No description provided for @casesEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Try a different search or category.'**
  String get casesEmptyMessage;

  /// No description provided for @caseDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'Case details'**
  String get caseDetailTitle;

  /// No description provided for @caseVerifiedBadge.
  ///
  /// In en, this message translates to:
  /// **'Verified by Kheir'**
  String get caseVerifiedBadge;

  /// No description provided for @caseRaisedOfTarget.
  ///
  /// In en, this message translates to:
  /// **'{raised} of {target}'**
  String caseRaisedOfTarget(String raised, String target);

  /// No description provided for @caseRemainingFunded.
  ///
  /// In en, this message translates to:
  /// **'{remaining} remaining · {percent}% funded'**
  String caseRemainingFunded(String remaining, int percent);

  /// No description provided for @caseUpdatesTitle.
  ///
  /// In en, this message translates to:
  /// **'Latest updates'**
  String get caseUpdatesTitle;

  /// No description provided for @caseDonateNow.
  ///
  /// In en, this message translates to:
  /// **'Donate now · {amount} remaining'**
  String caseDonateNow(String amount);

  /// No description provided for @caseCompletedNote.
  ///
  /// In en, this message translates to:
  /// **'This case is fully funded. Thank you!'**
  String get caseCompletedNote;

  /// No description provided for @caseClosedNote.
  ///
  /// In en, this message translates to:
  /// **'This case is closed.'**
  String get caseClosedNote;

  /// No description provided for @currencyEgp.
  ///
  /// In en, this message translates to:
  /// **'EGP'**
  String get currencyEgp;

  /// No description provided for @donationTitleAmount.
  ///
  /// In en, this message translates to:
  /// **'Your donation makes a difference'**
  String get donationTitleAmount;

  /// No description provided for @donationTitleMethod.
  ///
  /// In en, this message translates to:
  /// **'Choose payment method'**
  String get donationTitleMethod;

  /// No description provided for @donationTitleReview.
  ///
  /// In en, this message translates to:
  /// **'Review your donation'**
  String get donationTitleReview;

  /// No description provided for @donationTitleGateway.
  ///
  /// In en, this message translates to:
  /// **'Secure payment gateway'**
  String get donationTitleGateway;

  /// No description provided for @donationTitleSuccess.
  ///
  /// In en, this message translates to:
  /// **'Your kindness arrived.. thank you'**
  String get donationTitleSuccess;

  /// No description provided for @donationTitleFailed.
  ///
  /// In en, this message translates to:
  /// **'Payment could not be completed'**
  String get donationTitleFailed;

  /// No description provided for @donationTitlePending.
  ///
  /// In en, this message translates to:
  /// **'Confirming payment'**
  String get donationTitlePending;

  /// No description provided for @donationStepAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get donationStepAmount;

  /// No description provided for @donationStepPayment.
  ///
  /// In en, this message translates to:
  /// **'Payment'**
  String get donationStepPayment;

  /// No description provided for @donationStepConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get donationStepConfirm;

  /// No description provided for @donationCaseChip.
  ///
  /// In en, this message translates to:
  /// **'{category} • Case #{code}'**
  String donationCaseChip(String category, String code);

  /// No description provided for @donationRemainingOfTarget.
  ///
  /// In en, this message translates to:
  /// **'{remaining} remaining of a {target} goal'**
  String donationRemainingOfTarget(String remaining, String target);

  /// No description provided for @donationHowMuch.
  ///
  /// In en, this message translates to:
  /// **'How much would you like to give?'**
  String get donationHowMuch;

  /// No description provided for @donationOtherAmount.
  ///
  /// In en, this message translates to:
  /// **'Or enter another amount'**
  String get donationOtherAmount;

  /// No description provided for @donationAmountRange.
  ///
  /// In en, this message translates to:
  /// **'Enter an amount between {min} and {max}'**
  String donationAmountRange(String min, String max);

  /// No description provided for @donationAnonymous.
  ///
  /// In en, this message translates to:
  /// **'Donate without showing my name'**
  String get donationAnonymous;

  /// No description provided for @donationAnonymousNote.
  ///
  /// In en, this message translates to:
  /// **'Your name will only appear on your own receipt'**
  String get donationAnonymousNote;

  /// No description provided for @donationMessageLabel.
  ///
  /// In en, this message translates to:
  /// **'Support message (optional)'**
  String get donationMessageLabel;

  /// No description provided for @donationAmountNotice.
  ///
  /// In en, this message translates to:
  /// **'Every contribution brings us closer to the goal, whatever the amount.'**
  String get donationAmountNotice;

  /// No description provided for @donationContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue • {amount}'**
  String donationContinue(String amount);

  /// No description provided for @paymentCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Bank card'**
  String get paymentCardTitle;

  /// No description provided for @paymentCardSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Visa or Mastercard • external payment gateway'**
  String get paymentCardSubtitle;

  /// No description provided for @paymentWalletTitle.
  ///
  /// In en, this message translates to:
  /// **'E-wallet'**
  String get paymentWalletTitle;

  /// No description provided for @paymentWalletSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Any Egyptian wallet on your mobile number'**
  String get paymentWalletSubtitle;

  /// No description provided for @paymentFawryTitle.
  ///
  /// In en, this message translates to:
  /// **'Fawry'**
  String get paymentFawryTitle;

  /// No description provided for @paymentFawrySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pay with a reference number within 24 hours'**
  String get paymentFawrySubtitle;

  /// No description provided for @paymentInstapayTitle.
  ///
  /// In en, this message translates to:
  /// **'InstaPay'**
  String get paymentInstapayTitle;

  /// No description provided for @paymentInstapaySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Transfer to the charity account, then proof is reviewed'**
  String get paymentInstapaySubtitle;

  /// No description provided for @donationSecureNotice.
  ///
  /// In en, this message translates to:
  /// **'Payment is secure and encrypted. We never store card details; they are entered on the payment gateway only.'**
  String get donationSecureNotice;

  /// No description provided for @donationReviewButton.
  ///
  /// In en, this message translates to:
  /// **'Review donation'**
  String get donationReviewButton;

  /// No description provided for @donationReviewHeading.
  ///
  /// In en, this message translates to:
  /// **'One last step for good'**
  String get donationReviewHeading;

  /// No description provided for @donationReviewSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Review the details before moving to the secure payment gateway.'**
  String get donationReviewSubtitle;

  /// No description provided for @donationRowCase.
  ///
  /// In en, this message translates to:
  /// **'Case'**
  String get donationRowCase;

  /// No description provided for @donationRowAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get donationRowAmount;

  /// No description provided for @donationRowMethod.
  ///
  /// In en, this message translates to:
  /// **'Payment method'**
  String get donationRowMethod;

  /// No description provided for @donationRowDonor.
  ///
  /// In en, this message translates to:
  /// **'Donor name'**
  String get donationRowDonor;

  /// No description provided for @donationNoFees.
  ///
  /// In en, this message translates to:
  /// **'{amount} • no extra fees'**
  String donationNoFees(String amount);

  /// No description provided for @donationAnonymousDonor.
  ///
  /// In en, this message translates to:
  /// **'Anonymous donor'**
  String get donationAnonymousDonor;

  /// No description provided for @donationYourMessage.
  ///
  /// In en, this message translates to:
  /// **'Your message: “{message}”'**
  String donationYourMessage(String message);

  /// No description provided for @donationTermsNotice.
  ///
  /// In en, this message translates to:
  /// **'By continuing, you agree to the donation terms and refund policy.'**
  String get donationTermsNotice;

  /// No description provided for @donationConfirmPay.
  ///
  /// In en, this message translates to:
  /// **'Confirm and pay {amount}'**
  String donationConfirmPay(String amount);

  /// No description provided for @gatewayExternalNotice.
  ///
  /// In en, this message translates to:
  /// **'External encrypted page • payments.example.eg'**
  String get gatewayExternalNotice;

  /// No description provided for @gatewaySecurePayment.
  ///
  /// In en, this message translates to:
  /// **'Secure payment'**
  String get gatewaySecurePayment;

  /// No description provided for @gatewayBeneficiary.
  ///
  /// In en, this message translates to:
  /// **'Beneficiary charity: Ahl Al Khair'**
  String get gatewayBeneficiary;

  /// No description provided for @gatewayAreaTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment gateway area'**
  String get gatewayAreaTitle;

  /// No description provided for @gatewayAreaMessage.
  ///
  /// In en, this message translates to:
  /// **'Card details are entered on the approved payment provider\'s page, not inside the Kheir app.'**
  String get gatewayAreaMessage;

  /// No description provided for @gatewayContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue payment with provider'**
  String get gatewayContinue;

  /// No description provided for @gatewayReturnNote.
  ///
  /// In en, this message translates to:
  /// **'After completing, you will return to Kheir automatically'**
  String get gatewayReturnNote;

  /// No description provided for @gatewayBackWithoutPaying.
  ///
  /// In en, this message translates to:
  /// **'Back without paying'**
  String get gatewayBackWithoutPaying;

  /// No description provided for @donationSuccessHeading.
  ///
  /// In en, this message translates to:
  /// **'{amount}.. and great hope'**
  String donationSuccessHeading(String amount);

  /// No description provided for @donationSuccessMessage.
  ///
  /// In en, this message translates to:
  /// **'Payment done and the charity confirmed receipt. We will keep you posted until the support reaches the beneficiary.'**
  String get donationSuccessMessage;

  /// No description provided for @donationStatusConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Confirmed'**
  String get donationStatusConfirmed;

  /// No description provided for @donationReceiptNumber.
  ///
  /// In en, this message translates to:
  /// **'Receipt #{number}'**
  String donationReceiptNumber(String number);

  /// No description provided for @donationPaidVia.
  ///
  /// In en, this message translates to:
  /// **'{method} • external payment gateway'**
  String donationPaidVia(String method);

  /// No description provided for @donationDonatedAs.
  ///
  /// In en, this message translates to:
  /// **'{name} • donated under your name'**
  String donationDonatedAs(String name);

  /// No description provided for @donationShareReceipt.
  ///
  /// In en, this message translates to:
  /// **'Share receipt'**
  String get donationShareReceipt;

  /// No description provided for @donationBackHome.
  ///
  /// In en, this message translates to:
  /// **'Back to home'**
  String get donationBackHome;

  /// No description provided for @donationTrack.
  ///
  /// In en, this message translates to:
  /// **'Track my donation'**
  String get donationTrack;

  /// No description provided for @donationFailedHeading.
  ///
  /// In en, this message translates to:
  /// **'Donation not completed'**
  String get donationFailedHeading;

  /// No description provided for @donationFailedMessage.
  ///
  /// In en, this message translates to:
  /// **'The bank declined the operation. {amount} was not charged. You can try again or choose a different payment method.'**
  String donationFailedMessage(String amount);

  /// No description provided for @donationAttempt.
  ///
  /// In en, this message translates to:
  /// **'Attempt #{number} • {date}'**
  String donationAttempt(String number, String date);

  /// No description provided for @donationStatusFailed.
  ///
  /// In en, this message translates to:
  /// **'Payment failed'**
  String get donationStatusFailed;

  /// No description provided for @donationChangeMethod.
  ///
  /// In en, this message translates to:
  /// **'Change payment method'**
  String get donationChangeMethod;

  /// No description provided for @donationContactSupport.
  ///
  /// In en, this message translates to:
  /// **'Contact support'**
  String get donationContactSupport;

  /// No description provided for @donationTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get donationTryAgain;

  /// No description provided for @donationPendingHeading.
  ///
  /// In en, this message translates to:
  /// **'Your donation is under review'**
  String get donationPendingHeading;

  /// No description provided for @donationPendingMessage.
  ///
  /// In en, this message translates to:
  /// **'We received your {amount} request. We are waiting for the payment provider\'s confirmation and will notify you once it is confirmed.'**
  String donationPendingMessage(String amount);

  /// No description provided for @donationOrder.
  ///
  /// In en, this message translates to:
  /// **'Order #{number} • {date}'**
  String donationOrder(String number, String date);

  /// No description provided for @donationStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get donationStatusPending;

  /// No description provided for @donationPendingNotice.
  ///
  /// In en, this message translates to:
  /// **'Do not pay again for the same order. Confirmation usually takes up to 15 minutes.'**
  String get donationPendingNotice;

  /// No description provided for @donationFollowStatus.
  ///
  /// In en, this message translates to:
  /// **'Follow donation status'**
  String get donationFollowStatus;

  /// No description provided for @profileMyDonations.
  ///
  /// In en, this message translates to:
  /// **'My donations'**
  String get profileMyDonations;

  /// No description provided for @donationStatusRefunded.
  ///
  /// In en, this message translates to:
  /// **'Refunded'**
  String get donationStatusRefunded;

  /// No description provided for @historyTitle.
  ///
  /// In en, this message translates to:
  /// **'My donations.. stories of good'**
  String get historyTitle;

  /// No description provided for @historyAll.
  ///
  /// In en, this message translates to:
  /// **'All donations'**
  String get historyAll;

  /// No description provided for @historyFilterStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get historyFilterStatus;

  /// No description provided for @historyFilterTitle.
  ///
  /// In en, this message translates to:
  /// **'Filter by status'**
  String get historyFilterTitle;

  /// No description provided for @historySummary.
  ///
  /// In en, this message translates to:
  /// **'Confirmed total {total} · {count, plural, =1{1 donation} other{{count} donations}}'**
  String historySummary(String total, int count);

  /// No description provided for @historyEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No donations yet'**
  String get historyEmptyTitle;

  /// No description provided for @historyEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Your donations will appear here.'**
  String get historyEmptyMessage;

  /// No description provided for @historyItemMeta.
  ///
  /// In en, this message translates to:
  /// **'#{number} • {date}'**
  String historyItemMeta(String number, String date);

  /// No description provided for @detailTitle.
  ///
  /// In en, this message translates to:
  /// **'Track your donation'**
  String get detailTitle;

  /// No description provided for @detailJourney.
  ///
  /// In en, this message translates to:
  /// **'Your donation journey'**
  String get detailJourney;

  /// No description provided for @detailCharityLine.
  ///
  /// In en, this message translates to:
  /// **'Ahl Al Khair charity • Case #{code}'**
  String detailCharityLine(String code);

  /// No description provided for @detailPaidLine.
  ///
  /// In en, this message translates to:
  /// **'Paid with {method} • {date}'**
  String detailPaidLine(String method, String date);

  /// No description provided for @detailQuestion.
  ///
  /// In en, this message translates to:
  /// **'I have a question about this donation'**
  String get detailQuestion;

  /// No description provided for @detailDownload.
  ///
  /// In en, this message translates to:
  /// **'Download receipt'**
  String get detailDownload;

  /// No description provided for @detailShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get detailShare;

  /// No description provided for @timelineCreated.
  ///
  /// In en, this message translates to:
  /// **'Donation created'**
  String get timelineCreated;

  /// No description provided for @timelineDone.
  ///
  /// In en, this message translates to:
  /// **'Paid securely'**
  String get timelineDone;

  /// No description provided for @timelineReceived.
  ///
  /// In en, this message translates to:
  /// **'Charity confirmed receipt'**
  String get timelineReceived;

  /// No description provided for @timelineDelivered.
  ///
  /// In en, this message translates to:
  /// **'Support delivered to the beneficiary'**
  String get timelineDelivered;

  /// No description provided for @timelineDeliveredNext.
  ///
  /// In en, this message translates to:
  /// **'Next step • we will notify you'**
  String get timelineDeliveredNext;

  /// No description provided for @timelineAwaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting for the payment provider'**
  String get timelineAwaiting;

  /// No description provided for @timelineAwaitingHint.
  ///
  /// In en, this message translates to:
  /// **'We will notify you once it is confirmed'**
  String get timelineAwaitingHint;

  /// No description provided for @timelineFailed.
  ///
  /// In en, this message translates to:
  /// **'Payment was declined'**
  String get timelineFailed;

  /// No description provided for @timelineRefunded.
  ///
  /// In en, this message translates to:
  /// **'Amount refunded'**
  String get timelineRefunded;

  /// No description provided for @notificationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationsTitle;

  /// No description provided for @notificationsMarkAll.
  ///
  /// In en, this message translates to:
  /// **'Mark all as read'**
  String get notificationsMarkAll;

  /// No description provided for @notificationsNewCount.
  ///
  /// In en, this message translates to:
  /// **'{count} new'**
  String notificationsNewCount(int count);

  /// No description provided for @notificationsToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get notificationsToday;

  /// No description provided for @notificationsEarlier.
  ///
  /// In en, this message translates to:
  /// **'Earlier'**
  String get notificationsEarlier;

  /// No description provided for @notificationsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'You are all caught up'**
  String get notificationsEmptyTitle;

  /// No description provided for @notificationsEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'New notifications will show up here.'**
  String get notificationsEmptyMessage;

  /// No description provided for @notificationsDismiss.
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get notificationsDismiss;

  /// No description provided for @timeNow.
  ///
  /// In en, this message translates to:
  /// **'Just now'**
  String get timeNow;

  /// No description provided for @timeMinutesAgo.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 minute ago} other{{count} minutes ago}}'**
  String timeMinutesAgo(int count);

  /// No description provided for @timeHoursAgo.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 hour ago} other{{count} hours ago}}'**
  String timeHoursAgo(int count);

  /// No description provided for @pushView.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get pushView;

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'My account and impact'**
  String get profileTitle;

  /// No description provided for @profileRoleDonor.
  ///
  /// In en, this message translates to:
  /// **'Donor'**
  String get profileRoleDonor;

  /// No description provided for @profileRoleVolunteer.
  ///
  /// In en, this message translates to:
  /// **'Volunteer'**
  String get profileRoleVolunteer;

  /// No description provided for @profileStatDonated.
  ///
  /// In en, this message translates to:
  /// **'EGP donated'**
  String get profileStatDonated;

  /// No description provided for @profileStatCases.
  ///
  /// In en, this message translates to:
  /// **'Cases'**
  String get profileStatCases;

  /// No description provided for @profileStatHours.
  ///
  /// In en, this message translates to:
  /// **'Volunteer hours'**
  String get profileStatHours;

  /// No description provided for @profileMenuDonationsHint.
  ///
  /// In en, this message translates to:
  /// **'Follow every donation\'s journey'**
  String get profileMenuDonationsHint;

  /// No description provided for @profileMenuEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get profileMenuEdit;

  /// No description provided for @profileMenuEditHint.
  ///
  /// In en, this message translates to:
  /// **'Name and contact details'**
  String get profileMenuEditHint;

  /// No description provided for @profileMenuSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get profileMenuSettings;

  /// No description provided for @profileMenuSettingsHint.
  ///
  /// In en, this message translates to:
  /// **'Language, appearance and privacy'**
  String get profileMenuSettingsHint;

  /// No description provided for @profileThanks.
  ///
  /// In en, this message translates to:
  /// **'Your presence with Kheir makes good grow. Thank you!'**
  String get profileThanks;

  /// No description provided for @editPhotoTitle.
  ///
  /// In en, this message translates to:
  /// **'A picture that represents you'**
  String get editPhotoTitle;

  /// No description provided for @editPhotoHint.
  ///
  /// In en, this message translates to:
  /// **'Change or remove the photo • optional'**
  String get editPhotoHint;

  /// No description provided for @editEmailLocked.
  ///
  /// In en, this message translates to:
  /// **'Your email can\'t be changed from here.'**
  String get editEmailLocked;

  /// No description provided for @editSave.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get editSave;

  /// No description provided for @editSaved.
  ///
  /// In en, this message translates to:
  /// **'Changes saved'**
  String get editSaved;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsAppPrefs.
  ///
  /// In en, this message translates to:
  /// **'App preferences'**
  String get settingsAppPrefs;

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// No description provided for @settingsLanguageSystem.
  ///
  /// In en, this message translates to:
  /// **'Phone language'**
  String get settingsLanguageSystem;

  /// No description provided for @settingsLanguageSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose language'**
  String get settingsLanguageSheetTitle;

  /// No description provided for @settingsTheme.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get settingsTheme;

  /// No description provided for @settingsThemeSystem.
  ///
  /// In en, this message translates to:
  /// **'Same as phone'**
  String get settingsThemeSystem;

  /// No description provided for @settingsThemeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get settingsThemeLight;

  /// No description provided for @settingsThemeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get settingsThemeDark;

  /// No description provided for @settingsThemeSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose appearance'**
  String get settingsThemeSheetTitle;

  /// No description provided for @settingsNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notification preferences'**
  String get settingsNotifications;

  /// No description provided for @settingsNotificationsHint.
  ///
  /// In en, this message translates to:
  /// **'Donations, cases and urgent needs'**
  String get settingsNotificationsHint;

  /// No description provided for @settingsHelpSection.
  ///
  /// In en, this message translates to:
  /// **'Privacy and help'**
  String get settingsHelpSection;

  /// No description provided for @settingsAbout.
  ///
  /// In en, this message translates to:
  /// **'About Kheir'**
  String get settingsAbout;

  /// No description provided for @settingsTerms.
  ///
  /// In en, this message translates to:
  /// **'Terms of use'**
  String get settingsTerms;

  /// No description provided for @settingsPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get settingsPrivacy;

  /// No description provided for @settingsHelp.
  ///
  /// In en, this message translates to:
  /// **'Help and contact'**
  String get settingsHelp;

  /// No description provided for @settingsAccountSection.
  ///
  /// In en, this message translates to:
  /// **'Account management'**
  String get settingsAccountSection;

  /// No description provided for @settingsDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get settingsDelete;

  /// No description provided for @settingsVersion.
  ///
  /// In en, this message translates to:
  /// **'Kheir • Version {version}'**
  String settingsVersion(String version);

  /// No description provided for @logoutConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Log out?'**
  String get logoutConfirmTitle;

  /// No description provided for @logoutConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'You will need to sign in again to use your account.'**
  String get logoutConfirmMessage;

  /// No description provided for @logoutStay.
  ///
  /// In en, this message translates to:
  /// **'Stay signed in'**
  String get logoutStay;

  /// No description provided for @deleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete account permanently?'**
  String get deleteTitle;

  /// No description provided for @deleteWarning.
  ///
  /// In en, this message translates to:
  /// **'This can\'t be undone once confirmed.'**
  String get deleteWarning;

  /// No description provided for @deleteBody.
  ///
  /// In en, this message translates to:
  /// **'Your profile, activity and volunteering requests will be deleted. Donation records required by law are kept without unnecessary identifying details.'**
  String get deleteBody;

  /// No description provided for @deleteConfirmLabel.
  ///
  /// In en, this message translates to:
  /// **'To confirm, type “{word}”'**
  String deleteConfirmLabel(String word);

  /// No description provided for @deleteConfirmWord.
  ///
  /// In en, this message translates to:
  /// **'delete'**
  String get deleteConfirmWord;

  /// No description provided for @deleteConfirmButton.
  ///
  /// In en, this message translates to:
  /// **'Confirm account deletion'**
  String get deleteConfirmButton;

  /// No description provided for @deleteKeepButton.
  ///
  /// In en, this message translates to:
  /// **'Keep my account'**
  String get deleteKeepButton;

  /// No description provided for @notifPrefsNotice.
  ///
  /// In en, this message translates to:
  /// **'Essential payment and security notifications are always on to protect your account.'**
  String get notifPrefsNotice;

  /// No description provided for @notifPrefDonations.
  ///
  /// In en, this message translates to:
  /// **'Donation confirmations'**
  String get notifPrefDonations;

  /// No description provided for @notifPrefDonationsHint.
  ///
  /// In en, this message translates to:
  /// **'Payment completion and charity receipt confirmation'**
  String get notifPrefDonationsHint;

  /// No description provided for @notifPrefCaseUpdates.
  ///
  /// In en, this message translates to:
  /// **'Case updates'**
  String get notifPrefCaseUpdates;

  /// No description provided for @notifPrefCaseUpdatesHint.
  ///
  /// In en, this message translates to:
  /// **'Cases you supported and how the support reached them'**
  String get notifPrefCaseUpdatesHint;

  /// No description provided for @notifPrefUrgent.
  ///
  /// In en, this message translates to:
  /// **'New urgent cases'**
  String get notifPrefUrgent;

  /// No description provided for @notifPrefUrgentHint.
  ///
  /// In en, this message translates to:
  /// **'Suggestions based on your interests'**
  String get notifPrefUrgentHint;

  /// No description provided for @notifPrefVolunteering.
  ///
  /// In en, this message translates to:
  /// **'Volunteering opportunities'**
  String get notifPrefVolunteering;

  /// No description provided for @notifPrefVolunteeringHint.
  ///
  /// In en, this message translates to:
  /// **'Request approvals and event times'**
  String get notifPrefVolunteeringHint;

  /// No description provided for @notifPrefEmail.
  ///
  /// In en, this message translates to:
  /// **'Email messages'**
  String get notifPrefEmail;

  /// No description provided for @notifPrefEmailHint.
  ///
  /// In en, this message translates to:
  /// **'A monthly summary of your impact'**
  String get notifPrefEmailHint;

  /// No description provided for @notifPrefsSave.
  ///
  /// In en, this message translates to:
  /// **'Save preferences'**
  String get notifPrefsSave;

  /// No description provided for @notifPrefsSaved.
  ///
  /// In en, this message translates to:
  /// **'Preferences saved'**
  String get notifPrefsSaved;

  /// No description provided for @aboutDescription.
  ///
  /// In en, this message translates to:
  /// **'Kheir connects people who want to do good with verified charity cases and volunteering opportunities across Egypt.'**
  String get aboutDescription;

  /// No description provided for @aboutCharityLine.
  ///
  /// In en, this message translates to:
  /// **'In partnership with Ahl Al Khair charity'**
  String get aboutCharityLine;

  /// No description provided for @termsTitle1.
  ///
  /// In en, this message translates to:
  /// **'Using the app'**
  String get termsTitle1;

  /// No description provided for @termsBody1.
  ///
  /// In en, this message translates to:
  /// **'Kheir lets you donate to verified cases and join volunteering opportunities. Please use it honestly and lawfully.'**
  String get termsBody1;

  /// No description provided for @termsTitle2.
  ///
  /// In en, this message translates to:
  /// **'Donations and refunds'**
  String get termsTitle2;

  /// No description provided for @termsBody2.
  ///
  /// In en, this message translates to:
  /// **'Donations go to the charity running the case. A donation that fails or is refunded is returned through the same payment method.'**
  String get termsBody2;

  /// No description provided for @termsTitle3.
  ///
  /// In en, this message translates to:
  /// **'Your account'**
  String get termsTitle3;

  /// No description provided for @termsBody3.
  ///
  /// In en, this message translates to:
  /// **'You are responsible for keeping your password safe. You can delete your account at any time from Settings.'**
  String get termsBody3;

  /// No description provided for @privacyTitle1.
  ///
  /// In en, this message translates to:
  /// **'What we collect'**
  String get privacyTitle1;

  /// No description provided for @privacyBody1.
  ///
  /// In en, this message translates to:
  /// **'Your name, email, phone number and your donation and volunteering activity, so we can run your account and send receipts.'**
  String get privacyBody1;

  /// No description provided for @privacyTitle2.
  ///
  /// In en, this message translates to:
  /// **'How we use it'**
  String get privacyTitle2;

  /// No description provided for @privacyBody2.
  ///
  /// In en, this message translates to:
  /// **'To process donations, confirm them with the charity and send the notifications you choose. We never store card details.'**
  String get privacyBody2;

  /// No description provided for @privacyTitle3.
  ///
  /// In en, this message translates to:
  /// **'Your choices'**
  String get privacyTitle3;

  /// No description provided for @privacyBody3.
  ///
  /// In en, this message translates to:
  /// **'You can change your details, choose which notifications you receive, and delete your account from Settings.'**
  String get privacyBody3;

  /// No description provided for @helpFaqTitle.
  ///
  /// In en, this message translates to:
  /// **'Frequently asked questions'**
  String get helpFaqTitle;

  /// No description provided for @helpQuestion1.
  ///
  /// In en, this message translates to:
  /// **'How do I track my donation?'**
  String get helpQuestion1;

  /// No description provided for @helpAnswer1.
  ///
  /// In en, this message translates to:
  /// **'Open Profile, then My donations, and tap a donation to see every step of its journey.'**
  String get helpAnswer1;

  /// No description provided for @helpQuestion2.
  ///
  /// In en, this message translates to:
  /// **'My payment was deducted but it is still pending'**
  String get helpQuestion2;

  /// No description provided for @helpAnswer2.
  ///
  /// In en, this message translates to:
  /// **'Wait up to 15 minutes, then contact support with your donation number.'**
  String get helpAnswer2;

  /// No description provided for @helpQuestion3.
  ///
  /// In en, this message translates to:
  /// **'Can I donate without showing my name?'**
  String get helpQuestion3;

  /// No description provided for @helpAnswer3.
  ///
  /// In en, this message translates to:
  /// **'Yes. Switch on \"Donate without showing my name\" on the amount screen.'**
  String get helpAnswer3;

  /// No description provided for @helpContactEmail.
  ///
  /// In en, this message translates to:
  /// **'help@kheir.example • test address'**
  String get helpContactEmail;

  /// No description provided for @helpContactHours.
  ///
  /// In en, this message translates to:
  /// **'We reply within a working day • Sat–Thu, 9 AM–5 PM'**
  String get helpContactHours;

  /// No description provided for @forgotHeading.
  ///
  /// In en, this message translates to:
  /// **'We will get you back in'**
  String get forgotHeading;

  /// No description provided for @forgotSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter your registered email and we will send you a secure recovery code.'**
  String get forgotSubtitle;

  /// No description provided for @forgotNotice.
  ///
  /// In en, this message translates to:
  /// **'If the email is registered, the code arrives within a minute.'**
  String get forgotNotice;

  /// No description provided for @forgotBackToLogin.
  ///
  /// In en, this message translates to:
  /// **'Back to log in'**
  String get forgotBackToLogin;

  /// No description provided for @forgotSend.
  ///
  /// In en, this message translates to:
  /// **'Send recovery code'**
  String get forgotSend;

  /// No description provided for @resetTitle.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get resetTitle;

  /// No description provided for @resetHeading.
  ///
  /// In en, this message translates to:
  /// **'New security for your account'**
  String get resetHeading;

  /// No description provided for @resetSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a strong password that is different from the old one.'**
  String get resetSubtitle;

  /// No description provided for @resetNewPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get resetNewPasswordLabel;

  /// No description provided for @resetConfirmLabel.
  ///
  /// In en, this message translates to:
  /// **'Confirm new password'**
  String get resetConfirmLabel;

  /// No description provided for @resetPasswordStrong.
  ///
  /// In en, this message translates to:
  /// **'Strong ✓ • 8 characters, an uppercase letter, a number and a symbol'**
  String get resetPasswordStrong;

  /// No description provided for @resetNotice.
  ///
  /// In en, this message translates to:
  /// **'After saving, you will be asked to sign in again on all your devices.'**
  String get resetNotice;

  /// No description provided for @resetSave.
  ///
  /// In en, this message translates to:
  /// **'Save password'**
  String get resetSave;

  /// No description provided for @resetSuccess.
  ///
  /// In en, this message translates to:
  /// **'Password changed. Sign in with your new password.'**
  String get resetSuccess;

  /// No description provided for @assistantTitle.
  ///
  /// In en, this message translates to:
  /// **'Kheir Assistant'**
  String get assistantTitle;

  /// No description provided for @assistantSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Powered by AI • with you in Kheir'**
  String get assistantSubtitle;

  /// No description provided for @assistantSender.
  ///
  /// In en, this message translates to:
  /// **'Kheir assistant'**
  String get assistantSender;

  /// No description provided for @assistantWelcomeHeading.
  ///
  /// In en, this message translates to:
  /// **'I am with you at every step of good'**
  String get assistantWelcomeHeading;

  /// No description provided for @assistantWelcomeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Ask about your donations, or let me help you find a case that suits you.'**
  String get assistantWelcomeSubtitle;

  /// No description provided for @assistantInputHint.
  ///
  /// In en, this message translates to:
  /// **'Type your question here...'**
  String get assistantInputHint;

  /// No description provided for @assistantThinking.
  ///
  /// In en, this message translates to:
  /// **'Finding the best answer for you…'**
  String get assistantThinking;

  /// No description provided for @assistantPromptDonation.
  ///
  /// In en, this message translates to:
  /// **'Where is my donation?'**
  String get assistantPromptDonation;

  /// No description provided for @assistantPromptRecommend.
  ///
  /// In en, this message translates to:
  /// **'Suggest a case for me to donate to'**
  String get assistantPromptRecommend;

  /// No description provided for @assistantPromptUrgent.
  ///
  /// In en, this message translates to:
  /// **'Show me urgent cases'**
  String get assistantPromptUrgent;

  /// No description provided for @assistantPromptHealth.
  ///
  /// In en, this message translates to:
  /// **'Search for health-support cases'**
  String get assistantPromptHealth;

  /// No description provided for @assistantContactSupport.
  ///
  /// In en, this message translates to:
  /// **'Contact the support team'**
  String get assistantContactSupport;

  /// No description provided for @assistantCanHelpWith.
  ///
  /// In en, this message translates to:
  /// **'I can help with:'**
  String get assistantCanHelpWith;

  /// No description provided for @assistantGreeting.
  ///
  /// In en, this message translates to:
  /// **'Hello {name}! How can I help you today?'**
  String assistantGreeting(String name);

  /// No description provided for @assistantNoDonations.
  ///
  /// In en, this message translates to:
  /// **'You have not made any donations yet. I can suggest a case to start with.'**
  String get assistantNoDonations;

  /// No description provided for @assistantDonationConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Hello {name}! Your {amount} donation to {caseTitle} was received by the charity. Here are the latest details:'**
  String assistantDonationConfirmed(
    String name,
    String amount,
    String caseTitle,
  );

  /// No description provided for @assistantDonationPending.
  ///
  /// In en, this message translates to:
  /// **'Your {amount} donation to {caseTitle} is still waiting for the payment provider\'s confirmation. Here are the details:'**
  String assistantDonationPending(String amount, String caseTitle);

  /// No description provided for @assistantDonationFailed.
  ///
  /// In en, this message translates to:
  /// **'Your {amount} donation to {caseTitle} did not go through, and nothing was charged. Here are the details:'**
  String assistantDonationFailed(String amount, String caseTitle);

  /// No description provided for @assistantDonationRefunded.
  ///
  /// In en, this message translates to:
  /// **'Your {amount} donation to {caseTitle} was refunded. Here are the details:'**
  String assistantDonationRefunded(String amount, String caseTitle);

  /// No description provided for @assistantRecommend.
  ///
  /// In en, this message translates to:
  /// **'I picked this case for you: {caseTitle}. {remaining} is still needed to complete it.'**
  String assistantRecommend(String caseTitle, String remaining);

  /// No description provided for @assistantUrgentIntro.
  ///
  /// In en, this message translates to:
  /// **'Here are the urgent cases that need support right now:'**
  String get assistantUrgentIntro;

  /// No description provided for @assistantHealthIntro.
  ///
  /// In en, this message translates to:
  /// **'Here are health-support cases you may care about:'**
  String get assistantHealthIntro;

  /// No description provided for @assistantNoCases.
  ///
  /// In en, this message translates to:
  /// **'I could not find a matching case right now.'**
  String get assistantNoCases;

  /// No description provided for @assistantConfirmIntro.
  ///
  /// In en, this message translates to:
  /// **'I can start a donation of {amount} to {caseTitle}. Review it first, then continue to payment.'**
  String assistantConfirmIntro(String amount, String caseTitle);

  /// No description provided for @assistantVolunteerSoon.
  ///
  /// In en, this message translates to:
  /// **'Volunteering is not available in the app yet. For now I can help with donations and cases.'**
  String get assistantVolunteerSoon;

  /// No description provided for @assistantMedical.
  ///
  /// In en, this message translates to:
  /// **'I can\'t help with that. I am not a replacement for a doctor and I do not diagnose or give medical advice. Please see a specialist.'**
  String get assistantMedical;

  /// No description provided for @assistantMedicalSafety.
  ///
  /// In en, this message translates to:
  /// **'In a medical emergency, call 123.'**
  String get assistantMedicalSafety;

  /// No description provided for @assistantUnknown.
  ///
  /// In en, this message translates to:
  /// **'I can only help with donations, cases and your Kheir account. Try one of these:'**
  String get assistantUnknown;

  /// No description provided for @assistantError.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get assistantError;

  /// No description provided for @assistantCardHeadline.
  ///
  /// In en, this message translates to:
  /// **'{amount} • {status}'**
  String assistantCardHeadline(String amount, String status);

  /// No description provided for @assistantNextStep.
  ///
  /// In en, this message translates to:
  /// **'Next step: support delivered to the beneficiary'**
  String get assistantNextStep;

  /// No description provided for @assistantViewJourney.
  ///
  /// In en, this message translates to:
  /// **'View donation journey'**
  String get assistantViewJourney;

  /// No description provided for @assistantSource.
  ///
  /// In en, this message translates to:
  /// **'Source: your donation record • updated just now'**
  String get assistantSource;

  /// No description provided for @assistantCaseDetails.
  ///
  /// In en, this message translates to:
  /// **'Case details and donate'**
  String get assistantCaseDetails;

  /// No description provided for @assistantSuggestionNote.
  ///
  /// In en, this message translates to:
  /// **'This is a suggestion. The choice is always yours.'**
  String get assistantSuggestionNote;

  /// No description provided for @assistantReviewConfirm.
  ///
  /// In en, this message translates to:
  /// **'Review and confirm'**
  String get assistantReviewConfirm;

  /// No description provided for @assistantConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Do you want to confirm this operation?'**
  String get assistantConfirmTitle;

  /// No description provided for @assistantConfirmDonation.
  ///
  /// In en, this message translates to:
  /// **'Donation of {amount}'**
  String assistantConfirmDonation(String amount);

  /// No description provided for @assistantConfirmDonor.
  ///
  /// In en, this message translates to:
  /// **'In the name of {name} • via an external payment gateway'**
  String assistantConfirmDonor(String name);

  /// No description provided for @assistantConfirmNote.
  ///
  /// In en, this message translates to:
  /// **'We will open the donation review, then the payment gateway. Nothing is charged until you complete the payment yourself.'**
  String get assistantConfirmNote;

  /// No description provided for @assistantConfirmContinue.
  ///
  /// In en, this message translates to:
  /// **'Confirm and continue to payment'**
  String get assistantConfirmContinue;

  /// No description provided for @assistantCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get assistantCancel;

  /// No description provided for @assistantLimitHeading.
  ///
  /// In en, this message translates to:
  /// **'One minute and we continue'**
  String get assistantLimitHeading;

  /// No description provided for @assistantLimitMessage.
  ///
  /// In en, this message translates to:
  /// **'You reached the temporary message limit. Try again in {time}. Your chat is saved and no payment was made.'**
  String assistantLimitMessage(String time);

  /// No description provided for @assistantLimitButton.
  ///
  /// In en, this message translates to:
  /// **'Sending available in {time}'**
  String assistantLimitButton(String time);

  /// No description provided for @assistantLimitBrowse.
  ///
  /// In en, this message translates to:
  /// **'Browse cases yourself'**
  String get assistantLimitBrowse;

  /// No description provided for @assistantLimitNote.
  ///
  /// In en, this message translates to:
  /// **'You can follow your donations from your account at any time.'**
  String get assistantLimitNote;

  /// No description provided for @assistantHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'My chats with Kheir'**
  String get assistantHistoryTitle;

  /// No description provided for @assistantHistorySearch.
  ///
  /// In en, this message translates to:
  /// **'Search my chats...'**
  String get assistantHistorySearch;

  /// No description provided for @assistantHistoryMeta.
  ///
  /// In en, this message translates to:
  /// **'{time} • {count, plural, =1{1 message} other{{count} messages}}'**
  String assistantHistoryMeta(String time, int count);

  /// No description provided for @assistantHistoryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No chats yet'**
  String get assistantHistoryEmpty;

  /// No description provided for @assistantClearCurrent.
  ///
  /// In en, this message translates to:
  /// **'Clear current chat'**
  String get assistantClearCurrent;

  /// No description provided for @assistantNewChat.
  ///
  /// In en, this message translates to:
  /// **'New chat'**
  String get assistantNewChat;

  /// No description provided for @assistantClearTitle.
  ///
  /// In en, this message translates to:
  /// **'Clear this conversation?'**
  String get assistantClearTitle;

  /// No description provided for @assistantClearMessage.
  ///
  /// In en, this message translates to:
  /// **'The messages will be deleted from this phone. Your donations and account are not affected.'**
  String get assistantClearMessage;

  /// No description provided for @assistantClearConfirm.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get assistantClearConfirm;

  /// No description provided for @assistantCurrentTag.
  ///
  /// In en, this message translates to:
  /// **'Current'**
  String get assistantCurrentTag;

  /// No description provided for @assistantYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get assistantYesterday;

  /// No description provided for @assistantThisWeek.
  ///
  /// In en, this message translates to:
  /// **'This week'**
  String get assistantThisWeek;

  /// No description provided for @assistantRename.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get assistantRename;

  /// No description provided for @assistantRenameTitle.
  ///
  /// In en, this message translates to:
  /// **'Rename chat'**
  String get assistantRenameTitle;

  /// No description provided for @assistantRenameHint.
  ///
  /// In en, this message translates to:
  /// **'Chat name'**
  String get assistantRenameHint;

  /// No description provided for @assistantSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get assistantSave;

  /// No description provided for @assistantDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get assistantDelete;

  /// No description provided for @assistantChatDeleted.
  ///
  /// In en, this message translates to:
  /// **'Chat deleted'**
  String get assistantChatDeleted;

  /// No description provided for @assistantUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get assistantUndo;

  /// No description provided for @assistantDeleteAll.
  ///
  /// In en, this message translates to:
  /// **'Delete all chats'**
  String get assistantDeleteAll;

  /// No description provided for @assistantDeleteAllTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete all chats?'**
  String get assistantDeleteAllTitle;

  /// No description provided for @assistantDeleteAllMessage.
  ///
  /// In en, this message translates to:
  /// **'Every conversation will be deleted from this phone. Your donations and account are not affected.'**
  String get assistantDeleteAllMessage;

  /// No description provided for @assistantHistoryEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Your conversations with the assistant will appear here.'**
  String get assistantHistoryEmptyMessage;

  /// No description provided for @assistantStartChat.
  ///
  /// In en, this message translates to:
  /// **'Start a chat'**
  String get assistantStartChat;

  /// No description provided for @assistantTopicDonation.
  ///
  /// In en, this message translates to:
  /// **'Donation {id}'**
  String assistantTopicDonation(String id);

  /// No description provided for @assistantTopicRecommend.
  ///
  /// In en, this message translates to:
  /// **'Case suggestion'**
  String get assistantTopicRecommend;

  /// No description provided for @assistantTopicUrgent.
  ///
  /// In en, this message translates to:
  /// **'Urgent cases'**
  String get assistantTopicUrgent;

  /// No description provided for @assistantTopicHealth.
  ///
  /// In en, this message translates to:
  /// **'Health cases'**
  String get assistantTopicHealth;

  /// No description provided for @assistantTopicDonate.
  ///
  /// In en, this message translates to:
  /// **'Donation of {amount}'**
  String assistantTopicDonate(String amount);

  /// No description provided for @assistantTopicVolunteer.
  ///
  /// In en, this message translates to:
  /// **'Volunteering'**
  String get assistantTopicVolunteer;

  /// No description provided for @assistantTopicMedical.
  ///
  /// In en, this message translates to:
  /// **'Health question'**
  String get assistantTopicMedical;

  /// No description provided for @settingsDiagnostics.
  ///
  /// In en, this message translates to:
  /// **'Diagnostics'**
  String get settingsDiagnostics;

  /// No description provided for @settingsDeveloperUnlocked.
  ///
  /// In en, this message translates to:
  /// **'Developer tools unlocked'**
  String get settingsDeveloperUnlocked;

  /// No description provided for @settingsDeveloperTaps.
  ///
  /// In en, this message translates to:
  /// **'{count} more taps to unlock developer tools'**
  String settingsDeveloperTaps(int count);

  /// No description provided for @stateErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get stateErrorTitle;

  /// No description provided for @stateOfflineTitle.
  ///
  /// In en, this message translates to:
  /// **'No internet connection'**
  String get stateOfflineTitle;

  /// No description provided for @stateHelpCode.
  ///
  /// In en, this message translates to:
  /// **'Help code: {code} • try again in a moment'**
  String stateHelpCode(String code);

  /// No description provided for @casesClearFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear filters'**
  String get casesClearFilters;

  /// No description provided for @historyBrowseCases.
  ///
  /// In en, this message translates to:
  /// **'Browse cases'**
  String get historyBrowseCases;

  /// No description provided for @offlineBanner.
  ///
  /// In en, this message translates to:
  /// **'You are offline. Some things will not work until you reconnect.'**
  String get offlineBanner;

  /// No description provided for @updateTitle.
  ///
  /// In en, this message translates to:
  /// **'Update Kheir to continue'**
  String get updateTitle;

  /// No description provided for @updateMessage.
  ///
  /// In en, this message translates to:
  /// **'This version is no longer supported. Please update to keep your donations and account safe.'**
  String get updateMessage;

  /// No description provided for @updateButton.
  ///
  /// In en, this message translates to:
  /// **'Update now'**
  String get updateButton;

  /// No description provided for @updateVersion.
  ///
  /// In en, this message translates to:
  /// **'Your version {current} • required {minimum}'**
  String updateVersion(String current, String minimum);

  /// No description provided for @sessionExpiredHeading.
  ///
  /// In en, this message translates to:
  /// **'Your session has ended'**
  String get sessionExpiredHeading;

  /// No description provided for @sessionExpiredMessage.
  ///
  /// In en, this message translates to:
  /// **'For your security, please sign in again. Nothing was lost: your data and donations are safe.'**
  String get sessionExpiredMessage;

  /// No description provided for @sessionExpiredButton.
  ///
  /// In en, this message translates to:
  /// **'Sign in again'**
  String get sessionExpiredButton;

  /// No description provided for @filtersButton.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get filtersButton;

  /// No description provided for @filtersCasesTitle.
  ///
  /// In en, this message translates to:
  /// **'Filter cases'**
  String get filtersCasesTitle;

  /// No description provided for @filtersCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get filtersCategory;

  /// No description provided for @filtersPriority.
  ///
  /// In en, this message translates to:
  /// **'Priority'**
  String get filtersPriority;

  /// No description provided for @filtersAllCases.
  ///
  /// In en, this message translates to:
  /// **'All cases'**
  String get filtersAllCases;

  /// No description provided for @filtersUrgentOnly.
  ///
  /// In en, this message translates to:
  /// **'Urgent only'**
  String get filtersUrgentOnly;

  /// No description provided for @filtersFunding.
  ///
  /// In en, this message translates to:
  /// **'Funding status'**
  String get filtersFunding;

  /// No description provided for @filtersActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get filtersActive;

  /// No description provided for @filtersMaxRemaining.
  ///
  /// In en, this message translates to:
  /// **'Remaining amount up to'**
  String get filtersMaxRemaining;

  /// No description provided for @filtersAnyAmount.
  ///
  /// In en, this message translates to:
  /// **'Any amount'**
  String get filtersAnyAmount;

  /// No description provided for @filtersShowResults.
  ///
  /// In en, this message translates to:
  /// **'Show results'**
  String get filtersShowResults;

  /// No description provided for @filtersShowCases.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No cases match} =1{Show 1 case} other{Show {count} cases}}'**
  String filtersShowCases(int count);

  /// No description provided for @filtersDonationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Filter donations'**
  String get filtersDonationsTitle;

  /// No description provided for @filtersDonationStatus.
  ///
  /// In en, this message translates to:
  /// **'Donation status'**
  String get filtersDonationStatus;

  /// No description provided for @filtersFromDate.
  ///
  /// In en, this message translates to:
  /// **'From date'**
  String get filtersFromDate;

  /// No description provided for @filtersToDate.
  ///
  /// In en, this message translates to:
  /// **'To date'**
  String get filtersToDate;

  /// No description provided for @filtersSelectDate.
  ///
  /// In en, this message translates to:
  /// **'Select a date'**
  String get filtersSelectDate;

  /// No description provided for @filtersShowDonations.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No donations match} =1{Show 1 donation} other{Show {count} donations}}'**
  String filtersShowDonations(int count);

  /// No description provided for @caseDonateLabel.
  ///
  /// In en, this message translates to:
  /// **'Help complete this case'**
  String get caseDonateLabel;

  /// No description provided for @caseDonateCaption.
  ///
  /// In en, this message translates to:
  /// **'{remaining} still needed'**
  String caseDonateCaption(String remaining);

  /// No description provided for @caseStoryTitle.
  ///
  /// In en, this message translates to:
  /// **'In their own words'**
  String get caseStoryTitle;

  /// No description provided for @guestBrowse.
  ///
  /// In en, this message translates to:
  /// **'Browse without an account'**
  String get guestBrowse;

  /// No description provided for @guestGateTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to continue'**
  String get guestGateTitle;

  /// No description provided for @guestGateMessage.
  ///
  /// In en, this message translates to:
  /// **'Create a free account or log in to donate. Browsing cases never needs an account.'**
  String get guestGateMessage;

  /// No description provided for @guestNotNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get guestNotNow;

  /// No description provided for @guestCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Be part of the story'**
  String get guestCardTitle;

  /// No description provided for @guestCardMessage.
  ///
  /// In en, this message translates to:
  /// **'Create an account to donate, follow every donation and see your impact.'**
  String get guestCardMessage;

  /// No description provided for @guestProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'Join Kheir'**
  String get guestProfileTitle;

  /// No description provided for @homeGreetingGuest.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Kheir'**
  String get homeGreetingGuest;

  /// No description provided for @assistantGuestDonation.
  ///
  /// In en, this message translates to:
  /// **'To see your donations you need to sign in first. I can still help you find a case.'**
  String get assistantGuestDonation;

  /// No description provided for @assistantSignIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in or create an account'**
  String get assistantSignIn;

  /// No description provided for @onboardingWelcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Kheir'**
  String get onboardingWelcome;

  /// No description provided for @onboardingSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get onboardingSkip;

  /// No description provided for @onboardingNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get onboardingNext;

  /// No description provided for @onboardingCaption1.
  ///
  /// In en, this message translates to:
  /// **'A verified case.. and new hope'**
  String get onboardingCaption1;

  /// No description provided for @onboardingTitle1.
  ///
  /// In en, this message translates to:
  /// **'Good is closer than you think'**
  String get onboardingTitle1;

  /// No description provided for @onboardingBody1.
  ///
  /// In en, this message translates to:
  /// **'Cases verified by trusted charities. Pick a cause close to your heart and start a story of good.'**
  String get onboardingBody1;

  /// No description provided for @onboardingCaption2.
  ///
  /// In en, this message translates to:
  /// **'Your kheir is in safe hands'**
  String get onboardingCaption2;

  /// No description provided for @onboardingTitle2.
  ///
  /// In en, this message translates to:
  /// **'Give safely.. and relax'**
  String get onboardingTitle2;

  /// No description provided for @onboardingBody2.
  ///
  /// In en, this message translates to:
  /// **'Secure payment methods and clear details for every case. Your card details are never stored with us.'**
  String get onboardingBody2;

  /// No description provided for @onboardingCaption3.
  ///
  /// In en, this message translates to:
  /// **'Every donation.. a story that continues'**
  String get onboardingCaption3;

  /// No description provided for @onboardingTitle3.
  ///
  /// In en, this message translates to:
  /// **'See the impact of every contribution'**
  String get onboardingTitle3;

  /// No description provided for @onboardingBody3.
  ///
  /// In en, this message translates to:
  /// **'From your first donation until the support arrives, follow every step and see how you changed someone\'s life.'**
  String get onboardingBody3;

  /// No description provided for @guestSignUp.
  ///
  /// In en, this message translates to:
  /// **'Sign up'**
  String get guestSignUp;

  /// No description provided for @thanksTitle.
  ///
  /// In en, this message translates to:
  /// **'Thank-you messages'**
  String get thanksTitle;

  /// No description provided for @thanksProfileHint.
  ///
  /// In en, this message translates to:
  /// **'Notes from the people you helped'**
  String get thanksProfileHint;

  /// No description provided for @thanksEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No thank-you messages yet'**
  String get thanksEmptyTitle;

  /// No description provided for @thanksEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'When someone you helped says thank you, their message will appear here.'**
  String get thanksEmptyMessage;

  /// No description provided for @thanksNotFound.
  ///
  /// In en, this message translates to:
  /// **'This message is no longer available'**
  String get thanksNotFound;

  /// No description provided for @thanksHomeTitle.
  ///
  /// In en, this message translates to:
  /// **'{name} sent you a thank-you'**
  String thanksHomeTitle(String name);

  /// No description provided for @thanksRoleBeneficiary.
  ///
  /// In en, this message translates to:
  /// **'Beneficiary'**
  String get thanksRoleBeneficiary;

  /// No description provided for @thanksRoleFamily.
  ///
  /// In en, this message translates to:
  /// **'Family'**
  String get thanksRoleFamily;

  /// No description provided for @thanksRoleCharity.
  ///
  /// In en, this message translates to:
  /// **'Charity team'**
  String get thanksRoleCharity;

  /// No description provided for @thanksAboutCase.
  ///
  /// In en, this message translates to:
  /// **'About this case'**
  String get thanksAboutCase;

  /// No description provided for @thanksViewCase.
  ///
  /// In en, this message translates to:
  /// **'View the case'**
  String get thanksViewCase;

  /// No description provided for @thanksViewDonation.
  ///
  /// In en, this message translates to:
  /// **'View your donation'**
  String get thanksViewDonation;

  /// No description provided for @thanksFooter.
  ///
  /// In en, this message translates to:
  /// **'Thank you for being part of the story.'**
  String get thanksFooter;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
