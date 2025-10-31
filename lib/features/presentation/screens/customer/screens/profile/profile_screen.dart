import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate/core/utils/assets/app_assets.dart';
import 'package:real_estate/core/utils/color/color.dart';
import 'package:real_estate/core/utils/fonts/font_size.dart';
import 'package:real_estate/features/presentation/widgets/custom_appbar/custom_appbar.dart';
import 'package:real_estate/features/presentation/widgets/custom_button/custom_button_with_circle_avatar_widget.dart';
import 'package:real_estate/features/presentation/widgets/custom_cards/build_estates_cards.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppbar(
        context,
        title: 'Profile',
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: customButtonWithCircleAvatarAndSvgIcon(icon: AppAssets.setting2, onTap: () {}),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Stack(
                alignment: AlignmentGeometry.center,
                children: [
                  EstatesCards.primaryAvatar(
                    name: 'Khaleel Mahdi',
                    image: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d',
                  ),
                  Positioned(
                    bottom: 30,
                    right: 10,
                    child: CircleAvatar(
                      backgroundColor: AppColor.secondary,
                      radius: 15.r,
                      child: Icon(Icons.edit, color: AppColor.primaryWhite, size: 12),
                    ),
                  ),
                ],
              ),
              Text(
                'khaleel@mahdi.egy',
                style: TextStyle(
                  fontSize: FontSize.font14size,
                  fontWeight: FontWeight.w400,
                  color: AppColor.primaryTitle,
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}
