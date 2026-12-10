/// Build-time settings. Override the server with
/// `--dart-define=API_BASE_URL=https://staging.example.com/api/v1`.
abstract final class AppConfig {
  static const String apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://wecare.manfazy.com/api/v1',
  );

  /// The API requires a push token at login. Real FCM arrives in Phase 4.
  static const String pushTokenPlaceholder = 'placeholder-push-token';

  /// Digits in the email verification code. Postman's example is 4 digits and
  /// the Figma OTP screen shows 6. Change this one number to match the server.
  static const int otpLength = 4;
  static const int otpResendSeconds = 60;

  /// Shown in Settings. Keep it in sync with `version:` in pubspec.yaml.
  static const String appVersion = '1.0.0';

  /// The real "delete account" request stays off until you decide to turn it
  /// on, so no real account is lost while testing. Turn it on with
  /// `--dart-define=ALLOW_ACCOUNT_DELETE=true`. The mock ignores it.
  static const bool allowAccountDeletion = bool.fromEnvironment(
    'ALLOW_ACCOUNT_DELETE',
  );

  /// Where the "Update now" button sends people (until the app is published,
  /// this page does not exist yet). Remote Config can override it.
  static const String storeUrl =
      'https://play.google.com/store/apps/details?id=com.potater420.kheir';
}