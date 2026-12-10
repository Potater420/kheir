import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter/foundation.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../config/app_config.dart';

class UpdateInfo {
  const UpdateInfo({
    required this.updateRequired,
    required this.currentVersion,
    required this.minimumVersion,
    required this.storeUrl,
  });

  final bool updateRequired;
  final String currentVersion;
  final String minimumVersion;
  final String storeUrl;
}

/// Reads the oldest allowed app version from Firebase Remote Config. You
/// change it in the Firebase console, with no backend and no new release.
class UpdateService {
  UpdateService(this._remoteConfig);

  final FirebaseRemoteConfig _remoteConfig;

  static const _minVersionKey = 'min_app_version';
  static const _storeUrlKey = 'store_url';

  Future<UpdateInfo> check() async {
    try {
      await _remoteConfig.setConfigSettings(
        RemoteConfigSettings(
          fetchTimeout: const Duration(seconds: 10),
          // Debug builds always fetch, so a change shows right away.
          minimumFetchInterval:
              kDebugMode ? Duration.zero : const Duration(hours: 1),
        ),
      );
      await _remoteConfig.setDefaults({
        _minVersionKey: '0.0.0',
        _storeUrlKey: AppConfig.storeUrl,
      });
      await _remoteConfig.fetchAndActivate();
    } on Exception catch (_) {
      // Offline or slow: the last known values (or the defaults) are used.
    }

    final package = await PackageInfo.fromPlatform();
    final minimum = _remoteConfig.getString(_minVersionKey);
    final storeUrl = _remoteConfig.getString(_storeUrlKey);

    return UpdateInfo(
      updateRequired: minimum.isNotEmpty && _isOlder(package.version, minimum),
      currentVersion: package.version,
      minimumVersion: minimum,
      storeUrl: storeUrl.isEmpty ? AppConfig.storeUrl : storeUrl,
    );
  }

  /// True when [current] is an older version than [minimum] ("1.2.0" < "1.10.0").
  bool _isOlder(String current, String minimum) {
    List<int> parse(String value) => value
        .split('+')
        .first
        .split('.')
        .map((part) => int.tryParse(part) ?? 0)
        .toList();

    final a = parse(current);
    final b = parse(minimum);
    for (var index = 0; index < 3; index++) {
      final x = index < a.length ? a[index] : 0;
      final y = index < b.length ? b[index] : 0;
      if (x != y) return x < y;
    }
    return false;
  }
}