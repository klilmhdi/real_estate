import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/utils/assets/app_assets.dart';
import '../../../../core/utils/color/color.dart';

Widget buildFavouriteButton({required void Function() onTap}) => InkWell(
  onTap: onTap,
  highlightColor: Colors.transparent,
  splashColor: Colors.transparent,
  focusColor: Colors.transparent,
  hoverColor: Colors.transparent,
  radius: 20.r,
  child: Container(
    width: 28.w,
    height: 28.w,
    decoration: BoxDecoration(color: AppColor.primary, shape: BoxShape.circle),
    child: Padding(
      padding: const EdgeInsets.all(8.0),
      child: SvgPicture.asset(AppAssets.favourite, color: AppColor.primaryWhite),
    ),
  ),
);