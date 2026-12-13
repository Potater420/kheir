import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/assistant/data/datasources/assistant_remote_datasource.dart';
import '../../features/assistant/data/datasources/conversation_storage.dart';
import '../../features/assistant/data/datasources/mock_assistant_datasource.dart';
import '../../features/assistant/data/repositories/assistant_repository_impl.dart';
import '../../features/assistant/domain/repositories/assistant_repository.dart';
import '../../features/assistant/domain/usecases/assistant_usecases.dart';
import '../../features/assistant/presentation/bloc/assistant/assistant_cubit.dart';
import '../../features/auth/data/datasources/auth_remote_datasource.dart';
import '../../features/auth/data/datasources/laravel_auth_remote_datasource.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/domain/usecases/get_current_user.dart';
import '../../features/auth/domain/usecases/login_user.dart';
import '../../features/auth/domain/usecases/logout_user.dart';
import '../../features/auth/domain/usecases/register_user.dart';
import '../../features/auth/domain/usecases/request_password_reset.dart';
import '../../features/auth/domain/usecases/request_registration_code.dart';
import '../../features/auth/domain/usecases/reset_password.dart';
import '../../features/cases/data/datasources/cases_remote_datasource.dart';
import '../../features/cases/data/datasources/mock_cases_datasource.dart';
import '../../features/cases/data/repositories/cases_repository_impl.dart';
import '../../features/cases/domain/repositories/cases_repository.dart';
import '../../features/cases/domain/usecases/get_case.dart';
import '../../features/cases/domain/usecases/get_cases.dart';
import '../../features/cases/domain/usecases/get_impact_summary.dart';
import '../../features/donations/data/datasources/donations_remote_datasource.dart';
import '../../features/donations/data/datasources/mock_donations_datasource.dart';
import '../../features/donations/data/repositories/donations_repository_impl.dart';
import '../../features/donations/domain/repositories/donations_repository.dart';
import '../../features/donations/domain/usecases/create_donation.dart';
import '../../features/donations/domain/usecases/get_donation.dart';
import '../../features/donations/domain/usecases/get_donations.dart';
import '../../features/notifications/data/datasources/mock_notifications_datasource.dart';
import '../../features/notifications/data/datasources/notifications_remote_datasource.dart';
import '../../features/notifications/data/repositories/notifications_repository_impl.dart';
import '../../features/notifications/domain/repositories/notifications_repository.dart';
import '../../features/notifications/domain/usecases/notification_usecases.dart';
import '../../features/notifications/presentation/bloc/notifications/notifications_cubit.dart';
import '../../features/profile/data/datasources/mock_profile_datasource.dart';
import '../../features/profile/data/datasources/profile_remote_datasource.dart';
import '../../features/profile/data/repositories/profile_repository_impl.dart';
import '../../features/profile/domain/repositories/profile_repository.dart';
import '../../features/profile/domain/usecases/delete_account.dart';
import '../../features/profile/domain/usecases/update_profile.dart';
import '../../features/thanks/data/datasources/mock_thanks_datasource.dart';
import '../../features/thanks/data/datasources/thanks_remote_datasource.dart';
import '../../features/thanks/data/repositories/thanks_repository_impl.dart';
import '../../features/thanks/domain/repositories/thanks_repository.dart';
import '../../features/thanks/domain/usecases/thanks_usecases.dart';
import '../../features/thanks/presentation/bloc/thanks/thanks_cubit.dart';
import '../diagnostics/diagnostics_service.dart';
import '../network/api_client.dart';
import '../network/session_events.dart';
import '../push/push_service.dart';
import '../storage/preferences_storage.dart';
import '../storage/token_storage.dart';

/// The app's service locator. Features register their classes here,
/// which is the one place that decides which implementation is used.
final GetIt sl = GetIt.instance;

Future<void> initDependencies() async {
  final preferences = await SharedPreferences.getInstance();
  sl.registerSingleton<PreferencesStorage>(PreferencesStorage(preferences));
  _registerCore();
  _registerAuth();
  _registerCases();
  _registerDonations();
  _registerNotifications();
  _registerProfile();
  _registerAssistant();
  _registerThanks();
}

void _registerCore() {
  sl
    ..registerLazySingleton<FlutterSecureStorage>(FlutterSecureStorage.new)
    ..registerLazySingleton<TokenStorage>(() => TokenStorage(sl()))
    ..registerLazySingleton<SessionEvents>(SessionEvents.new)
    ..registerLazySingleton<PushService>(
      () => PushService(FirebaseMessaging.instance),
    )
    ..registerLazySingleton<ApiClient>(
      () => ApiClient(storage: sl(), events: sl()),
    )
    ..registerLazySingleton<DiagnosticsService>(
      () => DiagnosticsService(push: sl(), storage: sl(), api: sl()),
    );
}

