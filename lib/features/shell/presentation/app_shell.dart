import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/l10n/generated/app_localizations.dart';
import '../../../core/push/push_service.dart';
import '../../../core/router/app_router.dart';
import '../../assistant/presentation/bloc/assistant/assistant_cubit.dart';
import '../../auth/presentation/bloc/auth_session/auth_session_cubit.dart';
import '../../notifications/presentation/bloc/notifications/notifications_cubit.dart';
import '../../notifications/presentation/push_mapping.dart';

/// The frame around the five main tabs. It is also:
///  - the session guard: if a signed-in session ends, it opens the guest
///    home (after "Log out") or the session-expired screen (when the server
///    ended it).
///  - the push handler: it asks for notification permission, shows messages
///    that arrive while the app is open, and opens the right screen when a
///    notification is tapped. Guests have no notifications, so this only
///    runs for signed-in people.
class AppShell extends StatefulWidget {
  const AppShell({
    required this.navigationShell,
    required this.push,
    super.key,
  });

  final StatefulNavigationShell navigationShell;
  final PushService push;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  final List<StreamSubscription<PushMessage>> _subscriptions = [];

  @override
  void initState() {
    super.initState();
    final signedIn = context.read<AuthSessionCubit>().isSignedIn;
    unawaited(context.read<AssistantCubit>().init());

    if (signedIn) {
      // The bell on Home needs the unread count as soon as the tabs open.
      unawaited(context.read<NotificationsCubit>().load());
      _subscriptions
        ..add(widget.push.foreground.listen(_onForeground))
        ..add(widget.push.opened.listen(_onOpened));
      unawaited(_startPush());
    }
  }

  @override
  void dispose() {
    for (final subscription in _subscriptions) {
      unawaited(subscription.cancel());
    }
    super.dispose();
  }

  Future<void> _startPush() async {
    await widget.push.requestPermissionIfNeeded();
    // The notification that opened the app from a closed state, if any.
    final initial = await widget.push.takeInitialMessage();
    if (initial != null && mounted) _onOpened(initial);
  }

  /// A message arrived while the app is open: add it to the list and show a
  /// teal banner with a button to open it.
  void _onForeground(PushMessage message) {
    if (!mounted) return;
    context.read<NotificationsCubit>().addLocal(notificationFromPush(message));

    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 6),
          backgroundColor: scheme.primary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (message.title.isNotEmpty)
                Text(
                  message.title,
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: scheme.onPrimary,
                  ),
                ),
              if (message.body.isNotEmpty)
                Text(
                  message.body,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: scheme.onPrimary,
                  ),
                ),
            ],
          ),
          action: SnackBarAction(
            label: l10n.pushView,
            textColor: scheme.onPrimary,
            onPressed: () => _navigate(message),
          ),
        ),
      );
  }

  /// A notification was tapped in the tray: add it (as read) and open it.
  void _onOpened(PushMessage message) {
    if (!mounted) return;
    context.read<NotificationsCubit>().addLocal(
          notificationFromPush(message, isRead: true),
        );
    _navigate(message);
  }

  /// donation_id opens that donation, case_id opens that case, and a message
  /// with neither opens the notifications screen.
  void _navigate(PushMessage message) {
    final donationId = message.donationId;
    final caseId = message.caseId;
    final location = donationId != null
        ? AppRoutes.donationDetailPath(donationId)
        : caseId != null
            ? AppRoutes.caseDetailPath(caseId)
            : AppRoutes.notifications;
    unawaited(context.push(location));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final navigationShell = widget.navigationShell;
    // On the dark theme the selected pill is solid teal with a white icon.
    final isDark = scheme.brightness == Brightness.dark;
    final selectedColor = isDark ? scheme.onPrimary : scheme.primary;

    return BlocListener<AuthSessionCubit, AuthSessionState>(
      listenWhen: (previous, current) =>
          current.status == AuthSessionStatus.unauthenticated,
      listener: (context, state) {
        // Signed out: forget the chats saved on this phone.
        unawaited(context.read<AssistantCubit>().reset());
        // Logging out lands on the guest home. If the server ended the
        // session, show the "session ended" screen instead.
        context.go(state.expired ? AppRoutes.sessionExpired : AppRoutes.home);
      },
      child: Scaffold(
        body: navigationShell,
        bottomNavigationBar: NavigationBar(
          backgroundColor: scheme.surface,
          surfaceTintColor: Colors.transparent,
          indicatorColor: isDark ? scheme.primary : scheme.primaryContainer,
          selectedIndex: navigationShell.currentIndex,
          onDestinationSelected: (index) => navigationShell.goBranch(
            index,
            initialLocation: index == navigationShell.currentIndex,
          ),
          destinations: [
            NavigationDestination(
              icon: const Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home, color: selectedColor),
              label: l10n.navHome,
            ),
            NavigationDestination(
              icon: const Icon(Icons.favorite_border),
              selectedIcon: Icon(Icons.favorite, color: selectedColor),
              label: l10n.navCases,
            ),
            NavigationDestination(
              icon: const Icon(Icons.auto_awesome_outlined),
              selectedIcon: Icon(Icons.auto_awesome, color: selectedColor),
              label: l10n.navAssistant,
            ),
            NavigationDestination(
              icon: const Icon(Icons.volunteer_activism_outlined),
              selectedIcon: Icon(
                Icons.volunteer_activism,
                color: selectedColor,
              ),
              label: l10n.navVolunteer,
            ),
            NavigationDestination(
              icon: const Icon(Icons.person_outline),
              selectedIcon: Icon(Icons.person, color: selectedColor),
              label: l10n.navProfile,
            ),
          ],
        ),
      ),
    );
  }
}