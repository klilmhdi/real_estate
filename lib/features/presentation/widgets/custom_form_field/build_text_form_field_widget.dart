import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/utils/color/color.dart';

Widget customTextField({
  required TextEditingController controller,
  required String hintText,
  required String icon,
  String? Function(String?)? validator,
  bool obscureText = false,
  bool enable = true,
  TextInputType keyboardType = TextInputType.text,
  Widget? suffixWidget,
}) => TextFormField(
  controller: controller,
  keyboardType: keyboardType,
  validator: validator,
  enabled: enable,
  obscureText: obscureText,
  decoration: InputDecoration(
    hintText: hintText,
    hintStyle: const TextStyle(color: AppColor.darkGray, fontWeight: FontWeight.w300),
    prefixIcon: Padding(
      padding: EdgeInsets.all(12.sp),
      child: SvgPicture.asset(icon, height: 14.h, width: 14.w, color: Color(0xFF6A6A6A)),
    ),
    suffixIcon: suffixWidget ?? SizedBox(),
    suffixStyle: const TextStyle(color: AppColor.secondary),
    fillColor: AppColor.lightGray,
    filled: true,
    contentPadding: EdgeInsets.symmetric(vertical: 20.w),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(10.sp)),
      borderSide: BorderSide.none,
    ),
  ),
);
