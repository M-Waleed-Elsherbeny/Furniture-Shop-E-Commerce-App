import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/styles/fonts/app_text_style.dart';
import '../../../../core/styles/images/app_assets.dart';
import '../../../../core/widgets/custom_text.dart';

class CustomAppBarTitle extends StatelessWidget {
  const CustomAppBarTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CustomText(
          "Discover The Best\nFurniture.",
          style: AppTextStyle.fontGreen26W600.copyWith(fontSize: 20.sp),
        ),
        const Spacer(),
        CircleAvatar(
          minRadius: 30.r,
          backgroundColor: Colors.transparent,
          backgroundImage: const AssetImage(AppAssets.profileImage),
        ),
      ],
    );
  }
}
