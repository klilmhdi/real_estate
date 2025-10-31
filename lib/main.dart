import 'dart:async' as HydratedBlocOverrides;
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:path_provider/path_provider.dart';
import 'package:real_estate/core/bloc_observer.dart';
import 'package:real_estate/core/enum/gender_enum.dart';
import 'package:real_estate/core/enum/role_enum.dart';
import 'package:real_estate/core/services/hive_service.dart';
import 'package:real_estate/core/services/shared_preferences_service.dart';
import 'package:real_estate/core/utils/string/app_strings.dart';
import 'package:real_estate/core/utils/style/style.dart';
import 'package:real_estate/features/data/entity/user_entity.dart';
import 'package:real_estate/features/presentation/manage/auth/signup_as_customer/signup_as_customer_cubit.dart';
import 'package:real_estate/features/presentation/manage/layout/customer_layout/customer_layout_cubit.dart';
import 'package:real_estate/features/presentation/manage/onboarding/onboarding_cubit.dart';

import 'core/utils/color/color.dart';
import 'features/presentation/manage/themes_and_language/themes_and_languages_cubit.dart';
import 'features/presentation/screens/customer/layout.dart';
import 'features/presentation/screens/intro/getstarted_screen.dart';
import 'generated/l10n.dart';

void main() async {
  /// Run everything in the same zone
  HydratedBlocOverrides.runZoned(() async {
    WidgetsBinding widgetsFlutterBinding = WidgetsFlutterBinding.ensureInitialized();

    /// init blocs observer
    Bloc.observer = MyBlocObserver();

    /// init shared preferences
    await SharedPrefer().initPreferences();

    /// lock orientation
    await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

    /// handle flutter errors
    FlutterError.onError = (FlutterErrorDetails details) {
      if (kDebugMode) {
        FlutterError.dumpErrorToConsole(details);
      } else {
        Zone.current.handleUncaughtError(details.exception, details.stack!);
      }
    };

    /// ✅ تهيئة Hive مرة واحدة فقط
    await Hive.initFlutter();

    /// ✅ تسجيل الـAdapters مرة واحدة فقط
    Hive.registerAdapter(UserEntityAdapter());
    Hive.registerAdapter(RoleEnumAdapter());
    Hive.registerAdapter(GenderEnumAdapter());

    /// ✅ تهيئة الـHiveService
    await HiveService().init();

    /// setup splash
    FlutterNativeSplash.preserve(widgetsBinding: widgetsFlutterBinding);
    FlutterNativeSplash.remove();

    /// prepare hydrated storage
    HydratedBloc.storage = await HydratedStorage.build(
      storageDirectory:
          kIsWeb ? HydratedStorageDirectory.web : HydratedStorageDirectory((await getTemporaryDirectory()).path),
    );

    runApp(
      MultiRepositoryProvider(providers: [RepositoryProvider(create: (context) => HiveService())], child: MyApp()),
    );
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<OnboardingCubit>(create: (context) => OnboardingCubit()),
        BlocProvider<SignupAsCustomerCubit>(create: (context) => SignupAsCustomerCubit()),
        BlocProvider<CustomerLayoutCubit>(create: (context) => CustomerLayoutCubit()),
        BlocProvider<ThemesAndLanguagesCubit>(
          create: (context) => ThemesAndLanguagesCubit()..setLanguage(languageCode: null),
        ),
      ],
      child: FutureBuilder<bool>(
        future: _checkLoginStatus(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return MaterialApp(debugShowCheckedModeBanner: false, home: const LoadingScreen());
          }

          final isLoggedIn = snapshot.data ?? false;
          return BlocBuilder<ThemesAndLanguagesCubit, ThemesAndLanguagesState>(
            builder: (context, state) {
              return ScreenUtilInit(
                designSize: const Size(360, 690),
                minTextAdapt: true,
                splitScreenMode: true,
                builder:
                    (_, __) => MaterialApp(
                      debugShowCheckedModeBanner: false,
                      title: AppStrings.appTitle,
                      theme: AppStyle(themeIndex: state.themeCurrentIndex).currentTheme,
                      themeMode: ThemeMode.light,
                      locale: Locale(state.languageCode),
                      localizationsDelegates: const [
                        S.delegate,
                        GlobalMaterialLocalizations.delegate,
                        GlobalWidgetsLocalizations.delegate,
                        GlobalCupertinoLocalizations.delegate,
                      ],
                      home: isLoggedIn ? const CustomerLayout() : const GetStartedScreen(),
                    ),
              );
            },
          );
        },
      ),
    );
  }

  Future<bool> _checkLoginStatus() async {
    try {
      final isLoggedIn = await SharedPrefer().isUserLoggedIn();
      return isLoggedIn;
    } catch (e) {
      debugPrint('❌ Error checking login status: $e');
      return false;
    }
  }
}

class LoadingScreen extends StatelessWidget {
  const LoadingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(color: AppColor.secondary, shape: BoxShape.circle),
              child: Icon(Icons.home, size: 80, color: Colors.white),
            ),
            const SizedBox(height: 30),
            CircularProgressIndicator(color: AppColor.secondary),
            const SizedBox(height: 20),
            Text(
              'جاري التحميل...',
              style: TextStyle(fontSize: 16, color: AppColor.darkGray, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