void _registerAuth() {
  sl
    ..registerLazySingleton<AuthRemoteDataSource>(
      () => LaravelAuthRemoteDataSource(api: sl(), storage: sl(), push: sl()),
    )
    ..registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(sl()))
    ..registerLazySingleton(() => GetCurrentUser(sl()))
    ..registerLazySingleton(() => LoginUser(sl()))
    ..registerLazySingleton(() => LogoutUser(sl()))
    ..registerLazySingleton(() => RegisterUser(sl()))
    ..registerLazySingleton(() => RequestPasswordReset(sl()))
    ..registerLazySingleton(() => ResetPassword(sl()))
    ..registerLazySingleton(() => RequestRegistrationCode(sl()));
}

void _registerCases() {
  sl
    // Phase 8: replace MockCasesDataSource with the Dio implementation.
    ..registerLazySingleton<CasesRemoteDataSource>(MockCasesDataSource.new)
    ..registerLazySingleton<CasesRepository>(() => CasesRepositoryImpl(sl()))
    ..registerLazySingleton(() => GetCases(sl()))
    ..registerLazySingleton(() => GetCase(sl()))
    ..registerLazySingleton(() => GetImpactSummary(sl()));
}

void _registerDonations() {
  sl
    // Later: replace MockDonationsDataSource with the Dio + real gateway one.
    ..registerLazySingleton<DonationsRemoteDataSource>(
      MockDonationsDataSource.new,
    )
    ..registerLazySingleton<DonationsRepository>(
      () => DonationsRepositoryImpl(sl()),
    )
    ..registerLazySingleton(() => CreateDonation(sl()))
    ..registerLazySingleton(() => GetDonations(sl()))
    ..registerLazySingleton(() => GetDonation(sl()));
}

void _registerNotifications() {
  sl
    // Later: replace the mock with the Dio implementation.
    ..registerLazySingleton<NotificationsRemoteDataSource>(
      MockNotificationsDataSource.new,
    )
    ..registerLazySingleton<NotificationsRepository>(
      () => NotificationsRepositoryImpl(sl()),
    )
    ..registerLazySingleton(() => GetNotifications(sl()))
    ..registerLazySingleton(() => MarkNotificationRead(sl()))
    ..registerLazySingleton(() => MarkAllNotificationsRead(sl()))
    ..registerLazySingleton(() => DismissNotification(sl()))
    // A single cubit for the app: the Home bell and the screen share it.
    ..registerLazySingleton(
      () => NotificationsCubit(
        getNotifications: sl(),
        markRead: sl(),
        markAllRead: sl(),
        dismiss: sl(),
      ),
    );
}

void _registerProfile() {
  sl
    // Later: replace the mock with the Dio implementation.
    ..registerLazySingleton<ProfileRemoteDataSource>(MockProfileDataSource.new)
    ..registerLazySingleton<ProfileRepository>(
      () => ProfileRepositoryImpl(sl()),
    )
    ..registerLazySingleton(() => UpdateProfile(sl()))
    ..registerLazySingleton(() => DeleteAccount(sl()));
}

void _registerAssistant() {
  sl
    // Later: replace the mock with the backend's AI.
    ..registerLazySingleton<AssistantRemoteDataSource>(
      MockAssistantDataSource.new,
    )
    ..registerLazySingleton(() => ConversationStorage(sl(), sl()))
    ..registerLazySingleton<AssistantRepository>(
      () => AssistantRepositoryImpl(sl(), sl()),
    )
    ..registerLazySingleton(() => InterpretMessage(sl()))
    ..registerLazySingleton(() => LoadConversations(sl()))
    ..registerLazySingleton(() => SaveConversations(sl()))
    // A single cubit for the app: the chat tab and the history share it.
    ..registerLazySingleton(
      () => AssistantCubit(
        interpret: sl(),
        loadConversations: sl(),
        saveConversations: sl(),
        getCases: sl(),
        getCase: sl(),
        getDonations: sl(),
      ),
    );
}

void _registerThanks() {
  sl
    // Later: replace the mock with the Dio implementation.
    ..registerLazySingleton<ThanksRemoteDataSource>(MockThanksDataSource.new)
    ..registerLazySingleton<ThanksRepository>(
      () => ThanksRepositoryImpl(sl()),
    )
    ..registerLazySingleton(() => GetThankYouMessages(sl()))
    ..registerLazySingleton(() => MarkThankYouRead(sl()))
    // A single cubit for the app: the Profile row, the Home card and the
    // inbox share it.
    ..registerLazySingleton(
      () => ThanksCubit(getMessages: sl(), markRead: sl()),
    );
}