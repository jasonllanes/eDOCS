import 'dart:async';
import 'dart:io';
import 'dart:developer' as developer;
import 'package:eTemplatePad/app/config/bindings.dart';
import 'package:eTemplatePad/app/config/colors.config.dart';
import 'package:eTemplatePad/screens/auth/login/login.dart';
import 'package:eTemplatePad/screens/auth/signup/signup.dart';
import 'package:eTemplatePad/screens/home/home.dart';
import 'package:eTemplatePad/screens/splash/splash.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

// We'll defer WebView initialization to when it's actually needed
// import 'package:webview_flutter_android/webview_flutter_android.dart';
// import 'package:webview_flutter_wkwebview/webview_flutter_wkwebview.dart';

void main() {
  // Wrap the app in a zone that catches errors
  runZonedGuarded(
    () async {
      WidgetsFlutterBinding.ensureInitialized();

      // Load environment variables from .env file
      await dotenv.load(fileName: ".env");

      developer.log('App initialization started');

      // We're deferring WebView initialization until it's needed
      // This can help avoid crashes during app startup

      // Run the app with error catching
      runApp(const MyApp());
    },
    (error, stackTrace) {
      // This catches any errors that happen within the Flutter framework
      developer.log('FATAL ERROR:', error: error, stackTrace: stackTrace);
    },
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      initialBinding: AppBindings(),
      theme: ThemeData(
        fontFamily: 'Raleway',
        textTheme: GoogleFonts.ralewayTextTheme(),
        primaryColor: ColorsConfig.primary,
        appBarTheme: const AppBarTheme(
          titleTextStyle: TextStyle(fontFamily: 'Raleway'),
        ),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            textStyle: const TextStyle(fontFamily: 'Raleway'),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            textStyle: const TextStyle(fontFamily: 'Raleway'),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            textStyle: const TextStyle(fontFamily: 'Raleway'),
          ),
        ),
        useMaterial3: false,
      ),
      routes: {
        '/': (context) => const SplashScreen(),
        '/home': (context) => const Home(),
        '/login': (context) => LogIn(),
        '/signup': (context) => const SignUp(),
      },
    );
  }
}
