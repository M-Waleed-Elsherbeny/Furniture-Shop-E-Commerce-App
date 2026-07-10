import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:furniture_shop/core/functions/spacer.dart';
import 'package:furniture_shop/core/styles/colors/app_colors.dart';
import 'package:furniture_shop/core/styles/fonts/app_text_style.dart';
import 'package:furniture_shop/features/home/models/categories_items.dart';
import 'package:furniture_shop/features/home/view/widgets/custom_app_bar_title.dart';
import 'package:furniture_shop/features/home/view/widgets/custom_search_field.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedCategory = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.kLightGreenColor,
      appBar: AppBar(
        backgroundColor: AppColors.kLightGreenColor,
        toolbarHeight: 70.h,
        title: CustomAppBarTitle(),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 15.w),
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
              height: 40.h,
              width: double.infinity,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                separatorBuilder: (context, index) => widthSpace(10),
                itemCount: categoriesItems.length,
                itemBuilder: (context, index) {
                  final bool isSelected = index == selectedCategory;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedCategory = index;
                      });
                    },
                    child: AnimatedContainer(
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
                      padding: EdgeInsets.symmetric(
                        horizontal: 21.w,
                        vertical: 8.h,
                      ),
                      child: Text(
                        categoriesItems[index],
                        style: isSelected
                            ? AppTextStyle.kWhite16W500.copyWith(
                                fontWeight: FontWeight.w600,
                              )
                            : AppTextStyle.kPrimary16W600,
                      ),
                    ),
                  );
                },
              ),
            ),
            heightSpace(30),
          ],
        ),
      ),
    );
  }
}
