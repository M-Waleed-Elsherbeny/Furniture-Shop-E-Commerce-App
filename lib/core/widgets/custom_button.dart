import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../styles/colors/app_colors.dart';
import 'custom_text.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.text,
    this.textStyle,
    this.onPressed,
    this.color,
  });
  final String text;
  final TextStyle? textStyle;
  final VoidCallback? onPressed;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed ?? () {},
      child: Container(
        width: double.infinity,
        height: 54.h,
        decoration: BoxDecoration(
          color: color ?? AppColors.kGreenButtonColor,
          borderRadius: BorderRadius.circular(30.r),
        ),
        alignment: Alignment.center,
        child: CustomText(text, style: textStyle),
      ),
    );
  }
}
