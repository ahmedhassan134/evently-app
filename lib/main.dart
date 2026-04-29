
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evenly/core/utiles/app_routes.dart';
import 'package:evenly/core/utiles/app_theme.dart';
import 'package:evenly/providers/event_provider.dart';
import 'package:evenly/providers/language_provider.dart';
import 'package:evenly/providers/theme_provider.dart';
import 'package:evenly/ui/forget_password/forget_password.dart';
import 'package:evenly/ui/home_screen/home_screen.dart';
import 'package:evenly/ui/home_screen/tabs/add_event/add_event.dart';
import 'package:evenly/ui/home_screen/tabs/favourite/favourite_screen.dart';
import 'package:evenly/ui/login/login_screen.dart';
import 'package:evenly/ui/onboarding/on_boarding.dart';
import 'package:evenly/ui/onboarding/on_boarding_screen.dart';
import 'package:evenly/ui/register/register_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'firebase_options.dart';
import 'l10n/app_localizations.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  // await EasyLocalization.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await FirebaseFirestore.instance.disableNetwork();

  runApp(MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (context)=>LanguageProvider()),
      ChangeNotifierProvider(create: (context)=>ThemeProvider()),
      ChangeNotifierProvider(create: (context) => EventProvider(),)
    ],

      child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    LanguageProvider languageProvider=Provider.of<LanguageProvider>(context);
    ThemeProvider themeProvider=Provider.of<ThemeProvider>(context);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.loginScreen,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: Locale(languageProvider.appLanguage),
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeProvider.themeApp,

      routes: {
        AppRoutes.homeScreen: (context) => HomeScreen(),
        AppRoutes.onBoardingScreen: (context) => OnBoardingScreen(),
        AppRoutes.favouriteScreen: (context) => FavouriteScreen(),
        AppRoutes.loginScreen: (context) => LoginScreen(),
        AppRoutes.registerScreen: (context) => RegisterScreen(),
        AppRoutes.addEvent: (context) => AddEventScreen(),
        AppRoutes.forgetPassword: (context) => ForgetPassword(),
        AppRoutes.OnBoarding: (context) => OnBoardScreen(),

      },
    );
  }
}
