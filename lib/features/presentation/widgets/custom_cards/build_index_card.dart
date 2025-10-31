import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate/core/utils/color/color.dart';
import 'package:real_estate/core/utils/fonts/font_size.dart';

Widget buildIndexCard(index) => Container(
  width: 25.w,
  height: 25.h,
  decoration: BoxDecoration(color: AppColor.primary, borderRadius: BorderRadius.circular(5.r)),
  child: Center(
    child: Text.rich(
      textAlign: TextAlign.center,
      TextSpan(
        text: '#',
        style: TextStyle(color: AppColor.primaryWhite, fontWeight: FontWeight.bold, fontSize: FontSize.font8size),
        children: [
          TextSpan(
            text: "${(index + 1)}",
            style: TextStyle(color: AppColor.primaryWhite, fontWeight: FontWeight.bold, fontSize: FontSize.font12size),
          ),
        ],
      ),
    ),
  ),
);
