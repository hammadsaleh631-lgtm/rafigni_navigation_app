import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:rafigni_navigation_app/l10n/app_localizations.dart';
import 'package:rafigni_navigation_app/core/routes/router_generatore.dart';
import 'package:rafigni_navigation_app/core/di/injection_container.dart' as di;
import 'package:rafigni_navigation_app/core/constants/app_constants.dart';
import 'package:rafigni_navigation_app/presentation/auth/bloc/auth_bloc.dart';
import 'package:rafigni_navigation_app/presentation/auth/bloc/auth_event.dart';
import 'package:rafigni_navigation_app/presentation/rides/bloc/ride_bloc.dart';
import 'package:rafigni_navigation_app/presentation/inbox/bloc/chat_bloc.dart';
import 'package:rafigni_navigation_app/presentation/home/bloc/map_bloc.dart';
import 'package:rafigni_navigation_app/presentation/home/bloc/role_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await Supabase.initialize(
      url: AppConstants.supabaseUrl,
      anonKey: AppConstants.supabaseAnonKey,
    );
  } catch (e) {
    debugPrint('Supabase init failed. Please provide real keys: $e');
  }

  await di.init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => di.sl<AuthBloc>()..add(AuthCheckRequested()),
        ),
        BlocProvider(
          create: (_) => di.sl<RideBloc>(),
        ),
        BlocProvider(
          create: (_) => di.sl<ChatBloc>(),
        ),
        BlocProvider(
          create: (_) => di.sl<MapBloc>(),
        ),
        BlocProvider(
          create: (_) => di.sl<RoleBloc>(),
        ),
      ],
      child: ScreenUtilInit(
        designSize: const Size(360, 860),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (_, child) {
          return MaterialApp.router(
            routerConfig: RouterGeneratoreConfig.goRouter,
            debugShowCheckedModeBanner: false,
            title: 'Rafigni',
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: const [
              Locale('en'),
              Locale('ar'),
              Locale('fr'),
            ],
            theme: ThemeData(useMaterial3: true, brightness: Brightness.light),
            darkTheme: ThemeData(
              useMaterial3: true,
              brightness: Brightness.dark,
            ),
            themeMode: ThemeMode.light,
          );
        },
      ),
    );
  }
}
