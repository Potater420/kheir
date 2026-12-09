import 'dart:convert';
import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../config/app_config.dart';
import '../network/api_client.dart';
import '../push/push_service.dart';
import '../storage/token_storage.dart';

class DiagnosticsRow {
  const DiagnosticsRow(this.label, this.value);

  final String label;
  final String value;
}

class DiagnosticsSection {
  const DiagnosticsSection(this.title, this.rows);

  final String title;
  final List<DiagnosticsRow> rows;
}

class DiagnosticsReport {
  const DiagnosticsReport({required this.sections, this.pushToken});

  final List<DiagnosticsSection> sections;
  final String? pushToken;

  /// Everything as plain text, to paste into a message.
  String toText({String? serverCheck}) {
    final buffer = StringBuffer('Kheir diagnostics\n');
    for (final section in sections) {
      buffer.writeln('\n== ${section.title} ==');
      for (final row in section.rows) {
        buffer.writeln('${row.label}: ${row.value}');
      }
    }
    if (serverCheck != null) buffer.writeln('\nServer check: $serverCheck');
    return buffer.toString();
  }
}

/// Collects the information shown on the diagnostics screen. It never shows
/// the login tokens, only when they expire.
class DiagnosticsService {
  DiagnosticsService({
    required this.push,
    required this.storage,
    required this.api,
  });

  final PushService push;
  final TokenStorage storage;
  final ApiClient api;

  String _time(DateTime? time) {
    if (time == null) return '-';
    return time.toLocal().toString().split('.').first;
  }

  Future<DiagnosticsReport> collect() async {
    final pushInfo = await push.diagnostics();
    final package = await PackageInfo.fromPlatform();
    final tokens = await storage.readTokens();
    final cachedUser = await storage.readUser();
    final deviceId = await storage.deviceId();

    var phone = 'unknown';
    var system = 'unknown';
    try {
      if (Platform.isAndroid) {
        final info = await DeviceInfoPlugin().androidInfo;
        phone = '${info.manufacturer} ${info.model}'
            '${info.isPhysicalDevice ? '' : ' (emulator)'}';
        system = 'Android ${info.version.release} (SDK ${info.version.sdkInt})';
      }
    } on Exception catch (_) {
      // Shown as "unknown".
    }

    var userLine = 'signed out';
    if (cachedUser != null) {
      try {
        final user = jsonDecode(cachedUser) as Map<String, dynamic>;
        userLine = 'id ${user['id']} • ${user['type']}';
      } on Exception catch (_) {
        userLine = 'unreadable';
      }
    }

    final sent = pushInfo.sentWasReal;
    final now = DateTime.now();
    final locale = PlatformDispatcher.instance.locale;

    return DiagnosticsReport(
      pushToken: pushInfo.token,
      sections: [
        DiagnosticsSection('Push notifications', [
          DiagnosticsRow('Permission', pushInfo.permission),
          DiagnosticsRow('Token length', '${pushInfo.token?.length ?? 0}'),
          DiagnosticsRow('Token obtained', _time(pushInfo.tokenUpdatedAt)),
          DiagnosticsRow(
            'Last sent to server',
            sent == null
                ? 'not sent yet'
                : '${sent ? 'real token' : 'PLACEHOLDER (no token yet)'}'
                    ' at ${_time(pushInfo.sentAt)}',
          ),
        ]),
        DiagnosticsSection('Session', [
          DiagnosticsRow('User', userLine),
          DiagnosticsRow('Device id (imei)', deviceId),
          DiagnosticsRow(
            'Access token expires',
            _time(tokens?.accessExpiresAt),
          ),
          DiagnosticsRow(
            'Needs refresh',
            tokens == null ? '-' : (tokens.accessNeedsRefresh ? 'yes' : 'no'),
          ),
          DiagnosticsRow(
            'Refresh token expires',
            _time(tokens?.refreshExpiresAt),
          ),
        ]),
        DiagnosticsSection('App', [
          DiagnosticsRow('Version', '${package.version} (${package.buildNumber})'),
          DiagnosticsRow('Package', package.packageName),
          const DiagnosticsRow('Build mode', kDebugMode ? 'debug' : 'release'),
          const DiagnosticsRow('Server', AppConfig.apiBaseUrl),
        ]),
        DiagnosticsSection('Device', [
          DiagnosticsRow('Phone', phone),
          DiagnosticsRow('System', system),
          DiagnosticsRow('Phone language', locale.toLanguageTag()),
          DiagnosticsRow(
            'Time zone',
            '${now.timeZoneName} (UTC${now.timeZoneOffset.isNegative ? '' : '+'}'
                '${now.timeZoneOffset.inHours})',
          ),
        ]),
      ],
    );
  }

  /// Calls a public endpoint, to see whether the server answers.
  Future<String> checkServer() async {
    final watch = Stopwatch()..start();
    try {
      final response = await api.plain.get<Object?>('/public/settings');
      return 'OK ${response.statusCode} in ${watch.elapsedMilliseconds} ms';
    } on DioException catch (error) {
      return 'FAILED (${error.response?.statusCode ?? error.type.name}) '
          'after ${watch.elapsedMilliseconds} ms';
    }
  }

  /// Forces a token refresh, to test the refresh flow.
  Future<String> refreshSession() async {
    final result = await api.refresher.refresh();
    return result.name;
  }
}