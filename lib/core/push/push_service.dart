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

/// What the diagnostics screen shows about push.
class PushDiagnostics {
  const PushDiagnostics({
    required this.permission,
    this.token,
    this.tokenUpdatedAt,
    this.sentAt,
    this.sentWasReal,
  });

  final String permission;
  final String? token;
  final DateTime? tokenUpdatedAt;

  /// When a token was last sent to the server (at login or register).
  final DateTime? sentAt;

  /// Whether that was a real token, or the placeholder text.
  final bool? sentWasReal;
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
  final StreamController<void> _changes = StreamController<void>.broadcast();

  static const _quick = Duration(seconds: 3);
  static const _patient = Duration(seconds: 20);

  Future<void>? _init;
  PushMessage? _initialMessage;

  // The last token we know about, kept ready so login never has to wait.
  String? _token;
  DateTime? _tokenUpdatedAt;
  DateTime? _sentAt;
  bool? _sentWasReal;

  /// A message that arrived while the app is open.
  Stream<PushMessage> get foreground => _foreground.stream;

  /// A notification the person tapped while the app was in the background.
  Stream<PushMessage> get opened => _opened.stream;

  /// Fires when the token or its details change.
  Stream<void> get changes => _changes.stream;

  /// Starts listening. Safe to call more than once.
  Future<void> init() => _init ??= _start();

  Future<void> _start() async {
    FirebaseMessaging.onMessage.listen(
      (message) => _foreground.add(_convert(message)),
    );
    FirebaseMessaging.onMessageOpenedApp.listen(
      (message) => _opened.add(_convert(message)),
    );
    _messaging.onTokenRefresh.listen((token) {
      _setToken(token);
      if (kDebugMode) debugPrint('FCM token refreshed: $token');
    });

    try {
      final initial = await _messaging.getInitialMessage();
      if (initial != null) _initialMessage = _convert(initial);
    } on Exception catch (_) {
      // Push is optional, so a failure here must not stop the app.
    }

    // Get the token now (and wait longer than login would), so it is
    // already known when the person signs in.
    unawaited(getToken(timeout: _patient));
  }

  void _setToken(String token) {
    if (token == _token) return;
    _token = token;
    _tokenUpdatedAt = DateTime.now();
    _changes.add(null);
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

  /// Asks Firebase for the token. Debug builds print it, so a test message
  /// can be sent from the Firebase console. This is removed from release
  /// builds.
  Future<String?> getToken({Duration timeout = _quick}) async {
    try {
      final token = await _messaging.getToken().timeout(timeout);
      if (token != null) _setToken(token);
      if (kDebugMode) debugPrint('FCM token: $token');
      return token;
    } on Exception catch (_) {
      return null;
    }
  }

  /// The token to send at login: the one already known, or a quick fetch.
  Future<String?> tokenForLogin() async => _token ?? getToken();

  /// Remembers what was sent to the server, for the diagnostics screen.
  void noteSentToServer({required bool real}) {
    _sentAt = DateTime.now();
    _sentWasReal = real;
    _changes.add(null);
  }

  /// Removes this phone's token, so the next person to sign in on it does not
  /// receive the previous person's notifications. A new one is requested in
  /// the background, ready for the next login.
  Future<void> deleteToken({bool warmUp = true}) async {
    _token = null;
    _tokenUpdatedAt = null;
    try {
      await _messaging.deleteToken();
    } on Exception catch (_) {
      // Ignored on purpose.
    }
    _changes.add(null);
    if (warmUp) unawaited(getToken(timeout: _patient));
  }

  /// Throws the token away and asks for a brand-new one.
  Future<String?> recreateToken() async {
    await deleteToken(warmUp: false);
    return getToken(timeout: _patient);
  }

  Future<PushDiagnostics> diagnostics() async {
    var permission = 'unknown';
    try {
      final settings = await _messaging.getNotificationSettings();
      permission = settings.authorizationStatus.name;
    } on Exception catch (_) {
      // Shown as "unknown".
    }
    return PushDiagnostics(
      permission: permission,
      token: _token,
      tokenUpdatedAt: _tokenUpdatedAt,
      sentAt: _sentAt,
      sentWasReal: _sentWasReal,
    );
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