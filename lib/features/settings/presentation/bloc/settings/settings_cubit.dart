import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/storage/preferences_storage.dart';

/// Which notifications the person wants. Stored on the phone for now. Later
/// these choices can be sent to the backend or mapped to push topics.
class NotificationPrefs extends Equatable {
  const NotificationPrefs({
    this.donations = true,
    this.caseUpdates = true,
    this.urgentCases = false,
    this.volunteering = true,
    this.email = false,
  });

  final bool donations;
  final bool caseUpdates;
  final bool urgentCases;
  final bool volunteering;
  final bool email;

  NotificationPrefs copyWith({
    bool? donations,
    bool? caseUpdates,
    bool? urgentCases,
    bool? volunteering,
    bool? email,
  }) {
    return NotificationPrefs(
      donations: donations ?? this.donations,
      caseUpdates: caseUpdates ?? this.caseUpdates,
      urgentCases: urgentCases ?? this.urgentCases,
      volunteering: volunteering ?? this.volunteering,
      email: email ?? this.email,
    );
  }

  @override
  List<Object?> get props =>
      [donations, caseUpdates, urgentCases, volunteering, email];
}

class SettingsState extends Equatable {
  const SettingsState({
    this.themeMode = ThemeMode.system,
    this.localeCode,
    this.notifications = const NotificationPrefs(),
    this.developerMode = false,
  });

  final ThemeMode themeMode;

  /// 'en', 'ar', or null to follow the phone's language.
  final String? localeCode;
  final NotificationPrefs notifications;

  /// True once the developer tools were unlocked (7 taps on the version).
  final bool developerMode;

  @override
  List<Object?> get props =>
      [themeMode, localeCode, notifications, developerMode];
}

/// App-wide settings. They are read from the phone before the first screen,
/// so the app never flashes the wrong theme or language.
class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit(this._storage) : super(_load(_storage));

  final PreferencesStorage _storage;

  static SettingsState _load(PreferencesStorage storage) {
    return SettingsState(
      themeMode:
          ThemeMode.values.asNameMap()[storage.themeMode] ?? ThemeMode.system,
      localeCode: storage.localeCode,
      notifications: NotificationPrefs(
        donations: storage.notify('donations', fallback: true),
        caseUpdates: storage.notify('case_updates', fallback: true),
        urgentCases: storage.notify('urgent_cases', fallback: false),
        volunteering: storage.notify('volunteering', fallback: true),
        email: storage.notify('email', fallback: false),
      ),
      developerMode: storage.developerMode,
    );
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    emit(
      SettingsState(
        themeMode: mode,
        localeCode: state.localeCode,
        notifications: state.notifications,
        developerMode: state.developerMode,
      ),
    );
    await _storage.setThemeMode(mode.name);
  }

  Future<void> setLocaleCode(String? code) async {
    emit(
      SettingsState(
        themeMode: state.themeMode,
        localeCode: code,
        notifications: state.notifications,
        developerMode: state.developerMode,
      ),
    );
    await _storage.setLocaleCode(code);
  }

  Future<void> setNotifications(NotificationPrefs prefs) async {
    emit(
      SettingsState(
        themeMode: state.themeMode,
        localeCode: state.localeCode,
        notifications: prefs,
        developerMode: state.developerMode,
      ),
    );
    await _storage.setNotify('donations', value: prefs.donations);
    await _storage.setNotify('case_updates', value: prefs.caseUpdates);
    await _storage.setNotify('urgent_cases', value: prefs.urgentCases);
    await _storage.setNotify('volunteering', value: prefs.volunteering);
    await _storage.setNotify('email', value: prefs.email);
  }

  Future<void> unlockDeveloperMode() async {
    emit(
      SettingsState(
        themeMode: state.themeMode,
        localeCode: state.localeCode,
        notifications: state.notifications,
        developerMode: true,
      ),
    );
    await _storage.setDeveloperMode(value: true);
  }
}