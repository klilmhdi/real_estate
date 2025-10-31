import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:real_estate/core/extensions/screen_size_extension.dart';
import 'package:real_estate/core/utils/animations/opacity_widget_animation.dart';
import 'package:real_estate/core/utils/animations/route_transitions_animation.dart';
import 'package:real_estate/core/utils/assets/app_assets.dart';
import 'package:real_estate/core/utils/color/color.dart';
import 'package:real_estate/core/utils/fonts/font_size.dart';
import 'package:real_estate/features/presentation/widgets/custom_appbar/custom_appbar.dart';
import 'package:real_estate/features/presentation/widgets/custom_cards/build_estates_cards.dart';
import 'package:real_estate/features/presentation/widgets/custom_cards/build_index_card.dart';

import '../../../../../../core/utils/animations/opacity_grid_view_animation.dart';
import '../agents/agents_details_screen.dart';

class Property {
  final String name;
  final String price;
  final String imageUrl;

  Property({required this.name, required this.price, required this.imageUrl});
}

class EstateAgent {
  final String name;
  final String email;
  final String rating;
  final String reviews;
  final String sold;
  final String price;
  final String imageUrl;
  final List<Property> properties;

  EstateAgent({
    required this.name,
    required this.email,
    required this.rating,
    required this.reviews,
    required this.sold,
    required this.price,
    required this.imageUrl,
    required this.properties,
  });
}

final List<EstateAgent> agents = [
  EstateAgent(
    name: "Anderson",
    email: "anderson@marm.com",
    rating: "7.5",
    reviews: "19%",
    sold: "98",
    price: "\$140",
    imageUrl: "https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d",
    properties: [],
  ),
  EstateAgent(
    name: "Samantha",
    email: "samantha@marm.com",
    rating: "8.2",
    reviews: "25%",
    sold: "124",
    price: "\$140",
    imageUrl: "https://images.unsplash.com/photo-1438761681033-6461ffad8d80",
    properties: [],
  ),
  EstateAgent(
    name: "Andrew",
    email: "andrew@marm.com",
    rating: "7.8",
    reviews: "21%",
    sold: "105",
    price: "\$140",
    imageUrl: "https://images.unsplash.com/photo-1472099645785-5658abf4ff4e",
    properties: [],
  ),
  EstateAgent(
    name: "Michael",
    email: "michael@marm.com",
    rating: "8.5",
    reviews: "28%",
    sold: "135",
    price: "\$140",
    imageUrl: "https://images.unsplash.com/photo-1500648767791-00dcc994a43e",
    properties: [],
  ),
  EstateAgent(
    name: "Tobi",
    email: "tobi@marm.com",
    rating: "7.9",
    reviews: "22%",
    sold: "108",
    price: "\$140",
    imageUrl: "https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d",
    properties: [],
  ),
];

class TopEstatesAgentScreen extends StatelessWidget {
  const TopEstatesAgentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppbar(context),
      body: Padding(
        padding: EdgeInsets.all(16.sp),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DelayedWidget(
              delay: Duration(milliseconds: 100),
              child: Text(
                'Top Estate Agent',
                style: TextStyle(
                  color: AppColor.primaryDarkTitle,
                  fontSize: FontSize.font25size,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            DelayedWidget(
              delay: Duration(milliseconds: 120),
              child: Text(
                'Find the best recommendation guide to top',
                style: TextStyle(color: AppColor.darkGray, fontWeight: FontWeight.w600, fontSize: FontSize.font12size),
              ),
            ),
            20.kH,
            Expanded(
              child: DelayedGridView(
                delay: Duration(milliseconds: 150),
                itemCount: agents.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12.w,
                  mainAxisSpacing: 12.h,
                  childAspectRatio: 0.75,
                ),
                itemBuilder:
                    (context, index) => GestureDetector(
                      onTap:
                          () => RouteTransitionAnimation.navToWithRTL(context, AgentDetailScreen(agent: agents[index])),
                      child: Container(
                        padding: EdgeInsets.all(16.sp),
                        decoration: BoxDecoration(
                          color: AppColor.lightGray,
                          borderRadius: BorderRadius.circular(12.r),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withValues(alpha: 0.1),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Align(alignment: AlignmentGeometry.topLeft, child: buildIndexCard(index)),
                            EstatesCards.primaryAvatar(
                              name: agents[index].name,
                              image: agents[index].imageUrl,
                              backgroundCircleColor: AppColor.primaryWhite,
                            ),
                            4.kH,
                            Expanded(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                spacing: 10,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    spacing: 5,
                                    children: [
                                      Icon(Icons.star_rounded, size: 14, color: CupertinoColors.systemYellow),
                                      Text(
                                        "4.5",
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: AppColor.primaryTitle,
                                          fontSize: FontSize.font10size,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    spacing: 5,
                                    children: [
                                      SvgPicture.asset(
                                        AppAssets.home,
                                        height: 8.h,
                                        width: 8.w,
                                        color: AppColor.primaryDarkTitle,
                                      ),
                                      Text(
                                        "112",
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: AppColor.primaryTitle,
                                          fontSize: FontSize.font10size,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
