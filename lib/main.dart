import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:workforceclientapp/Controllers/NetworkController.dart';
import 'package:workforceclientapp/Controllers/ThemeController.dart';
import 'package:workforceclientapp/Others/AppThemes.dart';
import 'package:workforceclientapp/Others/AppColorsExtension.dart';
import 'package:workforceclientapp/Others/KeyboardDismissOverlay.dart';
import 'package:workforceclientapp/Others/LocaleProvider.dart';
import 'package:workforceclientapp/Others/MyColors.dart';
import 'package:workforceclientapp/Others/NotificationNavigationService.dart';
import 'package:workforceclientapp/Others/routes.dart';
import 'package:workforceclientapp/l10n/app_localizations.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:workforceclientapp/views/notification_service.dart';
import 'firebase_options.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Get.put(NetworkController(), permanent: true);
  Get.put(ThemeController(), permanent: true);
  ErrorWidget.builder = (FlutterErrorDetails details) {
    return Scaffold(
      body: Center(
        child: Text(
          details.exceptionAsString(),
          style: const TextStyle(color: Colors.red),
        ),
      ),
    );
  };
  await Firebase.initializeApp();

  // iOS foreground options
  await FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
    alert: true,
    badge: true,
    sound: true,
  );

  FlutterError.onError = (FlutterErrorDetails details) {
    FlutterError.presentError(details);
  };
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  NotificationService.init((data) {
    NotificationNavigationService.handleNotificationTap(data);
  });

  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarBrightness: Brightness.light,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarColor: Colors.transparent,
        systemNavigationBarDividerColor: Colors.transparent,
        systemNavigationBarIconBrightness: Brightness.dark,
        systemNavigationBarContrastEnforced: true),
  );
  runApp(
    ChangeNotifierProvider(
      create: (_) => LocaleProvider(),
      child: const MainApp(),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    final localeProvider = Provider.of<LocaleProvider>(context);
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      child: GetMaterialApp(
        darkTheme: AppThemes.dark,
        themeMode: ThemeMode.light,
        builder: (context, child) =>
            KeyboardDismissOverlay(child: child ?? const SizedBox()),
        navigatorKey: navigatorKey,
        debugShowCheckedModeBanner: false,
        locale: localeProvider.locale,
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        title: "Auftrag Now",
        theme: ThemeData(
            primaryColor: const Color(MyColors.themeRedColor),
            fontFamily: 'Poppins',
            primarySwatch: Colors.red,
            appBarTheme: const AppBarTheme(
              backgroundColor: Colors.white,
              surfaceTintColor: Colors.transparent,
              elevation: 0,
              systemOverlayStyle: SystemUiOverlayStyle(
                  statusBarColor: Colors.transparent,
                  statusBarBrightness: Brightness.light,
                  statusBarIconBrightness: Brightness.dark,
                  systemNavigationBarContrastEnforced: true,
                  systemNavigationBarColor: Colors.white),
            ),
            canvasColor: Colors.white,
            extensions: [AppColorsExtension.light],
            scaffoldBackgroundColor: Colors.white),
        initialRoute: AppLinks.splash_screen,
        color: Colors.white,
        getPages: AppRoutes.pages,
      ),
    );
  }
}
