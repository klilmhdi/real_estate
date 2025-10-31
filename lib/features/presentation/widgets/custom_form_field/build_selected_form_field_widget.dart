import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate/core/utils/color/color.dart';

Widget customDropdown({
  required String? value,
  required String title,
  required List<String> items,
  required ValueChanged<String?> onChanged,
  double horizontalPadding = 15,
  double verticalPadding = 5,
  double borderRadius = 10,
}) => Container(
  padding: EdgeInsets.symmetric(horizontal: horizontalPadding.w, vertical: verticalPadding.h),
  decoration: BoxDecoration(color: AppColor.lightGray, borderRadius: BorderRadius.circular(borderRadius.sp)),
  child: DropdownButtonHideUnderline(
    child: DropdownButton<String>(
      value: value,
      hint: Text(title, style: TextStyle(color: AppColor.darkGray, fontWeight: FontWeight.w300)),
      items: items.map((item) => DropdownMenuItem(value: item, child: Text(item))).toList(),
      onChanged: onChanged,
      isExpanded: true,
      icon: Icon(Icons.arrow_drop_down, color: AppColor.darkGray),
    ),
  ),
);
