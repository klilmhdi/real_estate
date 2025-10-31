import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:real_estate/core/enum/transition_type_enum.dart';
import 'package:real_estate/core/extensions/screen_size_extension.dart';
import 'package:real_estate/core/utils/animations/opacity_widget_animation.dart';
import 'package:real_estate/core/utils/animations/route_transitions_animation.dart';
import 'package:real_estate/features/presentation/screens/customer/screens/search/search_in_home_screen.dart';
import 'package:real_estate/features/presentation/widgets/custom_form_field/build_text_form_field_widget.dart';

import '../../../../../../../core/utils/assets/app_assets.dart';
import '../../../../../../../core/utils/color/color.dart';
import '../../../../../../../core/utils/fonts/font_size.dart';

Widget buildHeaderWidget(context, {required String city, required String country, required String name}) => Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  spacing: 15,
  children: [
    Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          height: 50.h,
          width: 160.w,
          decoration: BoxDecoration(
            color: AppColor.lightGray,
            borderRadius: BorderRadius.circular(30.sp),
            border: Border.all(color: AppColor.darkGray, width: 1),
          ),
          child: Padding(
            padding: EdgeInsets.all(16.sp),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.start,
              spacing: 8,
              children: [
                SvgPicture.asset(AppAssets.map, width: 12.w, height: 12.h, color: AppColor.primaryTitle),
                Text(
                  "$city, $country",
                  style: TextStyle(color: AppColor.primaryTitle, fontSize: 14.sp, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ),
        Row(
          spacing: 10,
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                CircleAvatar(backgroundColor: AppColor.primary, radius: 26.sp),
                CircleAvatar(
                  backgroundColor: AppColor.primaryWhite,
                  radius: 25.sp,
                  child: SvgPicture.asset(AppAssets.notification, width: 20.w, height: 20.h),
                ),
              ],
            ),
            Stack(
              alignment: Alignment.center,
              children: [
                CircleAvatar(backgroundColor: AppColor.secondary, radius: 26.sp),
                CircleAvatar(
                  backgroundColor: AppColor.primaryWhite,
                  radius: 25.sp,
                  backgroundImage: AssetImage(AppAssets.me),
                ),
              ],
            ),
          ],
        ),
      ],
    ),
    5.kH,
    Padding(
      padding: EdgeInsets.symmetric(horizontal: 23.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 10,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text.rich(
                TextSpan(
                  text: "Hey, ",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: FontSize.font25size, color: AppColor.primaryTitle),
                  children: [
                    TextSpan(
                      text: '$name!',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: FontSize.font25size,
                        color: AppColor.primaryDarkTitle,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                "Let's start exploring.",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: FontSize.font25size, color: AppColor.primaryTitle),
              ),
            ],
          ),
          DelayedWidget(
            delay: const Duration(milliseconds: 300),
            child: InkWell(
              onTap: () => RouteTransitionAnimation.navToWithTransition(context, SearchInHomeScreen(), TransitionTypeEnum.fade),
              hoverColor: Colors.transparent,
              focusColor: Colors.transparent,
              splashColor: Colors.transparent,
              highlightColor: Colors.transparent,
              child: customTextField(
                controller: TextEditingController(),
                hintText: 'Search House, Apartment, etc',
                enable: false,
                icon: AppAssets.search,
              ),
            ),
          ),
        ],
      ),
    ),
  ],
);
