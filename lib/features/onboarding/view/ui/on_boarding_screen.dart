import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/functions/spacer.dart';
import '../../../../core/styles/colors/app_colors.dart';
import '../../../../core/styles/fonts/app_text_style.dart';
import '../../../../core/styles/images/app_assets.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_text.dart';
import '../../../home/view/ui/home_screen.dart';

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
                CustomText(
                  "Enjoy Your Online\nShopping.",
                  style: AppTextStyle.fontGreen26W600,
                ),
                heightSpace(17),
                CustomText(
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
