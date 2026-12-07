import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/config/app_config.dart';
import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../core/theme/app_spacing.dart';

class _InfoPage extends StatelessWidget {
  const _InfoPage({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        centerTitle: false,
        backgroundColor: theme.scaffoldBackgroundColor,
        surfaceTintColor: Colors.transparent,
        scrolledUnderElevation: 0,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.xl),
          children: children,
        ),
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.body});

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.s,
        children: [
          Text(title, style: theme.textTheme.titleLarge),
          Text(
            body,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return _InfoPage(
      title: l10n.settingsAbout,
      children: [
        Center(
          child: Container(
            width: 104,
            height: 104,
            decoration: BoxDecoration(
              color: scheme.primary,
              borderRadius: BorderRadius.circular(AppRadius.medallion),
            ),
            child: Icon(
              LucideIcons.heartHandshake,
              size: 56,
              color: scheme.onPrimary,
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.l),
        Center(child: Text(l10n.appName, style: theme.textTheme.headlineSmall)),
        const SizedBox(height: AppSpacing.xs),
        Center(
          child: Text(
            l10n.settingsVersion(AppConfig.appVersion),
            style: theme.textTheme.bodySmall,
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        Text(
          l10n.aboutDescription,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyMedium,
        ),
        const SizedBox(height: AppSpacing.l),
        Text(
          l10n.aboutCharityLine,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodySmall,
        ),
      ],
    );
  }
}

/// The wording of the terms and the privacy policy is placeholder text,
/// to be replaced with the final legal text.
class TermsScreen extends StatelessWidget {
  const TermsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return _InfoPage(
      title: l10n.settingsTerms,
      children: [
        _Section(title: l10n.termsTitle1, body: l10n.termsBody1),
        _Section(title: l10n.termsTitle2, body: l10n.termsBody2),
        _Section(title: l10n.termsTitle3, body: l10n.termsBody3),
      ],
    );
  }
}

class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return _InfoPage(
      title: l10n.settingsPrivacy,
      children: [
        _Section(title: l10n.privacyTitle1, body: l10n.privacyBody1),
        _Section(title: l10n.privacyTitle2, body: l10n.privacyBody2),
        _Section(title: l10n.privacyTitle3, body: l10n.privacyBody3),
      ],
    );
  }
}

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    Widget question(String title, String answer) {
      return ExpansionTile(
        title: Text(title, style: theme.textTheme.titleMedium),
        tilePadding: const EdgeInsets.symmetric(horizontal: AppSpacing.l),
        childrenPadding: const EdgeInsets.fromLTRB(
          AppSpacing.l,
          0,
          AppSpacing.l,
          AppSpacing.l,
        ),
        expandedCrossAxisAlignment: CrossAxisAlignment.start,
        shape: const Border(),
        collapsedShape: const Border(),
        children: [Text(answer, style: theme.textTheme.bodySmall)],
      );
    }

    return _InfoPage(
      title: l10n.settingsHelp,
      children: [
        Material(
          color: scheme.surface,
          clipBehavior: Clip.antiAlias,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.l),
            side: BorderSide(color: scheme.outline),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(AppSpacing.l),
                child: Text(
                  l10n.helpFaqTitle,
                  style: theme.textTheme.titleLarge,
                ),
              ),
              question(l10n.helpQuestion1, l10n.helpAnswer1),
              question(l10n.helpQuestion2, l10n.helpAnswer2),
              question(l10n.helpQuestion3, l10n.helpAnswer3),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.l),
        Container(
          padding: const EdgeInsets.all(AppSpacing.l),
          decoration: BoxDecoration(
            color: scheme.surface,
            borderRadius: BorderRadius.circular(AppRadius.l),
            border: Border.all(color: scheme.outline),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppSpacing.xs,
            children: [
              Text(
                l10n.helpContactEmail,
                style: theme.textTheme.titleMedium,
              ),
              Text(l10n.helpContactHours, style: theme.textTheme.bodySmall),
            ],
          ),
        ),
      ],
    );
  }
}