import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:real_estate/core/utils/color/color.dart';

Widget customButtonWithCircleAvatar({required IconData icon, required void Function() onTap}) => InkWell(
  onTap: onTap,
  hoverColor: Colors.transparent,
  focusColor: Colors.transparent,
  splashColor: Colors.transparent,
  highlightColor: Colors.transparent,
  child: CircleAvatar(
    radius: 20.r,
    backgroundColor: AppColor.lightGray,
    child: Icon(icon, color: AppColor.primaryDarkTitle, size: 14.sp),
  ),
);

Widget customButtonWithCircleAvatarAndSvgIcon({required String icon, required void Function() onTap, double radius = 20}) => InkWell(
  onTap: onTap,
  hoverColor: Colors.transparent,
  focusColor: Colors.transparent,
  splashColor: Colors.transparent,
  highlightColor: Colors.transparent,
  child: CircleAvatar(
    radius: radius.r,
    backgroundColor: AppColor.lightGray,
    child: SvgPicture.asset(icon, color: AppColor.primaryDarkTitle, height: 14.sp, width: 14.sp),
  ),
);
