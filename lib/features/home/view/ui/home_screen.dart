import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:furniture_shop/core/styles/fonts/app_text_style.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          children: [
            Row(
              children: [
                Text(
                  "Discover The Best Furniture.",
                  style: AppTextStyle.kGreen26W600.copyWith(fontSize: 20.sp),
                ),
              ],
            ),
          ],
        ),
      ),
      body: Center(child: Text("Home Screen")),
    );
  }
}
