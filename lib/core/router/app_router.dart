import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../features/assistant/presentation/bloc/assistant/assistant_cubit.dart';
import '../../features/assistant/presentation/screens/assistant_screen.dart';
import '../../features/assistant/presentation/screens/chat_history_screen.dart';
import '../../features/auth/presentation/bloc/login/login_cubit.dart';
import '../../features/auth/presentation/bloc/password_reset/password_reset_draft.dart';
import '../../features/auth/presentation/bloc/password_reset/request_reset_cubit.dart';
import '../../features/auth/presentation/bloc/password_reset/reset_password_cubit.dart';
import '../../features/auth/presentation/bloc/register/register_cubit.dart';
import '../../features/auth/presentation/bloc/register/register_draft.dart';
import '../../features/auth/presentation/bloc/verify_code/verify_code_cubit.dart';
import '../../features/auth/presentation/screens/forgot_password_screen.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/register_screen.dart';
import '../../features/auth/presentation/screens/reset_code_screen.dart';
import '../../features/auth/presentation/screens/reset_password_screen.dart';
import '../../features/auth/presentation/screens/session_expired_screen.dart';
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
import '../../features/donations/presentation/donation_start.dart';
import '../../features/donations/presentation/screens/donation_detail_screen.dart';
import '../../features/donations/presentation/screens/donation_flow_screen.dart';
import '../../features/donations/presentation/screens/donation_history_screen.dart';
import '../../features/notifications/presentation/bloc/notifications/notifications_cubit.dart';
import '../../features/notifications/presentation/screens/notifications_screen.dart';
import '../../features/onboarding/presentation/screens/onboarding_screen.dart';
import '../../features/profile/presentation/bloc/account_actions/account_actions_cubit.dart';
import '../../features/profile/presentation/bloc/profile/profile_cubit.dart';
import '../../features/profile/presentation/screens/edit_profile_screen.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';
import '../../features/settings/presentation/screens/diagnostics_screen.dart';
import '../../features/settings/presentation/screens/info_screens.dart';
import '../../features/settings/presentation/screens/notification_preferences_screen.dart';
import '../../features/settings/presentation/screens/settings_screen.dart';
import '../../features/shell/presentation/app_shell.dart';
import '../../features/shell/presentation/screens/coming_soon_screen.dart';
import '../../features/splash/presentation/screens/splash_screen.dart';
import '../../features/thanks/presentation/bloc/thanks/thanks_cubit.dart';
import '../../features/thanks/presentation/screens/thank_you_detail_screen.dart';
import '../../features/thanks/presentation/screens/thanks_screen.dart';
import '../di/injection_container.dart';
import '../diagnostics/diagnostics_service.dart';
import '../push/push_service.dart';
import '../storage/preferences_storage.dart';

/// Every screen address in one place, so nobody types a path by hand.
abstract final class AppRoutes {
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String register = '/register';
  static const String verifyEmail = '/verify-email';
  static const String forgotPassword = '/forgot-password';
  static const String resetCode = '/reset-code';
  static const String resetPassword = '/reset-password';
  static const String sessionExpired = '/session-expired';
  static const String home = '/home';
  static const String cases = '/cases';
  static const String assistant = '/assistant';
  static const String assistantHistory = '/assistant/history';
  static const String volunteer = '/volunteer';
  static const String profile = '/profile';
  static const String caseDetail = '/cases/:id';
  static const String donate = '/cases/:id/donate';
  static const String donations = '/donations';
  static const String donationDetail = '/donations/:id';
  static const String notifications = '/notifications';
  static const String editProfile = '/edit-profile';
  static const String settings = '/settings';
  static const String notificationPreferences = '/settings/notifications';
  static const String about = '/about';
  static const String terms = '/terms';
  static const String privacy = '/privacy';
  static const String help = '/help';
  static const String diagnostics = '/diagnostics';
  static const String thanks = '/thanks';
  static const String thankYouDetail = '/thanks/:id';

  static String caseDetailPath(String id) => '/cases/$id';

  static String donatePath(String id) => '/cases/$id/donate';

  static String donationDetailPath(String id) => '/donations/$id';

  static String thankYouPath(String id) => '/thanks/$id';
}

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>(
  debugLabel: 'root',
);

