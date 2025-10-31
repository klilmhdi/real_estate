import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate/core/utils/color/color.dart';
import 'package:real_estate/core/utils/fonts/font_size.dart';
import 'package:real_estate/features/presentation/widgets/custom_button/custom_button_with_circle_avatar_widget.dart';

PreferredSizeWidget customAppbar(context, {String title = '', List<Widget>? actions, bool isShowLeading = false}) => AppBar(
  backgroundColor: AppColor.primaryWhite,
  centerTitle: true,
  elevation: 0,
  leading: !isShowLeading ? SizedBox() : Padding(
    padding: EdgeInsets.all(8.sp),
    child: customButtonWithCircleAvatar(icon: CupertinoIcons.back, onTap: () => Navigator.maybePop(context)),
  ),
  title: Text(
    title,
    style: TextStyle(color: AppColor.primaryDarkTitle, fontSize: FontSize.font15size, fontWeight: FontWeight.bold),
  ),
  actions: actions ?? [],
);
