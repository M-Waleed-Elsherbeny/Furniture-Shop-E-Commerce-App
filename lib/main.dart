import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:furniture_shop/core/styles/colors/app_colors.dart';
import 'package:furniture_shop/features/onboarding/view/ui/on_boarding_screen.dart';
import 'package:google_fonts/google_fonts.dart';

void main() async {
  await ScreenUtil.ensureScreenSize();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(428, 926),
      minTextAdapt: true,
      splitScreenMode: true,
      // Use builder only if you need to use library outside ScreenUtilInit context
      builder: (_, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Furniture Shop',
          // You can use the library anywhere in the app even in theme
          theme: ThemeData(
            textTheme: GoogleFonts.interTextTheme(),
            primarySwatch: Colors.blue,
            colorScheme: ColorScheme.fromSeed(
              seedColor: AppColors.kGreenButtonColor,
            ),
          ),

          home: child,
        );
      },
      child: const OnBoardingScreen(),
    );
  }
}
