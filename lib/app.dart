import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'core/di/injection_container.dart';
import 'core/l10n/generated/app_localizations.dart';
import 'core/network/session_events.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'core/update/update_gate.dart';
import 'core/update/update_service.dart';
import 'core/widgets/connectivity_banner.dart';
import 'core/widgets/skeleton_theme.dart';
import 'features/auth/presentation/bloc/auth_session/auth_session_cubit.dart';
import 'features/settings/presentation/bloc/settings/settings_cubit.dart';

class KheirApp extends StatefulWidget {
  const KheirApp({super.key});

  @override
  State<KheirApp> createState() => _KheirAppState();
}

class _KheirAppState extends State<KheirApp> with WidgetsBindingObserver {
  late Locale _deviceLocale = _resolve(
    WidgetsBinding.instance.platformDispatcher.locale,
  );

  /// Created once. A new router on every rebuild would reset navigation.
  final GoRouter _router = createRouter();

  final UpdateService _updateService = UpdateService(
    FirebaseRemoteConfig.instance,
  );

  /// English is the default. Arabic is used when the device language is Arabic.
  static Locale _resolve(Locale device) {
    final isSupported = AppLocalizations.supportedLocales.any(
      (locale) => locale.languageCode == device.languageCode,
    );
    return isSupported ? Locale(device.languageCode) : const Locale('en');
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _router.dispose();
    super.dispose();
  }

  @override
  void didChangeLocales(List<Locale>? locales) {
    setState(() {
      _deviceLocale = _resolve(
        WidgetsBinding.instance.platformDispatcher.locale,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => AuthSessionCubit(
            getCurrentUser: sl(),
            logoutUser: sl(),
            sessionExpired: sl<SessionEvents>().expired,
          ),
        ),
        BlocProvider(create: (_) => SettingsCubit(sl())),
      ],
      child: BlocBuilder<SettingsCubit, SettingsState>(
        builder: (context, settings) {
          // A language chosen in Settings wins over the phone's language.
          final locale = settings.localeCode != null
              ? Locale(settings.localeCode!)
              : _deviceLocale;
          return MaterialApp.router(
            debugShowCheckedModeBanner: false,
            onGenerateTitle: (context) => AppLocalizations.of(context).appName,
            locale: locale,
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            theme: AppTheme.light(locale),
            darkTheme: AppTheme.dark(locale),
            themeMode: settings.themeMode,
            routerConfig: _router,
            // Above every screen: the force-update cover, the offline
            // banner and the loading-skeleton look.
            builder: (context, child) => UpdateGate(
              service: _updateService,
              child: ConnectivityBanner(
                child: SkeletonTheme(child: child ?? const SizedBox()),
              ),
            ),
          );
        },
      ),
    );
  }
}
