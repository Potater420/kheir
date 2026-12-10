import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/utils/localized_messages.dart';
import '../../../../core/widgets/empty_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../domain/entities/app_notification.dart';
import '../bloc/notifications/notifications_cubit.dart';
import '../skeleton_data.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  bool _isToday(DateTime date) {
    final now = DateTime.now();
    return date.year == now.year &&
        date.month == now.month &&
        date.day == now.day;
  }

  void _open(BuildContext context, AppNotification item) {
    unawaited(context.read<NotificationsCubit>().markRead(item.id));
    if (item.donationId != null) {
      unawaited(context.push(AppRoutes.donationDetailPath(item.donationId!)));
    } else if (item.caseId != null) {
      unawaited(context.push(AppRoutes.caseDetailPath(item.caseId!)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.notificationsTitle),
        centerTitle: false,
        backgroundColor: theme.scaffoldBackgroundColor,
        surfaceTintColor: Colors.transparent,
        scrolledUnderElevation: 0,
      ),
      body: SafeArea(
        child: BlocBuilder<NotificationsCubit, NotificationsState>(
          builder: (context, state) {
            final cubit = context.read<NotificationsCubit>();
            if (state.status == NotificationsStatus.failure) {
              return ErrorView(
                failure: state.failure,
                message: failureMessage(l10n, state.failure!),
                onRetry: () => unawaited(cubit.load()),
              );
            }
            if (state.status == NotificationsStatus.loading &&
                state.items.isEmpty) {
              return Skeletonizer(
                child: IgnorePointer(
                  child: ListView(
                    padding: const EdgeInsets.all(AppSpacing.xl),
                    children: [
                      for (final item in skeletonNotifications)
                        Padding(
                          padding: const EdgeInsets.only(bottom: AppSpacing.m),
                          child: _NotificationTile(
                            item: item,
                            onTap: () {},
                            onDismiss: () {},
                          ),
                        ),
                    ],
                  ),
                ),
              );
            }
            if (state.items.isEmpty) {
              return EmptyView(
                icon: Icons.notifications_none,
                title: l10n.notificationsEmptyTitle,
                message: l10n.notificationsEmptyMessage,
              );
            }

            final today =
                state.items.where((item) => _isToday(item.createdAt)).toList();
            final earlier =
                state.items.where((item) => !_isToday(item.createdAt)).toList();
            final unread = state.unreadCount;

            Widget section(String title, List<AppNotification> items) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: AppSpacing.m,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: AppSpacing.s),
                    child: Text(title, style: theme.textTheme.titleLarge),
                  ),
                  for (final item in items)
                    _NotificationTile(
                      item: item,
                      onTap: () => _open(context, item),
                      onDismiss: () => unawaited(cubit.dismiss(item.id)),
                    ),
                ],
              );
            }

            return RefreshIndicator(
              onRefresh: cubit.load,
              child: ListView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.xl,
                  AppSpacing.s,
                  AppSpacing.xl,
                  AppSpacing.xxl,
                ),
                children: [
                  Row(
                    children: [
                      TextButton(
                        onPressed: unread == 0
                            ? null
                            : () => unawaited(cubit.markAllRead()),
                        child: Text(l10n.notificationsMarkAll),
                      ),
                      const Spacer(),
                      if (unread > 0)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.l,
                            vertical: AppSpacing.s,
                          ),
                          decoration: BoxDecoration(
                            color: scheme.primaryContainer,
                            borderRadius: BorderRadius.circular(AppRadius.pill),
                          ),
                          child: Text(
                            l10n.notificationsNewCount(unread),
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: scheme.primary,
                            ),
                          ),
                        ),
                    ],
                  ),
                  if (today.isNotEmpty) section(l10n.notificationsToday, today),
                  if (earlier.isNotEmpty)
                    section(l10n.notificationsEarlier, earlier),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

IconData _typeIcon(NotificationType type) {
  return switch (type) {
    NotificationType.donationConfirmed => Icons.verified_outlined,
    NotificationType.volunteerAccepted => Icons.volunteer_activism_outlined,
    NotificationType.urgentCase => Icons.monitor_heart_outlined,
    NotificationType.caseUpdate => Icons.assignment_turned_in_outlined,
  };
}

class _NotificationTile extends StatelessWidget {
  const _NotificationTile({
    required this.item,
    required this.onTap,
    required this.onDismiss,
  });

  final AppNotification item;
  final VoidCallback onTap;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final isDark = scheme.brightness == Brightness.dark;
    final unread = !item.isRead;
    final time = formatRelative(context, item.createdAt);
    final meta = item.reference.isEmpty ? time : '${item.reference} • $time';

    // Unread: a clearly tinted card with a teal border, a bold title and a
    // dot. Read: a plain card with muted text.
    final background = unread
        ? scheme.primary.withValues(alpha: isDark ? 0.32 : 0.12)
        : scheme.surface;
    final accent = isDark ? scheme.onSurface : scheme.primary;

    return Material(
      color: background,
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
              Icon(
                _typeIcon(item.type),
                size: 26,
                color: unread ? accent : scheme.onSurfaceVariant,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: AppSpacing.xs,
                  children: [
                    Text(
                      item.title,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: unread ? FontWeight.w700 : FontWeight.w500,
                        color: unread
                            ? scheme.onSurface
                            : scheme.onSurfaceVariant,
                      ),
                    ),
                    Text(
                      item.body,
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
                        Expanded(
                          child: Text(meta, style: theme.textTheme.bodySmall),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              InkResponse(
                onTap: onDismiss,
                radius: 18,
                child: Tooltip(
                  message: l10n.notificationsDismiss,
                  child: Icon(
                    Icons.close,
                    size: 18,
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}