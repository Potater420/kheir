import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_buttons.dart';
import '../../../../core/widgets/empty_view.dart';
import '../bloc/thanks/thanks_cubit.dart';
import '../widgets/thanks_widgets.dart';

/// One thank-you message in full. Opening it marks it as read.
class ThankYouDetailScreen extends StatefulWidget {
  const ThankYouDetailScreen({required this.messageId, super.key});

  final String messageId;

  @override
  State<ThankYouDetailScreen> createState() => _ThankYouDetailScreenState();
}

class _ThankYouDetailScreenState extends State<ThankYouDetailScreen> {
  @override
  void initState() {
    super.initState();
    unawaited(context.read<ThanksCubit>().markRead(widget.messageId));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.thanksTitle),
        centerTitle: false,
        backgroundColor: theme.scaffoldBackgroundColor,
        surfaceTintColor: Colors.transparent,
        scrolledUnderElevation: 0,
      ),
      body: SafeArea(
        child: BlocBuilder<ThanksCubit, ThanksState>(
          builder: (context, state) {
            final message = state.items
                .where((item) => item.id == widget.messageId)
                .firstOrNull;
            if (message == null) {
              return EmptyView(
                icon: Icons.mail_outline,
                title: l10n.thanksNotFound,
                message: l10n.thanksEmptyMessage,
              );
            }

            return ListView(
              padding: const EdgeInsets.all(AppSpacing.xl),
              children: [
                Row(
                  spacing: AppSpacing.m,
                  children: [
                    SenderAvatar(name: message.fromName, size: 52),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            message.fromName,
                            style: theme.textTheme.titleLarge,
                          ),
                          Text(
                            '${roleLabel(l10n, message.role)} • '
                            '${formatFullDate(context, message.createdAt)}',
                            style: theme.textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                  ],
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
                    spacing: AppSpacing.m,
                    children: [
                      Icon(Icons.format_quote, size: 28, color: scheme.primary),
                      Text(
                        message.message,
                        style: theme.textTheme.bodyLarge?.copyWith(
                          height: 1.7,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.xl),
                Text(l10n.thanksAboutCase, style: theme.textTheme.titleMedium),
                const SizedBox(height: AppSpacing.s),
                Text(
                  message.caseTitle,
                  style: mapleStyle(context, theme.textTheme.titleLarge),
                ),
                const SizedBox(height: AppSpacing.m),
                SecondaryButton(
                  label: l10n.thanksViewCase,
                  onPressed: () => unawaited(
                    context.push(AppRoutes.caseDetailPath(message.caseId)),
                  ),
                ),
                if (message.donationId != null) ...[
                  const SizedBox(height: AppSpacing.s),
                  SecondaryButton(
                    label: l10n.thanksViewDonation,
                    onPressed: () => unawaited(
                      context.push(
                        AppRoutes.donationDetailPath(message.donationId!),
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: AppSpacing.xl),
                Text(
                  l10n.thanksFooter,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodySmall,
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}