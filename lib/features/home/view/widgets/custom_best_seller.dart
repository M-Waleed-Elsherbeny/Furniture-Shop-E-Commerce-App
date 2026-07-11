import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/functions/spacer.dart';
import '../../../../core/styles/colors/app_colors.dart';
import '../../../../core/styles/fonts/app_text_style.dart';
import '../../../../core/widgets/custom_text.dart';
import '../../models/products_model.dart';

class CustomBestSeller extends StatelessWidget {
  const CustomBestSeller({super.key, required this.products});
  final ProductsModel products;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 265.w,
      height: 110.h,
      child: Card(
        color: AppColors.kWhiteColor,
        child: Row(
          children: [
            widthSpace(5),
            Container(
              width: 106.w,
              height: 90.h,
              decoration: BoxDecoration(
                color: AppColors.kBackgroundGreyColor,
                borderRadius: BorderRadius.circular(12.r),
              ),
              padding: EdgeInsets.only(top: 12.h, right: 10.w),
              alignment: Alignment.center,
              child: Column(
                children: [
                  Image.asset(
                    products.image, // AppAssets.chairBlueImage,
                    width: 70.w,
                    height: 55.h,
                    fit: BoxFit.contain,
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 5.w,
                    ),
                    child: Row(
                      children: [
                        const Spacer(),
                        Container(
                          width: 40.w,
                          height: 20.h,
                          decoration: BoxDecoration(
                            color: AppColors.kGreenPrimaryColor,
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                          alignment: Alignment.center,
                          child: CustomText(
                            "⭐${products.rating}",
                            style: AppTextStyle.fontYellow10W400,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            widthSpace(10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  heightSpace(10),
                  CustomText(products.title, style: AppTextStyle.fontBlack16W600),
                  // heightSpace(5),
                  CustomText(
                    products.category,
                    style: AppTextStyle.fontGrey14W400.copyWith(fontSize: 12.sp),
                  ),
                  const Spacer(),
                  Row(
                    children: [
                      CustomText(
                        "\$${products.price}",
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
          ],
        ),
      ),
    );
  }
}
