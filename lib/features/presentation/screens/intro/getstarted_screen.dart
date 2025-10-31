import 'dart:async';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate/core/enum/transition_type_enum.dart';
import 'package:real_estate/core/extensions/screen_size_extension.dart';
import 'package:real_estate/core/utils/animations/route_transitions_animation.dart';
import 'package:real_estate/core/utils/assets/app_assets.dart';
import 'package:real_estate/core/utils/color/color.dart';
import 'package:real_estate/core/utils/fonts/font_size.dart';
import 'package:real_estate/features/presentation/screens/intro/onboarding_screen.dart';
import 'package:real_estate/features/presentation/widgets/custom_button/custom_button.dart';

class GetStartedScreen extends StatefulWidget {
  const GetStartedScreen({super.key});

  @override
  State<GetStartedScreen> createState() => _GetStartedScreenState();
}

class _GetStartedScreenState extends State<GetStartedScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  Timer? _timer;

  final List<String> _backgroundImages = [
    // 'assets/image1.png',
    // 'assets/image2.png',
    // 'assets/image3.png',
    // 'assets/image4.png',
    // 'assets/image5.png',
    AppAssets.image0,
    AppAssets.image1,
    AppAssets.image2,
    AppAssets.image3,
    AppAssets.image4,
    AppAssets.image5,
  ];

  @override
  void initState() {
    super.initState();
    _startAutoScroll();
  }

  void _startAutoScroll() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_pageController.hasClients && mounted) {
        final nextPage = _currentPage + 1;
        // if (nextPage >= _backgroundImages.length) {
        //   _pageController.jumpToPage(0);
        // } else {
        _pageController.animateToPage(nextPage, duration: const Duration(microseconds: 10000000), curve: Curves.linear);
        // }
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: Stack(
      children: [
        PageView.builder(
          controller: _pageController,
          itemCount: 100,
          onPageChanged: (int page) => setState(() => _currentPage = page),
          itemBuilder:
              (context, index) => SizedBox(
                width: double.infinity,
                height: double.infinity,
                child: ImageFiltered(
                  imageFilter: ImageFilter.blur(sigmaX: 2.0, sigmaY: 2.0),
                  child: Image.asset(
                    _backgroundImages[index % _backgroundImages.length],
                    fit: BoxFit.cover,
                    errorBuilder:
                        (context, error, stackTrace) => Container(
                          color:
                              [
                                Colors.blue.shade100,
                                Colors.blue.shade200,
                                Colors.blue.shade300,
                                Colors.blue.shade400,
                                Colors.blue.shade500,
                              ][index],
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.house_rounded, size: 120, color: Colors.blue.shade700),
                              Text(
                                'Property ${index + 1}',
                                style: TextStyle(
                                  fontSize: FontSize.font22size,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.blue.shade800,
                                ),
                              ),
                            ],
                          ),
                        ),
                  ),
                ),
              ),
        ),
        Container(width: double.infinity, height: double.infinity, color: AppColor.primaryBlack.withValues(alpha: 0.5)),
        SafeArea(
          child: Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Spacer(),
                Stack(
                  children: [
                    Positioned(top: -4, child: Image.asset(AppAssets.icon, height: 140.h, width: 140.w)),
                    Image.asset(AppAssets.icon, height: 140.h, width: 140.w, color: AppColor.primaryWhite),
                  ],
                ),
                Text(
                  "Reel\nEstate",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    height: 1,
                    fontSize: FontSize.font30size,
                    fontWeight: FontWeight.bold,
                    color: AppColor.primaryWhite,
                  ),
                ),
                50.kH,
                CustomButton(
                  width: 280,
                  text: "Get Started",
                  onPressed:
                      () => RouteTransitionAnimation.navAndFinishWithTransition(context, OnboardingScreen(), TransitionTypeEnum.slideRTL),
                ),
                150.kH,
              ],
            ),
          ),
        ),
      ],
    ),
  );
}
