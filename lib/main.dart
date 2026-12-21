import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_saas_transport/core/school_core/school_core.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'core/routes/app_router.dart';

const _appConfig = AppConfig(
  appName: 'SchoolSaaS Transport',
  appTagline: 'Vehicles, drivers, routes, live GPS & pickup/drop logs',
  allowedRoles: [AppRoles.transportManager, AppRoles.driver, AppRoles.schoolAdmin],
);

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppConfig.init();
  final prefs = await SharedPreferences.getInstance();

  runApp(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        appConfigProvider.overrideWithValue(_appConfig),
        appPrefixProvider.overrideWithValue('transport'),
      ],
      child: const SchoolSaaSRoleApp(),
    ),
  );
}

class SchoolSaaSRoleApp extends ConsumerWidget {
  const SchoolSaaSRoleApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);
    return MaterialApp.router(
      title: _appConfig.appName,
      debugShowCheckedModeBanner: false,
      locale: ref.watch(appLocaleProvider),
      theme: BrandTheme.light(kBrandColor),
      darkTheme: BrandTheme.dark(kBrandColor),
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('en'),
        Locale('hi'),
      ],
      routerConfig: router,
    );
  }
}
