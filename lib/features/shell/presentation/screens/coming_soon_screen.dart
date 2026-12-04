import 'package:flutter/material.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../core/theme/app_spacing.dart';

enum ComingSoonSection { assistant, volunteer }

/// Stands in for tabs that are built in later phases.
class ComingSoonScreen extends StatelessWidget {
  const ComingSoonScreen({required this.section, super.key});

  final ComingSoonSection section;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final title = switch (section) {
      ComingSoonSection.assistant => l10n.navAssistant,
      ComingSoonSection.volunteer => l10n.navVolunteer,
    };

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.xxl),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.construction, size: 48, color: scheme.primary),
                const SizedBox(height: AppSpacing.l),
                Text(title, style: theme.textTheme.headlineSmall),
                const SizedBox(height: AppSpacing.s),
                Text(
                  l10n.comingSoonTitle,
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: scheme.primary,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  l10n.comingSoonMessage,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}