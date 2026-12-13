import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/localized_messages.dart';
import '../../../../core/widgets/empty_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../bloc/thanks/thanks_cubit.dart';
import '../skeleton_data.dart';
import '../widgets/thanks_widgets.dart';

/// The inbox of thank-you messages.
class ThanksScreen extends StatelessWidget {
  const ThanksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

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
            final cubit = context.read<ThanksCubit>();
            if (state.status == ThanksStatus.failure) {
              return ErrorView(
                failure: state.failure,
                message: failureMessage(l10n, state.failure!),
                onRetry: () => unawaited(cubit.load()),
              );
            }
            if (state.status == ThanksStatus.loading && state.items.isEmpty) {
              return Skeletonizer(
                child: IgnorePointer(
                  child: ListView(
                    padding: const EdgeInsets.all(AppSpacing.xl),
                    children: [
                      for (final message in skeletonThanks)
                        Padding(
                          padding: const EdgeInsets.only(bottom: AppSpacing.m),
                          child: ThankTile(message: message, onTap: () {}),
                        ),
                    ],
                  ),
                ),
              );
            }
            if (state.items.isEmpty) {
              return EmptyView(
                icon: Icons.mail_outline,
                title: l10n.thanksEmptyTitle,
                message: l10n.thanksEmptyMessage,
                actionLabel: l10n.historyBrowseCases,
                onAction: () => context.go(AppRoutes.cases),
              );
            }

            return RefreshIndicator(
              onRefresh: cubit.load,
              child: ListView(
                padding: const EdgeInsets.all(AppSpacing.xl),
                children: [
                  for (final message in state.items)
                    Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.m),
                      child: ThankTile(
                        message: message,
                        onTap: () => unawaited(
                          context.push(AppRoutes.thankYouPath(message.id)),
                        ),
                      ),
                    ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}