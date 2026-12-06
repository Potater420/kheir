import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/bloc/login/login_cubit.dart';
import '../../features/auth/presentation/bloc/register/register_cubit.dart';
import '../../features/auth/presentation/bloc/register/register_draft.dart';
import '../../features/auth/presentation/bloc/verify_code/verify_code_cubit.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/register_screen.dart';
import '../../features/auth/presentation/screens/verify_email_screen.dart';
import '../../features/cases/domain/entities/charity_case.dart';
import '../../features/cases/presentation/bloc/case_detail/case_detail_cubit.dart';
import '../../features/cases/presentation/bloc/cases/cases_cubit.dart';
import '../../features/cases/presentation/bloc/home/home_cubit.dart';
import '../../features/cases/presentation/screens/case_detail_screen.dart';
import '../../features/cases/presentation/screens/cases_screen.dart';
import '../../features/cases/presentation/screens/home_screen.dart';
import '../../features/donations/presentation/bloc/donation_detail/donation_detail_cubit.dart';
import '../../features/donations/presentation/bloc/donation_flow/donation_flow_cubit.dart';
import '../../features/donations/presentation/bloc/donation_history/donation_history_cubit.dart';
import '../../features/donations/presentation/screens/donation_detail_screen.dart';
import '../../features/donations/presentation/screens/donation_flow_screen.dart';
import '../../features/donations/presentation/screens/donation_history_screen.dart';
import '../../features/notifications/presentation/bloc/notifications/notifications_cubit.dart';
import '../../features/notifications/presentation/screens/notifications_screen.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';
import '../../features/shell/presentation/app_shell.dart';
import '../../features/shell/presentation/screens/coming_soon_screen.dart';
import '../../features/splash/presentation/screens/splash_screen.dart';
import '../di/injection_container.dart';

/// Every screen address in one place, so nobody types a path by hand.
abstract final class AppRoutes {
  static const String splash = '/';
  static const String login = '/login';
  static const String register = '/register';
  static const String verifyEmail = '/verify-email';
  static const String home = '/home';
  static const String cases = '/cases';
  static const String assistant = '/assistant';
  static const String volunteer = '/volunteer';
  static const String profile = '/profile';
  static const String caseDetail = '/cases/:id';
  static const String donations = '/donations';
  static const String donationDetail = '/donations/:id';
  static const String notifications = '/notifications';

  static String donationDetailPath(String id) => '/donations/$id';
  static const String donate = '/cases/:id/donate';

  static String donatePath(String id) => '/cases/$id/donate';

  static String caseDetailPath(String id) => '/cases/$id';
}

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>(
  debugLabel: 'root',
);

GoRouter createRouter() {
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: AppRoutes.splash,
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => BlocProvider(
          create: (_) => LoginCubit(sl()),
          child: const LoginScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.register,
        builder: (context, state) => BlocProvider(
          create: (_) => RegisterCubit(sl()),
          child: const RegisterScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.verifyEmail,
        // Without the form data (for example after a restart) there is
        // nothing to verify, so go back to the form.
        redirect: (context, state) =>
            state.extra is RegisterDraft ? null : AppRoutes.register,
        builder: (context, state) {
          final draft = state.extra! as RegisterDraft;
          return BlocProvider(
            create: (_) => VerifyCodeCubit(
              draft: draft,
              registerUser: sl(),
              requestCode: sl(),
            ),
            child: VerifyEmailScreen(email: draft.email),
          );
        },
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) => MultiBlocProvider(
          providers: [
            BlocProvider(
              create: (_) {
                final cubit = CasesCubit(sl());
                unawaited(cubit.load());
                return cubit;
              },
            ),
            // One shared instance, also used by the notifications screen.
            BlocProvider.value(value: sl<NotificationsCubit>()),
          ],
          child: AppShell(navigationShell: navigationShell, push: sl()),
        ),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.home,
                builder: (context, state) => BlocProvider(
                  create: (_) {
                    final cubit = HomeCubit(
                      getCases: sl(),
                      getImpactSummary: sl(),
                    );
                    unawaited(cubit.load());
                    return cubit;
                  },
                  child: const HomeScreen(),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.cases,
                builder: (context, state) => const CasesScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.assistant,
                builder: (context, state) => const ComingSoonScreen(
                  section: ComingSoonSection.assistant,
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.volunteer,
                builder: (context, state) => const ComingSoonScreen(
                  section: ComingSoonSection.volunteer,
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.profile,
                builder: (context, state) => const ProfileScreen(),
              ),
            ],
          ),
        ],
      ),
      // Opens above the tabs, without the bottom navigation bar.
      GoRoute(
        path: AppRoutes.caseDetail,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => BlocProvider(
          create: (_) {
            final cubit = CaseDetailCubit(
              getCase: sl(),
              caseId: state.pathParameters['id']!,
            );
            unawaited(cubit.load());
            return cubit;
          },
          child: const CaseDetailScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.donate,
        parentNavigatorKey: _rootNavigatorKey,
        // Without the case (for example after a restart) go back to its page.
        redirect: (context, state) => state.extra is CharityCase
            ? null
            : AppRoutes.caseDetailPath(state.pathParameters['id']!),
        builder: (context, state) => BlocProvider(
          create: (_) => DonationFlowCubit(
            createDonation: sl(),
            charityCase: state.extra! as CharityCase,
          ),
          child: const DonationFlowScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.donations,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => BlocProvider(
          create: (_) {
            final cubit = DonationHistoryCubit(sl());
            unawaited(cubit.load());
            return cubit;
          },
          child: const DonationHistoryScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.donationDetail,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => BlocProvider(
          create: (_) {
            final cubit = DonationDetailCubit(
              getDonation: sl(),
              donationId: state.pathParameters['id']!,
            );
            unawaited(cubit.load());
            return cubit;
          },
          child: const DonationDetailScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.notifications,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => BlocProvider.value(
          value: sl<NotificationsCubit>(),
          child: const NotificationsScreen(),
        ),
      ),
    ],
  );
}
