import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/config/app_config.dart';
import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/localized_messages.dart';
import '../../../../core/widgets/app_buttons.dart';
import '../../../../core/widgets/guest_card.dart';
import '../../../../core/widgets/menu_card.dart';
import '../../../auth/presentation/bloc/auth_session/auth_session_cubit.dart';
import '../../../profile/presentation/bloc/account_actions/account_actions_cubit.dart';
import '../bloc/settings/settings_cubit.dart';
import '../widgets/choice_sheet.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  Future<void> _chooseLanguage(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final cubit = context.read<SettingsCubit>();
    final picked = await showChoiceSheet<String?>(
      context: context,
      title: l10n.settingsLanguageSheetTitle,
      selected: cubit.state.localeCode,
      options: [
        (value: null, label: l10n.settingsLanguageSystem),
        (value: 'en', label: 'English'),
        (value: 'ar', label: 'العربية'),
      ],
    );
    if (picked != null) await cubit.setLocaleCode(picked.value);
  }

  Future<void> _chooseTheme(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final cubit = context.read<SettingsCubit>();
    final picked = await showChoiceSheet<ThemeMode>(
      context: context,
      title: l10n.settingsThemeSheetTitle,
      selected: cubit.state.themeMode,
      options: [
        (value: ThemeMode.system, label: l10n.settingsThemeSystem),
        (value: ThemeMode.light, label: l10n.settingsThemeLight),
        (value: ThemeMode.dark, label: l10n.settingsThemeDark),
      ],
    );
    if (picked != null) await cubit.setThemeMode(picked.value);
  }

  Future<void> _confirmLogout(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final session = context.read<AuthSessionCubit>();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.logoutConfirmTitle),
        content: Text(l10n.logoutConfirmMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.logoutStay),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.logoutButton),
          ),
        ],
      ),
    );
    if (confirmed ?? false) await session.signOut();
  }

  void _confirmDelete(BuildContext context) {
    final cubit = context.read<AccountActionsCubit>();
    final session = context.read<AuthSessionCubit>();
    unawaited(
      showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        builder: (_) => BlocProvider.value(
          value: cubit,
          child: _DeleteAccountSheet(onDeleted: session.signOut),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final isGuest = context.select<AuthSessionCubit, bool>(
      (session) => !session.isSignedIn,
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.settingsTitle),
        centerTitle: false,
        backgroundColor: theme.scaffoldBackgroundColor,
        surfaceTintColor: Colors.transparent,
        scrolledUnderElevation: 0,
      ),
      body: SafeArea(
        child: BlocBuilder<SettingsCubit, SettingsState>(
          builder: (context, settings) {
            final languageLabel = switch (settings.localeCode) {
              'en' => 'English',
              'ar' => 'العربية',
              _ => l10n.settingsLanguageSystem,
            };
            final themeLabel = switch (settings.themeMode) {
              ThemeMode.system => l10n.settingsThemeSystem,
              ThemeMode.light => l10n.settingsThemeLight,
              ThemeMode.dark => l10n.settingsThemeDark,
            };

            return ListView(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.xl,
                AppSpacing.s,
                AppSpacing.xl,
                AppSpacing.xxl,
              ),
              children: [
                Text(
                  l10n.settingsAppPrefs,
                  style: theme.textTheme.titleLarge,
                ),
                const SizedBox(height: AppSpacing.m),
                MenuCard(
                  children: [
                    MenuRow(
                      icon: Icons.translate,
                      title: l10n.settingsLanguage,
                      subtitle: languageLabel,
                      onTap: () => unawaited(_chooseLanguage(context)),
                    ),
                    MenuRow(
                      icon: Icons.dark_mode_outlined,
                      title: l10n.settingsTheme,
                      subtitle: themeLabel,
                      onTap: () => unawaited(_chooseTheme(context)),
                    ),
                    MenuRow(
                      icon: Icons.notifications_none,
                      title: l10n.settingsNotifications,
                      subtitle: l10n.settingsNotificationsHint,
                      onTap: () => unawaited(
                        context.push(AppRoutes.notificationPreferences),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xl),
                Text(
                  l10n.settingsHelpSection,
                  style: theme.textTheme.titleLarge,
                ),
                const SizedBox(height: AppSpacing.m),
                MenuCard(
                  children: [
                    MenuRow(
                      icon: Icons.favorite_border,
                      title: l10n.settingsAbout,
                      onTap: () => unawaited(context.push(AppRoutes.about)),
                    ),
                    MenuRow(
                      icon: Icons.description_outlined,
                      title: l10n.settingsTerms,
                      onTap: () => unawaited(context.push(AppRoutes.terms)),
                    ),
                    MenuRow(
                      icon: Icons.lock_outline,
                      title: l10n.settingsPrivacy,
                      onTap: () => unawaited(context.push(AppRoutes.privacy)),
                    ),
                    MenuRow(
                      icon: Icons.help_outline,
                      title: l10n.settingsHelp,
                      onTap: () => unawaited(context.push(AppRoutes.help)),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xl),
                Text(
                  l10n.settingsAccountSection,
                  style: theme.textTheme.titleLarge,
                ),
                const SizedBox(height: AppSpacing.m),
                if (isGuest)
                  const GuestSignInCard()
                else ...[
                  SecondaryButton(
                    label: l10n.logoutButton,
                    onPressed: () => unawaited(_confirmLogout(context)),
                  ),
                  const SizedBox(height: AppSpacing.m),
                  DangerButton(
                    label: l10n.settingsDelete,
                    onPressed: () => _confirmDelete(context),
                  ),
                ],
                const SizedBox(height: AppSpacing.l),
                // Debug builds always show it. In release builds it appears
                // after tapping the version 7 times.
                if (settings.developerMode || kDebugMode) ...[
                  MenuCard(
                    children: [
                      MenuRow(
                        icon: Icons.bug_report_outlined,
                        title: l10n.settingsDiagnostics,
                        onTap: () =>
                            unawaited(context.push(AppRoutes.diagnostics)),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.l),
                ],
                Center(child: _VersionLabel(unlocked: settings.developerMode)),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _DeleteAccountSheet extends StatefulWidget {
  const _DeleteAccountSheet({required this.onDeleted});

  final Future<void> Function() onDeleted;

  @override
  State<_DeleteAccountSheet> createState() => _DeleteAccountSheetState();
}

class _DeleteAccountSheetState extends State<_DeleteAccountSheet> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final word = l10n.deleteConfirmWord;

    return BlocConsumer<AccountActionsCubit, AccountActionsState>(
      listener: (context, state) {
        if (state.status == AccountActionStatus.deleted) {
          Navigator.of(context).pop();
          unawaited(widget.onDeleted());
        } else if (state.status == AccountActionStatus.failure) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(content: Text(failureMessage(l10n, state.failure!))),
            );
        }
      },
      builder: (context, state) {
        final matches =
            _controller.text.trim().toLowerCase() == word.toLowerCase();
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.viewInsetsOf(context).bottom,
          ),
          child: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.xl),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: AppSpacing.m,
                children: [
                  Text(l10n.deleteTitle, style: theme.textTheme.headlineSmall),
                  Container(
                    padding: const EdgeInsets.all(AppSpacing.l),
                    decoration: BoxDecoration(
                      color: scheme.error.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(AppRadius.m),
                    ),
                    child: Row(
                      spacing: AppSpacing.m,
                      children: [
                        Icon(Icons.error_outline, color: scheme.error),
                        Expanded(
                          child: Text(
                            l10n.deleteWarning,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: scheme.error,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(l10n.deleteBody, style: theme.textTheme.bodyMedium),
                  Text(
                    l10n.deleteConfirmLabel(word),
                    style: theme.textTheme.labelMedium,
                  ),
                  TextField(
                    controller: _controller,
                    onChanged: (_) => setState(() {}),
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: scheme.surface,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(AppRadius.m),
                      ),
                    ),
                  ),
                  DangerButton(
                    label: l10n.deleteConfirmButton,
                    isLoading: state.isDeleting,
                    onPressed: matches
                        ? () => unawaited(
                              context.read<AccountActionsCubit>().deleteAccount(),
                            )
                        : null,
                  ),
                  SecondaryButton(
                    label: l10n.deleteKeepButton,
                    onPressed: state.isDeleting
                        ? null
                        : () => Navigator.of(context).pop(),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

/// The version line. Tapping it 7 times unlocks the developer tools.
class _VersionLabel extends StatefulWidget {
  const _VersionLabel({required this.unlocked});

  final bool unlocked;

  @override
  State<_VersionLabel> createState() => _VersionLabelState();
}

class _VersionLabelState extends State<_VersionLabel> {
  int _taps = 0;

  void _tap() {
    if (widget.unlocked) return;
    _taps++;
    final left = 7 - _taps;
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context)..hideCurrentSnackBar();
    if (left <= 0) {
      _taps = 0;
      unawaited(context.read<SettingsCubit>().unlockDeveloperMode());
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.settingsDeveloperUnlocked)),
      );
    } else if (left <= 3) {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.settingsDeveloperTaps(left))),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: _tap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.m),
        child: Text(
          l10n.settingsVersion(AppConfig.appVersion),
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ),
    );
  }
}