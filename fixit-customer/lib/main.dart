import 'package:cupertino_ui/cupertino_ui.dart' show GlobalCupertinoLocalizations;
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_localizations/flutter_localizations.dart' show GlobalWidgetsLocalizations;
import 'package:material_ui/material_ui.dart';
import 'package:toastification/toastification.dart';

import 'core/helpers/shared_pref_helper.dart';
import 'core/localization/locale_cubit.dart';
import 'core/routing/app_router.dart';
import 'core/theme/theme_cubit.dart';
import 'core/theme/theme_state.dart';
import 'dependency_injection.dart';
import 'l10n/app_localizations.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await dotenv.load(fileName: '.env');
  await SharedPrefHelper.init();

  try {
    await Firebase.initializeApp();
  } catch (error) {
    debugPrint('Firebase is not configured - push notifications disabled: $error');
  }

  await setupDependencies();

  runApp(const FixItApp());
}

class FixItApp extends StatelessWidget {
  const FixItApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ToastificationWrapper(
      child: MultiBlocProvider(
        providers: [
          BlocProvider<ThemeCubit>(create: (_) => getIt<ThemeCubit>()),
          BlocProvider<LocaleCubit>(create: (_) => getIt<LocaleCubit>()),
        ],
        child: BlocBuilder<ThemeCubit, ThemeState>(
          builder: (context, themeState) {
            return BlocBuilder<LocaleCubit, Locale?>(
              builder: (context, locale) {
                return MaterialApp.router(
                  title: 'FixIt',
                  debugShowCheckedModeBanner: false,
                  routerConfig: getIt<AppRouter>().router,
                  theme: ThemeCubit.lightTheme,
                  darkTheme: ThemeCubit.darkTheme,
                  themeMode: themeState.themeMode,
                  locale: locale,
                  supportedLocales: AppLocalizations.supportedLocales,
                  localizationsDelegates: const [
                    AppLocalizations.delegate,
                    GlobalMaterialLocalizations.delegate,
                    GlobalWidgetsLocalizations.delegate,
                    GlobalCupertinoLocalizations.delegate,
                  ],
                );
              },
            );
          },
        ),
      ),
    );
  }
}
