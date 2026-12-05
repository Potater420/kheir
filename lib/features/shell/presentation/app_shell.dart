import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/l10n/generated/app_localizations.dart';
import '../../../core/router/app_router.dart';
import '../../auth/presentation/bloc/auth_session/auth_session_cubit.dart';
import '../../notifications/presentation/bloc/notifications/notifications_cubit.dart';

/// The frame around the five main tabs. It also acts as the session guard:
/// if the session ends anywhere in the app, it sends the person to login.
class AppShell extends StatefulWidget {
  const AppShell({required this.navigationShell, super.key});

  final StatefulNavigationShell navigationShell;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  @override
  void initState() {
    super.initState();
    // The bell on Home needs the unread count as soon as the tabs open.
    unawaited(context.read<NotificationsCubit>().load());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final navigationShell = widget.navigationShell;

    return BlocListener<AuthSessionCubit, AuthSessionState>(
      listenWhen: (previous, current) =>
          current.status == AuthSessionStatus.unauthenticated,
      listener: (context, state) => context.go(AppRoutes.login),
      child: Scaffold(
        body: navigationShell,
        bottomNavigationBar: NavigationBar(
          backgroundColor: scheme.surface,
          surfaceTintColor: Colors.transparent,
          indicatorColor: scheme.primaryContainer,
          selectedIndex: navigationShell.currentIndex,
          onDestinationSelected: (index) => navigationShell.goBranch(
            index,
            initialLocation: index == navigationShell.currentIndex,
          ),
          destinations: [
            NavigationDestination(
              icon: const Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home, color: scheme.primary),
              label: l10n.navHome,
            ),
            NavigationDestination(
              icon: const Icon(Icons.favorite_border),
              selectedIcon: Icon(Icons.favorite, color: scheme.primary),
              label: l10n.navCases,
            ),
            NavigationDestination(
              icon: const Icon(Icons.auto_awesome_outlined),
              selectedIcon: Icon(Icons.auto_awesome, color: scheme.primary),
              label: l10n.navAssistant,
            ),
            NavigationDestination(
              icon: const Icon(Icons.volunteer_activism_outlined),
              selectedIcon: Icon(
                Icons.volunteer_activism,
                color: scheme.primary,
              ),
              label: l10n.navVolunteer,
            ),
            NavigationDestination(
              icon: const Icon(Icons.person_outline),
              selectedIcon: Icon(Icons.person, color: scheme.primary),
              label: l10n.navProfile,
            ),
          ],
        ),
      ),
    );
  }
}