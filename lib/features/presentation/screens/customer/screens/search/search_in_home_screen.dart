import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:real_estate/core/utils/assets/app_assets.dart';
import 'package:real_estate/core/utils/color/color.dart';
import 'package:real_estate/core/utils/fonts/font_size.dart';
import 'package:real_estate/features/presentation/widgets/custom_button/custom_button_with_circle_avatar_widget.dart';
import 'package:real_estate/features/presentation/widgets/custom_form_field/build_text_form_field_widget.dart';

class SearchInHomeScreen extends StatelessWidget {
  const SearchInHomeScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    body: Stack(
      children: [
        Image.asset(AppAssets.mapsCover, width: double.infinity, fit: BoxFit.cover),
        SafeArea(child: SvgPicture.asset(AppAssets.pins, fit: BoxFit.fill, width: double.infinity)),
        Positioned(
          top: 30.h,
          left: 10.w,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            spacing: 120,
            children: [
              customButtonWithCircleAvatar(icon: Icons.arrow_back_outlined, onTap: () => Navigator.pop(context)),
              Center(
                child: Text(
                  "Search",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: AppColor.primaryDarkTitle,
                    fontSize: FontSize.font18size,
                  ),
                ),
              )
            ],
          ),
        ),
        Positioned(
          top: 100.h,
          left: 10.w,
          right: 10.w,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            spacing: 10,
            children: [
              Flexible(
                flex: 5,
                child: customTextField(
                  controller: TextEditingController(),
                  hintText: 'Search by Address, City, or ZIP',
                  icon: AppAssets.search,
                ),
              ),
              Flexible(
                child: Container(
                  width: 50.w,
                  height: 50.h,
                  decoration: BoxDecoration(color: AppColor.secondary, borderRadius: BorderRadius.circular(12.sp)),
                  child: Center(child: SvgPicture.asset(AppAssets.filter)),
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
