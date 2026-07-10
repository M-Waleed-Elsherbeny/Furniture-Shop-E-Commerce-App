import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:furniture_shop/core/functions/spacer.dart';
import 'package:furniture_shop/core/styles/colors/app_colors.dart';
import 'package:furniture_shop/core/styles/images/app_assets.dart';

class CustomSearchField extends StatelessWidget {
  const CustomSearchField({super.key});

  @override
  Widget build(BuildContext context) {
    return TextField(
      cursorColor: AppColors.kGreenButtonColor,
      onTapOutside: (event) => FocusScope.of(context).unfocus(),
      decoration: InputDecoration(
        filled: true,
        fillColor: AppColors.kWhiteColor,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.r),
          borderSide: BorderSide(
            color: AppColors.kGreenButtonColor,
            width: 2.w,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.r),
          borderSide: BorderSide(color: AppColors.kGreyColor),
        ),
        prefixIcon: Icon(
          Icons.search,
          color: AppColors.kGreenButtonColor,
          size: 25.sp,
        ),
        suffixIcon: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(AppAssets.lineImage, height: 25.h),
            widthSpace(10),
            Image.asset(AppAssets.settingImage, height: 20.h),
          ],
        ),
        hintText: "Search",
        hintStyle: TextStyle(color: AppColors.kGreenButtonColor),
      ),
    );
  }
}
