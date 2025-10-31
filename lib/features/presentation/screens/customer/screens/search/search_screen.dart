import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:real_estate/core/utils/assets/app_assets.dart';
import 'package:real_estate/core/utils/color/color.dart';
import 'package:real_estate/features/presentation/widgets/custom_button/custom_button_with_circle_avatar_widget.dart';
import 'package:real_estate/features/presentation/widgets/custom_form_field/build_text_form_field_widget.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    body: Stack(
      children: [
        Positioned.fill(child: Image.asset(AppAssets.mapsCover2, fit: BoxFit.cover)),
        Positioned(
          top: 30.h,
          left: 10.w,
          right: 10.w,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            spacing: 120,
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
                        "Cairo, Egypt",
                        style: TextStyle(color: AppColor.primaryTitle, fontSize: 14.sp, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ),
              customButtonWithCircleAvatarAndSvgIcon(icon: AppAssets.settings, onTap: (){})
            ],
          ),
        ),
        Positioned(
          top: 120.h,
          left: 10.w,
          right: 10.w,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            spacing: 10,
            children: [
              Expanded(
                child: customTextField(
                  controller: TextEditingController(),
                  hintText: 'Search by Address, City, or ZIP',
                  icon: AppAssets.search,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
