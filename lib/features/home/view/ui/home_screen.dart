import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:furniture_shop/core/functions/spacer.dart';
import 'package:furniture_shop/core/styles/colors/app_colors.dart';
import 'package:furniture_shop/core/styles/fonts/app_text_style.dart';
import 'package:furniture_shop/features/home/models/products_model.dart';
import 'package:furniture_shop/features/home/view/widgets/custom_app_bar_title.dart';
import 'package:furniture_shop/features/home/view/widgets/custom_categories.dart';
import 'package:furniture_shop/features/home/view/widgets/custom_product_cards.dart';
import 'package:furniture_shop/features/home/view/widgets/custom_search_field.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<String> categoriesItems = [
    "All",
    "Chair",
    "Cupboard",
    "Tables",
    "Bedroom",
    "Kitchen",
    "Bathroom",
    "Office",
  ];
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
            Text("Categories", style: AppTextStyle.fontGreen20W600),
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
                    child: CustomCategories(
                      categoriesItems: categoriesItems,
                      selectedCategory: selectedCategory,
                      isSelected: isSelected,
                      index: index,
                    ),
                  );
                },
              ),
            ),
            heightSpace(30),
            SizedBox(
              // width: 193.w,
              height: 320.h,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  return CustomProductCards(productsModel: products[index]);
                },
                itemCount: products.length,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
