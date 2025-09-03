import 'package:contacts_app/core/theme/app_colors/app_colors.dart';
import 'package:contacts_app/home/screens/home_screen.dart';
import 'package:contacts_app/splash/screens/splash_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: AppColors.darkBlue,
      ),
      home: SplashScreen(),
      routes: {'/home': (context) => const HomeScreen()},
    );
  }
}
