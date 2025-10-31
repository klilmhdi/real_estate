import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:real_estate/core/enum/transition_type_enum.dart';
import 'package:real_estate/core/extensions/screen_size_extension.dart';
import 'package:real_estate/core/utils/animations/opacity_widget_animation.dart';
import 'package:real_estate/core/utils/animations/route_transitions_animation.dart';
import 'package:real_estate/core/utils/assets/app_assets.dart';
import 'package:real_estate/core/utils/color/color.dart';
import 'package:real_estate/core/utils/fonts/font_size.dart';
import 'package:real_estate/features/presentation/screens/intro/signup_as_customer_screen.dart';
import 'package:real_estate/features/presentation/screens/intro/signup_as_owner_screen.dart';

class ReadyToStartScreen extends StatelessWidget {
  const ReadyToStartScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Padding(
        padding: EdgeInsets.all(20.sp),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            DelayedWidget(
              duration: Duration(milliseconds: 500),
              delay: Duration(milliseconds: 200),
              child: SizedBox(
                height: 250.h,
                width: double.infinity,
                child: SvgPicture.asset(AppAssets.welcome, fit: BoxFit.contain),
              ),
            ),
            20.kH,
            DelayedWidget(
              duration: Duration(milliseconds: 500),
              delay: Duration(milliseconds: 250),
              child: Center(
                child: RichText(
                  text: TextSpan(
                    text: "Welcome To",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: FontSize.font26size,
                      color: AppColor.primaryBlack,
                    ),
                    children: [
                      WidgetSpan(child: 8.kW),
                      TextSpan(
                        text: "Reel Estate",
                        style: TextStyle(
                          color: AppColor.secondary,
                          fontWeight: FontWeight.bold,
                          fontSize: FontSize.font26size,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            DelayedWidget(
              duration: Duration(milliseconds: 500),
              delay: Duration(milliseconds: 280),
              child: Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 5.h),
                  child: Text(
                    'Choose whether you are a customer or an owner.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: FontSize.font18size,
                      color: CupertinoColors.systemGrey4,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Buttons as Row
                  DelayedWidget(
                    duration: Duration(milliseconds: 500),
                    delay: Duration(milliseconds: 320),
                    child: Row(
                      children: [
                        Expanded(
                          child: _buildRoleCard(
                            title: "Customer",
                            subtitle: 'Find your dream property',
                            icon: AppAssets.customer,
                            color: AppColor.secondary,
                            lightColor: AppColor.lightGray,
                            onPressed:
                                () => RouteTransitionAnimation.navToWithTransition(
                                  context,
                                  SignupAsCustomerScreen(),
                                  TransitionTypeEnum.slideRTL,
                                ),
                          ),
                        ),
                        10.kW,
                        Expanded(
                          child: _buildRoleCard(
                            title: "Owner",
                            subtitle: 'List your properties',
                            icon: AppAssets.owner,
                            color: AppColor.primary,
                            lightColor: AppColor.lightGray,
                            onPressed:
                                () => RouteTransitionAnimation.navToWithTransition(
                                  context,
                                  SignupAsOwnerScreen(),
                                  TransitionTypeEnum.slideLTR,
                                ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );

  Widget _buildRoleCard({
    required String title,
    required String subtitle,
    required String icon,
    required Color color,
    required Color lightColor,
    required VoidCallback onPressed,
  }) => Container(
    height: 200.h,
    decoration: BoxDecoration(
      color: lightColor,
      borderRadius: BorderRadius.circular(20.sp),
      border: Border.all(color: color.withValues(alpha: 0.2), width: 1.w),
      boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, 4))],
    ),
    child: Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(20.sp),
        onTap: onPressed,
        splashColor: color.withValues(alpha: 0.1),
        highlightColor: color.withValues(alpha: 0.05),
        child: Padding(
          padding: EdgeInsets.all(16.sp), // Reduced padding
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 70.w,
                height: 70.w,
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(color: color.withValues(alpha: 0.3), blurRadius: 8, offset: const Offset(0, 4)),
                  ],
                ),
                child: Center(child: SvgPicture.asset(icon, color: AppColor.primaryWhite, height: 35.h, width: 35.w)),
              ),
              8.kH, // Reduced spacing
              Text(
                title,
                style: TextStyle(
                  fontSize: FontSize.font18size, // Reduced font size
                  fontWeight: FontWeight.w800,
                  color: color,
                ),
                textAlign: TextAlign.center,
              ),
              4.kH, // Reduced spacing
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: FontSize.font12size,
                  fontWeight: FontWeight.w600,
                  color: CupertinoColors.systemGrey4,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
