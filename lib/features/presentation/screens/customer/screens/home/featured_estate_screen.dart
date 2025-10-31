import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate/core/extensions/screen_size_extension.dart';
import 'package:real_estate/core/utils/animations/opacity_widget_animation.dart';
import 'package:real_estate/core/utils/assets/app_assets.dart';
import 'package:real_estate/core/utils/color/color.dart';
import 'package:real_estate/core/utils/fonts/font_size.dart';
import 'package:real_estate/features/presentation/widgets/custom_appbar/custom_appbar.dart';
import 'package:real_estate/features/presentation/widgets/custom_button/custom_button_with_circle_avatar_widget.dart';
import 'package:real_estate/features/presentation/widgets/custom_form_field/build_text_form_field_widget.dart';

import '../../../../widgets/custom_switch_widgets/build_switch_grid_to_list_widget.dart';

class FeaturedEstateScreen extends StatelessWidget {
  const FeaturedEstateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppbar(
        context,
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: customButtonWithCircleAvatar(icon: Icons.settings_rounded, onTap: () {}),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 12.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DelayedWidget(
              delay: const Duration(milliseconds: 100),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 2,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20.r),
                      child: Image.asset(AppAssets.image1, fit: BoxFit.cover, height: 300.h),
                    ),
                  ),
                  10.kW,
                  Expanded(
                    child: Column(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(20.r),
                          child: Image.asset(AppAssets.image5, fit: BoxFit.cover, height: 145.h),
                        ),
                        10.kH,
                        ClipRRect(
                          borderRadius: BorderRadius.circular(20.r),
                          child: Image.asset(AppAssets.image3, fit: BoxFit.cover, height: 145.h),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            10.kH,
            DelayedWidget(
              delay: const Duration(milliseconds: 200),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Featured Estates',
                    style: TextStyle(
                      color: AppColor.primaryDarkTitle,
                      fontSize: FontSize.font25size,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Our recommended real estates exclusive for you.',
                    style: TextStyle(
                      color: AppColor.primaryTitle,
                      fontSize: FontSize.font14size,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            25.kH,
            DelayedWidget(
              delay: const Duration(milliseconds: 300),
              child: InkWell(
                hoverColor: Colors.transparent,
                focusColor: Colors.transparent,
                splashColor: Colors.transparent,
                highlightColor: Colors.transparent,
                child: customTextField(
                  controller: TextEditingController(),
                  hintText: 'Search in featured estate',
                  enable: false,
                  icon: AppAssets.search,
                ),
              ),
            ),
            28.kH,
            DelayedWidget(
              delay: const Duration(milliseconds: 400),
              child: BuildSwitchGridToListWidget(title: ' estates', value: '70'),
            ),
          ],
        ),
      ),
    );
  }
}