/// A route that opens above the tabs, without the bottom navigation bar.
GoRoute _rootRoute(String path, GoRouterWidgetBuilder builder) {
  return GoRoute(
    path: path,
    parentNavigatorKey: _rootNavigatorKey,
    builder: builder,
  );
}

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
        path: AppRoutes.onboarding,
        builder: (context, state) =>
            OnboardingScreen(preferences: sl<PreferencesStorage>()),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => BlocProvider(
          create: (_) => LoginCubit(sl()),
          child: const LoginScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.sessionExpired,
        builder: (context, state) => const SessionExpiredScreen(),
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
      GoRoute(
        path: AppRoutes.forgotPassword,
        builder: (context, state) => BlocProvider(
          create: (_) => RequestResetCubit(sl()),
          child: const ForgotPasswordScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.resetCode,
        // Without the email (for example after a restart) start over.
        redirect: (context, state) =>
            state.extra is String ? null : AppRoutes.forgotPassword,
        builder: (context, state) => BlocProvider(
          create: (_) => RequestResetCubit(sl()),
          child: ResetCodeScreen(email: state.extra! as String),
        ),
      ),
      GoRoute(
        path: AppRoutes.resetPassword,
        redirect: (context, state) => state.extra is PasswordResetDraft
            ? null
            : AppRoutes.forgotPassword,
        builder: (context, state) => BlocProvider(
          create: (_) => ResetPasswordCubit(sl()),
          child: ResetPasswordScreen(draft: state.extra! as PasswordResetDraft),
        ),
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
            // One shared instance, also used by the chat history screen.
            BlocProvider.value(value: sl<AssistantCubit>()),
            // One shared instance, also used by the thank-you inbox.
            BlocProvider.value(value: sl<ThanksCubit>()),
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
                builder: (context, state) => const AssistantScreen(),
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
                builder: (context, state) => BlocProvider(
                  create: (_) {
                    final cubit = ProfileCubit(sl());
                    unawaited(cubit.load());
                    return cubit;
                  },
                  child: const ProfileScreen(),
                ),
              ),
            ],
          ),
        ],
      ),
      _rootRoute(
        AppRoutes.caseDetail,
        (context, state) => BlocProvider(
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
        redirect: (context, state) =>
            state.extra is CharityCase || state.extra is DonationStart
                ? null
                : AppRoutes.caseDetailPath(state.pathParameters['id']!),
        builder: (context, state) {
          final extra = state.extra;
          final start = extra is DonationStart
              ? extra
              : DonationStart(charityCase: extra! as CharityCase);
          return BlocProvider(
            create: (_) => DonationFlowCubit(
              createDonation: sl(),
              charityCase: start.charityCase,
              initialAmount: start.amount,
            ),
            child: const DonationFlowScreen(),
          );
        },
      ),
      _rootRoute(
        AppRoutes.assistantHistory,
        (context, state) => BlocProvider.value(
          value: sl<AssistantCubit>(),
          child: const ChatHistoryScreen(),
        ),
      ),
      _rootRoute(
        AppRoutes.donations,
        (context, state) => BlocProvider(
          create: (_) {
            final cubit = DonationHistoryCubit(sl());
            unawaited(cubit.load());
            return cubit;
          },
          child: const DonationHistoryScreen(),
        ),
      ),
      _rootRoute(
        AppRoutes.donationDetail,
        (context, state) => BlocProvider(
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
      _rootRoute(
        AppRoutes.notifications,
        (context, state) => BlocProvider.value(
          value: sl<NotificationsCubit>(),
          child: const NotificationsScreen(),
        ),
      ),
      _rootRoute(
        AppRoutes.editProfile,
        (context, state) => BlocProvider(
          create: (_) => AccountActionsCubit(
            updateProfile: sl(),
            deleteAccount: sl(),
          ),
          child: const EditProfileScreen(),
        ),
      ),
      _rootRoute(
        AppRoutes.settings,
        (context, state) => BlocProvider(
          create: (_) => AccountActionsCubit(
            updateProfile: sl(),
            deleteAccount: sl(),
          ),
          child: const SettingsScreen(),
        ),
      ),
      _rootRoute(
        AppRoutes.notificationPreferences,
        (context, state) => const NotificationPreferencesScreen(),
      ),
      _rootRoute(AppRoutes.about, (context, state) => const AboutScreen()),
      _rootRoute(AppRoutes.terms, (context, state) => const TermsScreen()),
      _rootRoute(AppRoutes.privacy, (context, state) => const PrivacyScreen()),
      _rootRoute(AppRoutes.help, (context, state) => const HelpScreen()),
      _rootRoute(
        AppRoutes.diagnostics,
        (context, state) => DiagnosticsScreen(
          service: sl<DiagnosticsService>(),
          push: sl<PushService>(),
        ),
      ),
      _rootRoute(
        AppRoutes.thanks,
        (context, state) => BlocProvider.value(
          value: sl<ThanksCubit>(),
          child: const ThanksScreen(),
        ),
      ),
      _rootRoute(
        AppRoutes.thankYouDetail,
        (context, state) => BlocProvider.value(
          value: sl<ThanksCubit>(),
          child: ThankYouDetailScreen(
            messageId: state.pathParameters['id']!,
          ),
        ),
      ),
    ],
  );
}