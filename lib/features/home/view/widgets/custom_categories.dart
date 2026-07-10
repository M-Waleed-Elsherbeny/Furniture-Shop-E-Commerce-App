import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:furniture_shop/core/styles/colors/app_colors.dart';
import 'package:furniture_shop/core/styles/fonts/app_text_style.dart';

class CustomCategories extends StatelessWidget {
  const CustomCategories({
    super.key,
    required this.categoriesItems,
    required this.selectedCategory,
    required this.isSelected,
    required this.index,
  });
  final List categoriesItems;
  final int selectedCategory, index;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 600),
      curve: Curves.easeInOut,
      height: 35.h,
      decoration: BoxDecoration(
        color: isSelected
            ? AppColors.kGreenPrimaryColor
            : AppColors.kBackgroundGreyColor,
        borderRadius: BorderRadius.circular(20.r),
      ),
      alignment: Alignment.center,
      padding: EdgeInsets.symmetric(horizontal: 21.w, vertical: 8.h),
      child: Text(
        categoriesItems[index],
        style: isSelected
            ? AppTextStyle.fontWhite16W500.copyWith(fontWeight: FontWeight.w600)
            : AppTextStyle.fontPrimary16W600,
      ),
    );
  }
}
