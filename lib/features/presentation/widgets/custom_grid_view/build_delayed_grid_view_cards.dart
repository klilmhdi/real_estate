import 'package:flutter/material.dart';
import 'package:real_estate/core/utils/animations/opacity_grid_view_animation.dart';
import 'package:real_estate/core/utils/animations/route_transitions_animation.dart';
import 'package:real_estate/features/presentation/screens/customer/screens/property/property_screen.dart';
import 'package:real_estate/features/presentation/widgets/custom_cards/build_estates_cards.dart';

Widget buildDelayedGridViewCards({double aspectRatio = 0.65}) => DelayedGridView(
  shrinkWrap: true,
  physics: NeverScrollableScrollPhysics(),
  itemCount: 8,
  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 2,
    childAspectRatio: aspectRatio,
    crossAxisSpacing: 8,
    mainAxisSpacing: 8,
  ),
  itemBuilder:
      (context, index) => GestureDetector(
        onTap: () =>  RouteTransitionAnimation.navToWithRTL(context, PropertyScreen()),
        child: EstatesCards.secondaryEstateCard(
          image:
              'https://felix-homes-assets.s3.us-east-2.amazonaws.com/medium_best_custom_home_builders_tennessee_f5fbfed242.png',
          title: 'Wings Tower',
          rate: '3.7',
          location: 'Cairo, Egypt',
          price: '250',
        ),
      ),
);
