import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:mxpertz_task/core/const/app_colors.dart';
import 'package:mxpertz_task/core/theme/input_decoration_theme.dart';
import 'package:mxpertz_task/firebase_options.dart';
import 'package:mxpertz_task/views/splash/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mxpertz',
      theme: ThemeData(
        fontFamily: 'Poppins',
        inputDecorationTheme: inputDecorationThemeData,
        colorScheme: .fromSeed(seedColor: AppColors.primary),
        scaffoldBackgroundColor: AppColors.white,
        appBarTheme: AppBarThemeData(backgroundColor: AppColors.white),
      ),
      home: const SplashScreen(),
    );
  }
}
