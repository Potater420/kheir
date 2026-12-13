import 'package:flutter/material.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/formatters.dart';
import '../../domain/entities/thank_you_message.dart';

String roleLabel(AppLocalizations l10n, ThankYouRole role) {
  return switch (role) {
    ThankYouRole.beneficiary => l10n.thanksRoleBeneficiary,
    ThankYouRole.family => l10n.thanksRoleFamily,
    ThankYouRole.charity => l10n.thanksRoleCharity,
  };
}

/// The title style of a case, in the same maple color used everywhere.
TextStyle? mapleStyle(BuildContext context, TextStyle? base) {
  final isDark = Theme.of(context).brightness == Brightness.dark;
  return base?.copyWith(color: isDark ? AppColors.darkMaple : AppColors.maple);
}

/// A round badge with the first letter of the sender's name.
class SenderAvatar extends StatelessWidget {
  const SenderAvatar({required this.name, super.key, this.size = 44});

  final String name;
  final double size;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: scheme.primaryContainer,
        shape: BoxShape.circle,
      ),
      child: Text(
        name.isEmpty ? '' : name.substring(0, 1),
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: scheme.onPrimaryContainer,
            ),
      ),
    );
  }
}

/// One message in the inbox. Unread ones are tinted, bold, and have a dot.
class ThankTile extends StatelessWidget {
  const ThankTile({required this.message, required this.onTap, super.key});

  final ThankYouMessage message;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final isDark = scheme.brightness == Brightness.dark;
    final unread = !message.isRead;
    final accent = isDark ? scheme.onSurface : scheme.primary;

    return Material(
      color: unread
          ? scheme.primary.withValues(alpha: isDark ? 0.32 : 0.12)
          : scheme.surface,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.l),
        side: BorderSide(
          color: unread ? scheme.primary : scheme.outline,
          width: unread ? 1.5 : 1,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.l),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppSpacing.m,
            children: [
              SenderAvatar(name: message.fromName),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: AppSpacing.xs,
                  children: [
                    Row(
                      spacing: AppSpacing.s,
                      children: [
                        Flexible(
                          child: Text(
                            message.fromName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight:
                                  unread ? FontWeight.w700 : FontWeight.w500,
                            ),
                          ),
                        ),
                        Text(
                          roleLabel(l10n, message.role),
                          style: theme.textTheme.labelSmall,
                        ),
                      ],
                    ),
                    Text(
                      message.caseTitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: mapleStyle(context, theme.textTheme.bodySmall),
                    ),
                    Text(
                      message.message,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                    Row(
                      spacing: AppSpacing.s,
                      children: [
                        if (unread)
                          Container(
                            width: 10,
                            height: 10,
                            decoration: BoxDecoration(
                              color: accent,
                              shape: BoxShape.circle,
                            ),
                          ),
                        Text(
                          formatRelative(context, message.createdAt),
                          style: theme.textTheme.labelSmall,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}