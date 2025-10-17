import 'package:flutter/material.dart';
import 'package:furniture_shop/core/styles/colors/app_colors.dart';
import 'package:furniture_shop/features/onboarding/view/ui/on_boarding_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Furniture Shop',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.kGreenButtonColor,
        ),
      ),
      home: const OnBoardingScreen(),
    );
  }
}
