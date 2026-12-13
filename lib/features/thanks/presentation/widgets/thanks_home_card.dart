import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_spacing.dart';
import '../bloc/thanks/thanks_cubit.dart';
import 'thanks_widgets.dart';

/// On Home: shows the newest unread thank-you, if there is one. Nothing
/// appears when everything was read.
class ThanksHomeCard extends StatelessWidget {
  const ThanksHomeCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return BlocBuilder<ThanksCubit, ThanksState>(
      builder: (context, state) {
        final message = state.latestUnread;
        if (message == null) return const SizedBox.shrink();

        return Padding(
          padding: const EdgeInsets.only(top: AppSpacing.l),
          child: Material(
            color: scheme.primaryContainer,
            borderRadius: BorderRadius.circular(AppRadius.l),
            child: InkWell(
              onTap: () => unawaited(
                context.push(AppRoutes.thankYouPath(message.id)),
              ),
              borderRadius: BorderRadius.circular(AppRadius.l),
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.l),
                child: Row(
                  spacing: AppSpacing.m,
                  children: [
                    SenderAvatar(name: message.fromName),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: AppSpacing.xs,
                        children: [
                          Text(
                            l10n.thanksHomeTitle(message.fromName),
                            style: theme.textTheme.titleMedium,
                          ),
                          Text(
                            message.message,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      isRtl ? Icons.chevron_left : Icons.chevron_right,
                      color: scheme.onPrimaryContainer,
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}