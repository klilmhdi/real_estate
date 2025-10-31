import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:real_estate/core/extensions/screen_size_extension.dart';
import 'package:real_estate/core/utils/animations/opacity_widget_animation.dart';
import 'package:real_estate/core/utils/animations/route_transitions_animation.dart';
import 'package:real_estate/core/utils/assets/app_assets.dart';
import 'package:real_estate/core/utils/color/color.dart';
import 'package:real_estate/core/utils/fonts/font_size.dart';
import 'package:real_estate/features/presentation/screens/customer/screens/home/top_estates_agent_screen.dart';
import 'package:real_estate/features/presentation/widgets/custom_grid_view/build_delayed_grid_view_cards.dart';
import 'package:real_estate/features/presentation/screens/customer/screens/home/widgets/build_title_with_view_all_widget.dart';
import 'package:real_estate/features/presentation/widgets/custom_button/custom_button_with_circle_avatar_widget.dart';
import 'package:real_estate/features/presentation/widgets/custom_cards/build_estates_cards.dart';

import '../agents/agents_details_screen.dart';

class PropertyScreen extends StatelessWidget {
  const PropertyScreen({super.key});

  static const mainImage = 'https://images.unsplash.com/photo-1560448204-e02f11c3d0e2';
  static const thumb1 = 'https://images.unsplash.com/photo-1570129477492-45c003edd2be';
  static const thumb2 = 'https://images.unsplash.com/photo-1580587771525-78b9dba3b914';
  static const thumb3 = 'https://images.unsplash.com/photo-1501183638710-841dd1904471';

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DelayedWidget(
              delay: const Duration(milliseconds: 100),
              child: Stack(
                children: [
                  SizedBox(
                    height: 320.h,
                    width: double.infinity,
                    child: ClipRRect(
                      borderRadius: BorderRadius.vertical(bottom: Radius.circular(24.r)),
                      child: Image.network(mainImage, fit: BoxFit.cover),
                    ),
                  ),
                  Positioned(
                    left: 16,
                    top: 16,
                    child: customButtonWithCircleAvatar(
                      icon: CupertinoIcons.back,
                      onTap: () => Navigator.maybePop(context),
                    ),
                  ),
                  Positioned(
                    right: 16,
                    top: 16,
                    child: Row(
                      children: [
                        customButtonWithCircleAvatar(icon: CupertinoIcons.share, onTap: () {}),
                        8.kW,
                        customButtonWithCircleAvatar(icon: Icons.favorite_outline, onTap: () {}),
                      ],
                    ),
                  ),
                  Positioned(
                    right: 12,
                    bottom: 24,
                    child: Column(
                      children: [_smallThumb(thumb1), 8.kH, _smallThumb(thumb2), 8.kH, _smallThumb(thumb3)],
                    ),
                  ),
                ],
              ),
            ),
            18.kH,
            DelayedWidget(
              delay: const Duration(milliseconds: 200),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 14.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Wings Tower',
                                style: TextStyle(
                                  fontSize: FontSize.font25size,
                                  fontWeight: FontWeight.bold,
                                  color: AppColor.primaryDarkTitle,
                                ),
                              ),
                              6.kH,
                              Row(
                                spacing: 5,
                                children: [
                                  SvgPicture.asset(AppAssets.map, height: 12.h, width: 12.w),
                                  Text(
                                    'Cairo, Egypt',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w500,
                                      fontSize: FontSize.font12size,
                                      color: AppColor.primaryTitle,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              '\$ 220',
                              style: TextStyle(
                                fontSize: FontSize.font25size,
                                fontWeight: FontWeight.bold,
                                color: AppColor.primaryDarkTitle,
                              ),
                            ),
                            Text(
                              '/ month',
                              style: TextStyle(
                                color: AppColor.darkGray,
                                fontWeight: FontWeight.w500,
                                fontSize: FontSize.font12size,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    14.kH,
                    Row(
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              Container(
                                height: 45.h,
                                width: 75.w,
                                decoration: BoxDecoration(
                                  color: AppColor.primary,
                                  borderRadius: BorderRadius.circular(20.r),
                                ),
                                child: Center(
                                  child: Text(
                                    "Rent",
                                    style: TextStyle(
                                      color: AppColor.primaryWhite,
                                      fontSize: FontSize.font12size,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ),
                              10.kW,
                              Container(
                                height: 45.h,
                                width: 75.w,
                                decoration: BoxDecoration(
                                  color: AppColor.lightGray,
                                  borderRadius: BorderRadius.circular(20.r),
                                ),
                                child: Center(
                                  child: Text(
                                    "Buy",
                                    style: TextStyle(
                                      color: AppColor.secondary,
                                      fontSize: FontSize.font12size,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        12.kW,
                        customButtonWithCircleAvatarAndSvgIcon(icon: AppAssets.view360, onTap: () {}),
                      ],
                    ),
                    18.kH,
                    Container(
                      padding: EdgeInsets.all(15.sp),
                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(12.sp), color: AppColor.lightGray),
                      child: Row(
                        children: [
                          Flexible(
                            flex: 7,
                            child: GestureDetector(
                              onTap:
                                  () => RouteTransitionAnimation.navToWithRTL(
                                    context,
                                    AgentDetailScreen(
                                      agent: EstateAgent(
                                        name: 'Alaa Khaled',
                                        email: 'alaa@khalid.ert',
                                        rating: '5.0',
                                        reviews: '120',
                                        sold: '100',
                                        price: '450',
                                        imageUrl: 'https://images.unsplash.com/photo-1544005313-94ddf0286df2',
                                        properties: [],
                                      ),
                                    ),
                                  ),
                              child: Row(
                                children: [
                                  EstatesCards.primaryAvatar(
                                    name: '',
                                    image: 'https://images.unsplash.com/photo-1544005313-94ddf0286df2',
                                    radius: 20,
                                    backgroundCircleColor: AppColor.primaryWhite,
                                  ),
                                  5.kW,
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      spacing: 4,
                                      children: [
                                        Text(
                                          'Alaa Khaled',
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color: AppColor.primaryDarkTitle,
                                          ),
                                        ),
                                        Text(
                                          'Owner • Member since 2021',
                                          style: TextStyle(color: AppColor.primaryTitle, fontSize: FontSize.font12size),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          3.kW,
                          Flexible(child: SvgPicture.asset(AppAssets.chat, width: 20.w, height: 20.h)),
                        ],
                      ),
                    ),
                    10.kH,
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        spacing: 8,
                        children: [
                          _titleWithIconChip(label: 'Bathroom', icon: Icons.bathtub_rounded, value: '2'),
                          _titleWithIconChip(label: 'Bedroom', icon: Icons.bed, value: '4'),
                          _titleWithIconChip(label: 'Kitchen', icon: Icons.kitchen, value: '1'),
                          _titleWithIconChip(label: 'Reception', icon: Icons.airline_seat_recline_extra, value: '2'),
                        ],
                      ),
                    ),
                    35.kH,
                    Text(
                      'Location & Public Facilities',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppColor.primaryDarkTitle,
                        fontSize: FontSize.font18size,
                      ),
                    ),
                    10.kH,
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        customButtonWithCircleAvatarAndSvgIcon(icon: AppAssets.map, onTap: () {}),
                        10.kW,
                        Text(
                          'St. Cikoko Timur, Kec. Pancoran, Jakarta \nSelatan, Indonesia 12770',
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            color: AppColor.primaryDarkTitle,
                            fontSize: FontSize.font14size,
                          ),
                        ),
                      ],
                    ),
                    20.kH,
                    Container(
                      height: 50.h,
                      width: double.infinity,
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
                          spacing: 18,
                          children: [
                            Icon(Icons.location_pin, color: AppColor.primaryDarkTitle),
                            Text.rich(
                              TextSpan(
                                text: "2.5km",
                                style: TextStyle(
                                  color: AppColor.primaryDarkTitle,
                                  fontSize: FontSize.font14size,
                                  fontWeight: FontWeight.bold,
                                ),
                                children: [
                                  TextSpan(
                                    text: ' from your location',
                                    style: TextStyle(
                                      color: AppColor.primaryTitle,
                                      fontSize: FontSize.font14size,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    40.kH,
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        spacing: 8,
                        children: [
                          _titleChip(label: 'Gym', value: '1'),
                          _titleChip(label: 'Hospital', value: '2'),
                          _titleChip(label: 'Gas Station', value: '4'),
                          _titleChip(label: 'School', value: '1'),
                        ],
                      ),
                    ),
                    10.kH,
                    ClipRRect(
                      borderRadius: BorderRadiusGeometry.circular(36.r),
                      child: Image.asset(AppAssets.mapView, width: double.infinity, height: 235.h, fit: BoxFit.cover),
                    ),
                    35.kH,
                    Column(
                      children: [
                        buildTitleWithViewAll(context, 'Cost of Living', screen: Placeholder(), isExplore: false),
                        Container(
                          width: double.infinity,
                          height: 80.h,
                          padding: EdgeInsets.all(15.sp),
                          decoration: BoxDecoration(
                            color: AppColor.lightGray,
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              10.kW,
                              Text.rich(
                                TextSpan(
                                  text: '\$ 850',
                                  style: TextStyle(
                                    fontSize: FontSize.font18size,
                                    fontWeight: FontWeight.bold,
                                    color: AppColor.primaryDarkTitle,
                                  ),
                                  children: [
                                    TextSpan(
                                      text: "/ month",
                                      style: TextStyle(
                                        fontSize: FontSize.font10size,
                                        fontWeight: FontWeight.w600,
                                        color: AppColor.primaryDarkTitle,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                'From average citizen spend around this location',
                                style: TextStyle(
                                  fontSize: FontSize.font10size,
                                  fontWeight: FontWeight.w600,
                                  color: AppColor.darkGray,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    18.kH,
                    Text(
                      'Reviews',
                      style: TextStyle(
                        fontSize: FontSize.font18size,
                        fontWeight: FontWeight.bold,
                        color: AppColor.primaryDarkTitle,
                      ),
                    ),
                    15.kH,
                    Column(
                      spacing: 10,
                      children: [
                        _reviewCard(
                          context,
                          name: 'Mariam S',
                          comment: 'Nice place, clean and close to the metro station. Recommended!',
                        ),
                        _reviewCard(context, name: 'Omar H', comment: 'Great host and fast responses.'),
                      ],
                    ),
                    18.kH,
                    Text(
                      'Nearby From This Location',
                      style: TextStyle(
                        fontSize: FontSize.font18size,
                        fontWeight: FontWeight.bold,
                        color: AppColor.primaryDarkTitle,
                      ),
                    ),
                    8.kH,
                    buildDelayedGridViewCards(aspectRatio: 0.6),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );

  Widget _smallThumb(String url) => ClipRRect(
    borderRadius: BorderRadius.circular(10.r),
    child: Container(
      width: 60,
      height: 60,
      decoration: BoxDecoration(
        border: Border.all(color: AppColor.primaryWhite, width: 3),
        boxShadow: [BoxShadow(color: AppColor.primaryBlack.withValues(alpha: 0.12), blurRadius: 6)],
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: ClipRRect(borderRadius: BorderRadius.circular(10.r), child: Image.network(url, fit: BoxFit.cover)),
    ),
  );

  Widget _titleWithIconChip({required String label, required String value, required IconData icon}) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    decoration: BoxDecoration(
      color: AppColor.lightGray,
      borderRadius: BorderRadius.circular(20),
      boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 6)],
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16.sp, color: AppColor.primary),
        6.kW,
        Text(
          value,
          style: TextStyle(fontSize: FontSize.font11size, fontWeight: FontWeight.bold, color: AppColor.primaryTitle),
        ),
        Text(
          label,
          style: TextStyle(fontSize: FontSize.font13size, fontWeight: FontWeight.bold, color: AppColor.primaryTitle),
        ),
      ],
    ),
  );

  Widget _titleChip({required String label, required String value}) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    decoration: BoxDecoration(
      color: AppColor.lightGray,
      borderRadius: BorderRadius.circular(20),
      boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 6)],
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          style: TextStyle(fontSize: FontSize.font11size, fontWeight: FontWeight.bold, color: AppColor.primaryTitle),
        ),
        Text(
          label,
          style: TextStyle(fontSize: FontSize.font13size, fontWeight: FontWeight.bold, color: AppColor.primaryTitle),
        ),
      ],
    ),
  );

  Widget _reviewCard(context, {required String name, required String comment}) => Container(
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: AppColor.lightGray,
      borderRadius: BorderRadius.circular(12),
      boxShadow: [BoxShadow(color: AppColor.primaryBlack.withValues(alpha: 0.03), blurRadius: 6)],
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 12,
      children: [
        GestureDetector(
          onTap:
              () => RouteTransitionAnimation.navToWithRTL(
                context,
                AgentDetailScreen(
                  agent: EstateAgent(
                    name: name,
                    email: 'alaa@khalid.ert',
                    rating: '5.0',
                    reviews: '120',
                    sold: '100',
                    price: '450',
                    imageUrl: 'https://images.unsplash.com/photo-1544005313-94ddf0286df2',
                    properties: [],
                  ),
                ),
              ),
          child: EstatesCards.primaryAvatar(
            name: '',
            image: 'https://images.unsplash.com/photo-1544005313-94ddf0286df2',
            radius: 20,
            backgroundCircleColor: AppColor.primaryWhite,
          ),
        ),
        Expanded(
          child: Column(
            spacing: 5,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    name,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: FontSize.font12size,
                      color: AppColor.primaryDarkTitle,
                    ),
                  ),
                  Text('⭐⭐⭐⭐⭐'),
                ],
              ),
              Text(comment, style: TextStyle(color: AppColor.primaryTitle, fontSize: FontSize.font11size)),
              Text('3 Days Ago', style: TextStyle(color: AppColor.darkGray, fontSize: FontSize.font10size)),
            ],
          ),
        ),
      ],
    ),
  );
}
