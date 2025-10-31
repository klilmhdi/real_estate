import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:real_estate/core/extensions/screen_size_extension.dart';
import 'package:real_estate/core/utils/assets/app_assets.dart';
import 'package:real_estate/core/utils/color/color.dart';
import 'package:real_estate/core/utils/fonts/font_size.dart';
import 'package:real_estate/features/presentation/screens/customer/screens/home/featured_estate_screen.dart';
import 'package:real_estate/features/presentation/screens/customer/screens/home/top_estates_agent_screen.dart';
import 'package:real_estate/features/presentation/screens/customer/screens/home/top_locations_screen.dart';
import 'package:real_estate/features/presentation/widgets/custom_list_views/build_delayed_list_view_cards.dart';
import 'package:real_estate/features/presentation/screens/customer/screens/home/widgets/build_header.dart';
import 'package:real_estate/features/presentation/widgets/custom_grid_view/build_delayed_grid_view_cards.dart';
import 'package:real_estate/features/presentation/screens/customer/screens/home/widgets/build_tabbar_widget.dart';
import 'package:real_estate/features/presentation/screens/customer/screens/home/widgets/build_title_with_view_all_widget.dart';
import 'package:real_estate/features/presentation/screens/customer/screens/home/widgets/build_top_estate_agent.dart';
import 'package:real_estate/features/presentation/screens/customer/screens/home/widgets/build_top_location.dart';

import '../../../../../../core/utils/animations/opacity_widget_animation.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int tabBatCurrentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          alignment: AlignmentDirectional.topStart,
          children: [
            SvgPicture.asset(AppAssets.circle),
            SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
                child: Column(
                  spacing: 10,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    DelayedWidget(
                      delay: const Duration(milliseconds: 100),
                      child: buildHeaderWidget(context, city: 'Cairo', country: 'Egypt', name: "Khaleel"),
                    ),
                    10.kH,
                    DelayedWidget(delay: const Duration(milliseconds: 400), child: TabBarBanner()),
                    DelayedWidget(
                      delay: const Duration(milliseconds: 500),
                      child: Column(
                        children: [
                          buildTitleWithViewAll(
                            context,
                            'Featured Estates',
                            screen: FeaturedEstateScreen(),
                            isExplore: false,
                          ),
                          buildDelayedListViewCards(context),
                        ],
                      ),
                    ),
                    DelayedWidget(
                      delay: const Duration(milliseconds: 600),
                      child: Column(
                        children: [
                          buildTitleWithViewAll(context, 'Top Locations', screen: TopLocationsScreen()),
                          buildTopLocationCard(),
                        ],
                      ),
                    ),
                    /// Done
                    DelayedWidget(
                      delay: const Duration(milliseconds: 700),
                      child: Column(
                        children: [
                          buildTitleWithViewAll(context, 'Top Estate Agent', screen: TopEstatesAgentScreen()),
                          buildTopEstateAgentCard(context),
                        ],
                      ),
                    ),
                    DelayedWidget(
                      delay: const Duration(milliseconds: 800),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Explore Nearby Estates',
                            textAlign: TextAlign.start,
                            style: TextStyle(
                              fontSize: FontSize.font18size,
                              color: AppColor.primaryDarkTitle,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          buildDelayedGridViewCards(),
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
