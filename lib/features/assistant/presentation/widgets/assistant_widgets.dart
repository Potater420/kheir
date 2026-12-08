import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_buttons.dart';
import '../../../../core/widgets/inline_notice.dart';
import '../../../cases/domain/entities/charity_case.dart';
import '../../../cases/presentation/widgets/case_card.dart';
import '../../../donations/domain/entities/donation.dart';
import '../../../donations/presentation/payment_labels.dart';
import '../../../donations/presentation/widgets/donation_widgets.dart';
import '../../domain/entities/chat.dart';
import '../assistant_labels.dart';

/// A message the person sent.
class UserBubble extends StatelessWidget {
  const UserBubble({required this.message, super.key});

  final ChatMessage message;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Align(
      alignment: AlignmentDirectional.centerEnd,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.sizeOf(context).width * 0.8,
        ),
        child: Container(
          padding: const EdgeInsets.all(AppSpacing.l),
          decoration: BoxDecoration(
            color: scheme.primary,
            borderRadius: BorderRadius.circular(AppRadius.l),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppSpacing.xs,
            children: [
              Text(
                message.text,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: scheme.onPrimary,
                ),
              ),
              Text(
                formatTime(context, message.createdAt),
                style: theme.textTheme.labelSmall?.copyWith(
                  color: scheme.onPrimary.withValues(alpha: 0.8),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A message from the assistant.
class AssistantBubble extends StatelessWidget {
  const AssistantBubble({required this.message, super.key});

  final ChatMessage message;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.sizeOf(context).width * 0.85,
        ),
        child: Container(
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
              Text(message.text, style: theme.textTheme.bodyMedium),
              Text(
                '${formatTime(context, message.createdAt)} • '
                '${l10n.assistantSender}',
                style: theme.textTheme.labelSmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The animated-looking "thinking" bubble.
class ThinkingBubble extends StatelessWidget {
  const ThinkingBubble({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.l,
          vertical: AppSpacing.m,
        ),
        decoration: BoxDecoration(
          color: scheme.surface,
          borderRadius: BorderRadius.circular(AppRadius.pill),
          border: Border.all(color: scheme.outline),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: AppSpacing.s,
          children: [
            Icon(Icons.auto_awesome, size: 18, color: scheme.primary),
            Text(l10n.assistantThinking, style: theme.textTheme.bodySmall),
          ],
        ),
      ),
    );
  }
}

/// A column of quick-reply buttons.
class SuggestionList extends StatelessWidget {
  const SuggestionList({
    required this.suggestions,
    required this.onTap,
    super.key,
  });

  final List<ChatSuggestion> suggestions;
  final ValueChanged<ChatSuggestion> onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.m,
      children: [
        for (final suggestion in suggestions)
          Material(
            color: scheme.primaryContainer,
            borderRadius: BorderRadius.circular(AppRadius.m),
            child: InkWell(
              onTap: () => onTap(suggestion),
              borderRadius: BorderRadius.circular(AppRadius.m),
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.l),
                child: Center(
                  child: Text(
                    suggestionLabel(l10n, suggestion),
                    textAlign: TextAlign.center,
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: scheme.onPrimaryContainer,
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

/// The reply to "where is my donation?".
class DonationStatusCard extends StatelessWidget {
  const DonationStatusCard({required this.donation, super.key});

  final Donation donation;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final colors = donationStatusColors(donation.status);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.s,
      children: [
        SurfaceCard(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                DonationStatusPill(
                  label: donationStatusLabel(l10n, donation.status),
                  background: colors.background,
                  foreground: colors.text,
                ),
                Text('#${donation.id}', style: theme.textTheme.bodySmall),
              ],
            ),
            Text(
              l10n.assistantCardHeadline(
                formatEgp(context, donation.amount),
                donationStatusLabel(l10n, donation.status),
              ),
              style: theme.textTheme.titleLarge,
            ),
            Text(donation.caseTitle, style: theme.textTheme.titleMedium),
            Text(
              formatFullDate(context, donation.createdAt),
              style: theme.textTheme.bodySmall,
            ),
            if (donation.status == DonationStatus.confirmed)
              Container(
                padding: const EdgeInsets.all(AppSpacing.m),
                decoration: BoxDecoration(
                  color: scheme.primaryContainer,
                  borderRadius: BorderRadius.circular(AppRadius.m),
                ),
                child: Row(
                  spacing: AppSpacing.s,
                  children: [
                    Expanded(
                      child: Text(
                        l10n.assistantNextStep,
                        style: theme.textTheme.bodySmall,
                      ),
                    ),
                    Icon(
                      Icons.verified_user_outlined,
                      size: 20,
                      color: scheme.onPrimaryContainer,
                    ),
                  ],
                ),
              ),
            SecondaryButton(
              label: l10n.assistantViewJourney,
              onPressed: () => unawaited(
                context.push(AppRoutes.donationDetailPath(donation.id)),
              ),
            ),
          ],
        ),
        Text(l10n.assistantSource, style: theme.textTheme.bodySmall),
      ],
    );
  }
}

/// A recommended case, with a button to open it.
class CaseSuggestionCard extends StatelessWidget {
  const CaseSuggestionCard({required this.item, super.key});

  final CharityCase item;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    void open() => unawaited(context.push(AppRoutes.caseDetailPath(item.id)));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.m,
      children: [
        CaseCard(item: item, onTap: open),
        DonateButton(label: l10n.assistantCaseDetails, onPressed: open),
      ],
    );
  }
}

/// The card shown before a donation the assistant is about to start.
class ConfirmDonationCard extends StatelessWidget {
  const ConfirmDonationCard({
    required this.item,
    required this.amount,
    required this.onReview,
    super.key,
  });

  final CharityCase item;
  final int amount;
  final VoidCallback onReview;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return SurfaceCard(
      children: [
        Text(
          l10n.assistantConfirmDonation(formatEgp(context, amount)),
          style: theme.textTheme.titleMedium,
        ),
        Text(
          '${item.title} • #${item.code}',
          style: theme.textTheme.bodySmall,
        ),
        DonateButton(label: l10n.assistantReviewConfirm, onPressed: onReview),
      ],
    );
  }
}

/// Safety line shown with medical replies.
class SafetyNotice extends StatelessWidget {
  const SafetyNotice({super.key});

  @override
  Widget build(BuildContext context) {
    return InlineNotice(
      message: AppLocalizations.of(context).assistantMedicalSafety,
    );
  }
}

/// Shown instead of a reply when too many messages were sent too quickly.
class RateLimitPanel extends StatefulWidget {
  const RateLimitPanel({required this.until, super.key});

  final DateTime until;

  @override
  State<RateLimitPanel> createState() => _RateLimitPanelState();
}

class _RateLimitPanelState extends State<RateLimitPanel> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(
      const Duration(seconds: 1),
      (_) => setState(() {}),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String get _remaining {
    final seconds = widget.until.difference(DateTime.now()).inSeconds;
    final value = seconds < 0 ? 0 : seconds;
    final minutes = (value ~/ 60).toString().padLeft(2, '0');
    final rest = (value % 60).toString().padLeft(2, '0');
    return '$minutes:$rest';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final time = _remaining;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.m,
      children: [
        Center(
          child: StepMedallion(
            icon: Icons.timer_outlined,
            background: scheme.secondaryContainer,
            color: scheme.onSecondaryContainer,
          ),
        ),
        Text(
          l10n.assistantLimitHeading,
          textAlign: TextAlign.center,
          style: theme.textTheme.headlineSmall,
        ),
        Text(
          l10n.assistantLimitMessage(time),
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: scheme.onSurfaceVariant,
          ),
        ),
        // Disabled on purpose: it only shows the countdown.
        SecondaryButton(
          label: l10n.assistantLimitButton(time),
          onPressed: null,
        ),
        SecondaryButton(
          label: l10n.assistantLimitBrowse,
          onPressed: () => context.go(AppRoutes.cases),
        ),
        Text(
          l10n.assistantLimitNote,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodySmall,
        ),
      ],
    );
  }
}