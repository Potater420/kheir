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
  /// **'Urgent needs, real hope'**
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
