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
import 'package:real_estate/features/presentation/screens/intro/ready_to_start_screen.dart';
import 'package:real_estate/features/presentation/widgets/custom_button/custom_button.dart';
import 'package:real_estate/features/presentation/widgets/custom_button/custom_social_media_button.dart';
import 'package:real_estate/features/presentation/widgets/custom_form_field/build_text_form_field_widget.dart';
import 'package:real_estate/features/presentation/widgets/custom_text_button/build_text_button_widget.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DelayedWidget(
              delay: Duration(milliseconds: 300),
              duration: Duration(milliseconds: 500),
              child: Center(child: SvgPicture.asset(AppAssets.loginBanner, width: double.infinity, height: 160.h)),
            ),
            DelayedWidget(
              delay: Duration(milliseconds: 350),
              duration: Duration(milliseconds: 500),
              child: Padding(
                padding: EdgeInsets.all(24.sp),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text.rich(
                      TextSpan(
                        text: "Let's ",
                        style: TextStyle(
                          fontSize: FontSize.font25size,
                          color: AppColor.primaryBlack,
                          fontWeight: FontWeight.w400,
                        ),
                        children: [
                          TextSpan(
                            text: "Sign In",
                            style: TextStyle(
                              fontSize: FontSize.font25size,
                              color: AppColor.secondary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    5.kH,
                    Text(
                      'quis nostrud exercitation ullamco laboris nisi ut',
                      style: TextStyle(
                        fontSize: FontSize.font12size,
                        color: AppColor.darkGray,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    25.kH,
                    customTextField(controller: TextEditingController(), hintText: 'Email', icon: AppAssets.email),
                    10.kH,
                    customTextField(
                      controller: TextEditingController(),
                      hintText: 'Password',
                      icon: AppAssets.password,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        customTextButton(text: "Forget Password?", onPress: () {}),
                        customTextButton(text: "Show Password", onPress: () {}),
                      ],
                    ),
                    10.kH,
                    Center(child: CustomButton(text: "Login", onPressed: () {}, width: 300, height: 50)),
                    30.kH,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      spacing: 20.w,
                      children: [
                        Flexible(child: Divider(color: AppColor.darkGray)),
                        Flexible(
                          child: Text("OR", style: TextStyle(color: AppColor.darkGray, fontWeight: FontWeight.w800)),
                        ),
                        Flexible(child: Divider(color: AppColor.darkGray)),
                      ],
                    ),
                    20.kH,
                    Row(
                      spacing: 10.w,
                      children: [
                        Flexible(child: buildSocialMediaButton(icon: AppAssets.google, onPressed: () {})),
                        Flexible(child: buildSocialMediaButton(icon: AppAssets.facebook, onPressed: () {})),
                      ],
                    ),
                    10.kH,
                    Center(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Don't have an account?",
                            style: TextStyle(
                              fontSize: FontSize.font12size,
                              color: AppColor.primaryBlack,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          customTextButton(
                            text: "Register Now",
                            onPress:
                                () => RouteTransitionAnimation.navToWithTransition(
                                  context,
                                  ReadyToStartScreen(),
                                  TransitionTypeEnum.slideRTL,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
