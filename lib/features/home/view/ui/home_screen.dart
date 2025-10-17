import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:furniture_shop/core/functions/spacer.dart';
import 'package:furniture_shop/core/styles/colors/app_colors.dart';
import 'package:furniture_shop/core/styles/fonts/app_text_style.dart';
import 'package:furniture_shop/features/home/models/categories_items.dart';
import 'package:furniture_shop/features/home/view/widgets/custom_app_bar_title.dart';
import 'package:furniture_shop/features/home/view/widgets/custom_search_field.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.kLightGreenColor,
      appBar: AppBar(
        backgroundColor: AppColors.kLightGreenColor,
        toolbarHeight: 70.h,
        title: CustomAppBarTitle(),
      ),
      body: GestureDetector(
        onTap: () {
          FocusManager.instance.primaryFocus?.unfocus();
        },
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 25.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              heightSpace(20),
              CustomSearchField(),
              heightSpace(24),
              Text("Categories", style: AppTextStyle.kGreen20W600),
              heightSpace(14),
              SizedBox(
                height: 35.h,
                width: double.infinity,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: categoriesItems.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: Container(
                        width: 100.w,
                        decoration: BoxDecoration(
                          color: AppColors.kGreenPrimaryColor,
                          borderRadius: BorderRadius.circular(16.r),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          categoriesItems[index],
                          style: AppTextStyle.kWhite16W500,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
