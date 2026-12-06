import 'dart:async';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';

/// A push message, reduced to what the app uses.
class PushMessage {
  const PushMessage({
    required this.title,
    required this.body,
    required this.data,
  });

  final String title;
  final String body;

  /// The custom data sent with the message (all values are text).
  final Map<String, String> data;

  /// donation_confirmed, volunteer_accepted, urgent_case or case_update.
  String? get type => data['type'];

  String? get donationId => data['donation_id'];

  String? get caseId => data['case_id'];

  /// A short code shown next to the time in the notifications list.
  String? get reference => data['reference'];
}

/// Everything about Firebase Cloud Messaging in one place: the device token,
/// the permission, and messages arriving while the app is open, or tapped
/// from the notification tray.
class PushService {
  PushService(this._messaging);

  final FirebaseMessaging _messaging;

  final StreamController<PushMessage> _foreground =
      StreamController<PushMessage>.broadcast();
  final StreamController<PushMessage> _opened =
      StreamController<PushMessage>.broadcast();

  Future<void>? _init;
  PushMessage? _initialMessage;

  /// A message that arrived while the app is open.
  Stream<PushMessage> get foreground => _foreground.stream;

  /// A notification the person tapped while the app was in the background.
  Stream<PushMessage> get opened => _opened.stream;

  /// Starts listening. Safe to call more than once.
  Future<void> init() => _init ??= _start();

  Future<void> _start() async {
    FirebaseMessaging.onMessage.listen(
      (message) => _foreground.add(_convert(message)),
    );
    FirebaseMessaging.onMessageOpenedApp.listen(
      (message) => _opened.add(_convert(message)),
    );

    try {
      final initial = await _messaging.getInitialMessage();
      if (initial != null) _initialMessage = _convert(initial);
    } on Exception catch (_) {
      // Push is optional, so a failure here must not stop the app.
    }

    // Debug builds only: print the token so a test message can be sent from
    // the Firebase console. This code is removed from release builds.
    if (kDebugMode) {
      debugPrint('FCM token: ${await getToken()}');
      _messaging.onTokenRefresh.listen(
        (token) => debugPrint('FCM token refreshed: $token'),
      );
    }
  }

  /// The notification that opened the app from a closed state, if any.
  /// It can be taken only once.
  Future<PushMessage?> takeInitialMessage() async {
    await init();
    final message = _initialMessage;
    _initialMessage = null;
    return message;
  }

  /// Asks for notification permission, but only if the person was never
  /// asked. Android 12 and older allow notifications without asking.
  Future<void> requestPermissionIfNeeded() async {
    try {
      final settings = await _messaging.getNotificationSettings();
      if (settings.authorizationStatus == AuthorizationStatus.notDetermined) {
        await _messaging.requestPermission();
      }
    } on Exception catch (_) {
      // Notifications are optional.
    }
  }

  /// The device token, or null when it can't be had (no Google Play
  /// services, offline). It gives up after a few seconds so login never waits.
  Future<String?> getToken() async {
    try {
      return await _messaging.getToken().timeout(const Duration(seconds: 3));
    } on Exception catch (_) {
      return null;
    }
  }

  /// Removes this phone's token, so the next person to sign in on it does not
  /// receive the previous person's notifications.
  Future<void> deleteToken() async {
    try {
      await _messaging.deleteToken();
    } on Exception catch (_) {
      // Ignored on purpose.
    }
  }

  PushMessage _convert(RemoteMessage message) {
    final data = message.data.map(
      (key, value) => MapEntry(key, '$value'),
    );
    return PushMessage(
      title: message.notification?.title ?? data['title'] ?? '',
      body: message.notification?.body ?? data['body'] ?? '',
      data: data,
    );
  }
}