import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/bottom_action_bar.dart';
import '../../../../core/widgets/inline_notice.dart';
import '../../../../core/widgets/primary_button.dart';
import '../bloc/settings/settings_cubit.dart';

class NotificationPreferencesScreen extends StatefulWidget {
  const NotificationPreferencesScreen({super.key});

  @override
  State<NotificationPreferencesScreen> createState() =>
      _NotificationPreferencesScreenState();
}

class _NotificationPreferencesScreenState
    extends State<NotificationPreferencesScreen> {
  /// Changes are kept here until "Save preferences" is pressed.
  late NotificationPrefs _draft;

  @override
  void initState() {
    super.initState();
    _draft = context.read<SettingsCubit>().state.notifications;
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final router = GoRouter.of(context);
    await context.read<SettingsCubit>().setNotifications(_draft);
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(l10n.notifPrefsSaved)));
    router.pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    Widget row(
      String title,
      String hint,
      bool value,
      ValueChanged<bool> onChanged,
    ) {
      return Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.l,
          vertical: AppSpacing.m,
        ),
        child: Row(
          spacing: AppSpacing.m,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: theme.textTheme.titleMedium),
                  Text(hint, style: theme.textTheme.bodySmall),
                ],
              ),
            ),
            Switch(value: value, onChanged: onChanged),
          ],
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.settingsNotifications),
        centerTitle: false,
        backgroundColor: theme.scaffoldBackgroundColor,
        surfaceTintColor: Colors.transparent,
        scrolledUnderElevation: 0,
      ),
      bottomNavigationBar: BottomActionBar(
        child: PrimaryButton(
          label: l10n.notifPrefsSave,
          onPressed: () => unawaited(_save()),
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.xl),
          children: [
            InlineNotice(message: l10n.notifPrefsNotice),
            const SizedBox(height: AppSpacing.l),
            Material(
              color: scheme.surface,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadius.l),
                side: BorderSide(color: scheme.outline),
              ),
              child: Column(
                children: [
                  row(
                    l10n.notifPrefDonations,
                    l10n.notifPrefDonationsHint,
                    _draft.donations,
                    (value) => setState(
                      () => _draft = _draft.copyWith(donations: value),
                    ),
                  ),
                  row(
                    l10n.notifPrefCaseUpdates,
                    l10n.notifPrefCaseUpdatesHint,
                    _draft.caseUpdates,
                    (value) => setState(
                      () => _draft = _draft.copyWith(caseUpdates: value),
                    ),
                  ),
                  row(
                    l10n.notifPrefUrgent,
                    l10n.notifPrefUrgentHint,
                    _draft.urgentCases,
                    (value) => setState(
                      () => _draft = _draft.copyWith(urgentCases: value),
                    ),
                  ),
                  row(
                    l10n.notifPrefVolunteering,
                    l10n.notifPrefVolunteeringHint,
                    _draft.volunteering,
                    (value) => setState(
                      () => _draft = _draft.copyWith(volunteering: value),
                    ),
                  ),
                  row(
                    l10n.notifPrefEmail,
                    l10n.notifPrefEmailHint,
                    _draft.email,
                    (value) => setState(
                      () => _draft = _draft.copyWith(email: value),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}