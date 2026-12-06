import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';

import '../../features/auth/data/datasources/auth_remote_datasource.dart';
import '../../features/auth/data/datasources/laravel_auth_remote_datasource.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/domain/usecases/get_current_user.dart';
import '../../features/auth/domain/usecases/login_user.dart';
import '../../features/auth/domain/usecases/logout_user.dart';
import '../../features/auth/domain/usecases/register_user.dart';
import '../../features/auth/domain/usecases/request_registration_code.dart';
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
import '../network/api_client.dart';
import '../network/session_events.dart';
import '../push/push_service.dart';
import '../storage/token_storage.dart';

/// The app's service locator. Features register their classes here,
/// which is the one place that decides which implementation is used.
final GetIt sl = GetIt.instance;

Future<void> initDependencies() async {
  _registerCore();
  _registerAuth();
  _registerCases();
  _registerDonations();
  _registerNotifications();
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
