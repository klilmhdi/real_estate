import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate/core/utils/assets/app_assets.dart';

Widget appIconPicture(double size, {Color? color}) =>
    Image.asset(AppAssets.icon, height: size.h, width: size.w, color: color);
