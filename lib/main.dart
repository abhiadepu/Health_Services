import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
// import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'package:health_services_app/providers/auth_provider.dart';
import 'package:health_services_app/providers/health_provider.dart';
import 'package:health_services_app/providers/location_provider.dart';
import 'package:health_services_app/providers/language_provider.dart';
import 'package:health_services_app/screens/splash_screen.dart';
import 'package:health_services_app/utils/constants.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Firebase - Commented out for now
  // await Firebase.initializeApp();
  
  runApp(const HealthServicesApp());
}

class HealthServicesApp extends StatelessWidget {
  const HealthServicesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => HealthProvider()),
        ChangeNotifierProvider(create: (_) => LocationProvider()),
        ChangeNotifierProvider(create: (_) => LanguageProvider()),
      ],
      child: Consumer<LanguageProvider>(
        builder: (context, languageProvider, child) {
          return MaterialApp(
            title: languageProvider.appName,
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
              primarySwatch: Colors.blue,
              primaryColor: AppColors.primary,
              scaffoldBackgroundColor: AppColors.background,
              appBarTheme: const AppBarTheme(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                elevation: 0,
                centerTitle: true,
                titleTextStyle: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              elevatedButtonTheme: ElevatedButtonThemeData(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
              cardTheme: CardThemeData(
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              inputDecorationTheme: InputDecorationTheme(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
              ),
            ),
            localizationsDelegates: const [
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: const [
              Locale('en', 'US'),
              Locale('hi', 'IN'), // Hindi
              Locale('te', 'IN'), // Telugu
              Locale('ta', 'IN'), // Tamil
              Locale('kn', 'IN'), // Kannada
              Locale('ml', 'IN'), // Malayalam
              Locale('mr', 'IN'), // Marathi
              Locale('gu', 'IN'), // Gujarati
              Locale('bn', 'IN'), // Bengali
              Locale('pa', 'IN'), // Punjabi
              Locale('or', 'IN'), // Odia
              Locale('as', 'IN'), // Assamese
              Locale('mni', 'IN'), // Manipuri
              Locale('kok', 'IN'), // Konkani
              Locale('sa', 'IN'), // Sanskrit
              Locale('ur', 'IN'), // Urdu
            ],
            home: const SplashScreen(),
          );
        },
      ),
    );
  }
}
