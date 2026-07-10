import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:furniture_shop/core/functions/spacer.dart';
import 'package:furniture_shop/core/styles/colors/app_colors.dart';
import 'package:furniture_shop/core/styles/fonts/app_text_style.dart';
import 'package:furniture_shop/core/styles/images/app_assets.dart';
import 'package:furniture_shop/core/widgets/custom_button.dart';
import 'package:furniture_shop/features/home/view/ui/home_screen.dart';

class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.kWhiteColor,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(AppAssets.onBoardingImage),
          Padding(
            padding: EdgeInsets.only(left: 19.w, top: 36.h, right: 15.w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Enjoy Your Online\nShopping.",
                  style: AppTextStyle.fontGreen26W600,
                ),
                heightSpace(17),
                Text(
                  "Browser through all categories and shop the best furniture for your dream house",
                  style: AppTextStyle.fontGrey14W400,
                ),
                heightSpace(20),
                CustomButton(
                  text: "Get Started",
                  textStyle: AppTextStyle.fontWhite16W500,
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const HomeScreen(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
