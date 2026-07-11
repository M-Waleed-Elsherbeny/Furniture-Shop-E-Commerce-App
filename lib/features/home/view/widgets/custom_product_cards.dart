import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/functions/spacer.dart';
import '../../../../core/styles/colors/app_colors.dart';
import '../../../../core/styles/fonts/app_text_style.dart';
import '../../../../core/widgets/custom_text.dart';
import '../../models/products_model.dart';

class CustomProductCards extends StatelessWidget {
  const CustomProductCards({super.key, required this.productsModel});
  final ProductsModel productsModel;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 193.w,
      height: 320.h,
      child: Card(
        color: AppColors.kWhiteColor,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 177.w,
                height: 183.h,
                decoration: BoxDecoration(
                  color: AppColors.kBackgroundGreyColor,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                padding: EdgeInsets.only(top: 15.h),
                alignment: Alignment.center,
                child: Column(
                  children: [
                    Image.asset(
                      productsModel.image, // AppAssets.chairBlueImage,
                      width: 125.w,
                      height: 143.h,
                      fit: BoxFit.contain,
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 5.w),
                      child: Row(
                        children: [
                          Container(
                            width: 35.w,
                            height: 20.h,
                            decoration: BoxDecoration(
                              color: AppColors.kRedColor,
                              borderRadius: BorderRadius.circular(10.r),
                            ),
                            alignment: Alignment.center,
                            child: CustomText(
                              "NEW",
                              style: AppTextStyle.fontWhite10W400,
                            ),
                          ),
                          const Spacer(),
                          Container(
                            width: 35.w,
                            height: 20.h,
                            decoration: BoxDecoration(
                              color: AppColors.kGreenPrimaryColor,
                              borderRadius: BorderRadius.circular(10.r),
                            ),
                            alignment: Alignment.center,
                            child: CustomText(
                              "⭐${productsModel.rating}",
                              style: AppTextStyle.fontYellow10W400,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              heightSpace(13),
              CustomText(productsModel.title, style: AppTextStyle.fontBlack16W600),
              heightSpace(5),
              CustomText(
                productsModel.category,
                style: AppTextStyle.fontGrey14W400.copyWith(fontSize: 12.sp),
              ),
              const Spacer(),
              Row(
                children: [
                  CustomText(
                    "\$${productsModel.price}",
                    style: AppTextStyle.fontBlack16W600,
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () {},
                    icon: Icon(
                      Icons.add,
                      color: AppColors.kWhiteColor,
                      size: 25.sp,
                    ),
                    style: IconButton.styleFrom(
                      backgroundColor: AppColors.kGreenButtonColor,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
