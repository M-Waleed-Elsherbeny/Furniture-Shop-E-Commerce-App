import 'package:flutter/material.dart';
import 'package:furniture_shop/core/styles/images/app_assets.dart';

class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
        Image.asset(AppAssets.onBoardingImage),
      ]),
    );
  }
}