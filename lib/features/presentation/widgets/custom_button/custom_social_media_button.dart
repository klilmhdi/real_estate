import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:real_estate/core/utils/color/color.dart';

Widget buildSocialMediaButton({required String icon, required void Function() onPressed}) => InkWell(
  onTap: onPressed,
  child: Container(
    width: 150.h,
    height: 70.w,
    decoration: BoxDecoration(
      color: AppColor.lightGray,
      borderRadius: BorderRadius.circular(16.sp),
      shape: BoxShape.rectangle,
    ),
    child: Center(child: SvgPicture.asset(icon)),
  ),
);
