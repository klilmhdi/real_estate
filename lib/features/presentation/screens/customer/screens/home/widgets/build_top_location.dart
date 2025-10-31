import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate/core/extensions/screen_size_extension.dart';

import '../../../../../../../core/utils/assets/app_assets.dart';
import '../../../../../../../core/utils/color/color.dart';
import '../../../../../../../core/utils/fonts/font_size.dart';

Widget buildTopLocationCard() {
  final List<Map<String, String>> locations = [
    {'name': 'Cairo', 'image': AppAssets.cairo},
    {'name': 'Gaza', 'image': AppAssets.cairo},
    {'name': 'Jerusalem', 'image': AppAssets.cairo},
  ];
  return SingleChildScrollView(
    scrollDirection: Axis.horizontal,
    physics: BouncingScrollPhysics(),
    child: Row(
      children:
          locations
              .map(
                (location) => Container(
                  margin: EdgeInsets.only(right: 10.w),
                  padding: EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(color: AppColor.lightGray, borderRadius: BorderRadius.circular(40.r)),
                  child: Row(
                    children: [
                      ClipOval(child: Image.asset(location['image']!, width: 45.w, height: 45.h, fit: BoxFit.cover)),
                      12.kW,
                      Text(
                        location['name']!,
                        style: TextStyle(
                          fontSize: FontSize.font16size,
                          fontWeight: FontWeight.w500,
                          color: AppColor.primaryDarkTitle,
                        ),
                      ),
                    ],
                  ),
                ),
              )
              .toList(),
    ),
  );
}
