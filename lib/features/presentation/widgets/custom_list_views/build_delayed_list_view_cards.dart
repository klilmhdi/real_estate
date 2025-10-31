import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate/core/utils/animations/opacity_list_view_animation.dart';
import 'package:real_estate/core/utils/animations/route_transitions_animation.dart';
import 'package:real_estate/features/presentation/screens/customer/screens/property/property_screen.dart';
import 'package:real_estate/features/presentation/widgets/custom_cards/build_estates_cards.dart';

Widget buildDelayedListViewCards(BuildContext context, {Axis scrollDirection = Axis.horizontal}) => GestureDetector(
  onTap: () => RouteTransitionAnimation.navToWithRTL(context, PropertyScreen()),
  child: SizedBox(
    height: scrollDirection == Axis.horizontal ? 160.h : null,
    child: DelayedListView(
      scrollDirection: scrollDirection,
      itemCount: 3,
      shrinkWrap: true,
      physics: const BouncingScrollPhysics(),
      itemBuilder:
          (context, index) => Padding(
            padding: const EdgeInsets.all(8.0),
            child: EstatesCards.primaryEstateCard(
              image: 'https://images.unsplash.com/photo-1600585154340-be6161a56a0c',
              type: ['Apartment', 'Villa', 'House'][index],
              title: ['Sky Dandelions Apartment', 'Modern Villa', 'Dream House'][index],
              rate: '3.8',
              location: 'Cairo, Egypt',
              price: '250',
            ),
          ),
    ),
  ),
);

// Widget buildDelayedListViewCards(context) => GestureDetector(
//   onTap: () => RouteTransitionAnimation.navToWithRTL(context, PropertyScreen()),
//   child: SizedBox(
//     height: 160.h,
//     child: DelayedListView(
//       scrollDirection: Axis.horizontal,
//       itemCount: 3,
//       shrinkWrap: true,
//       physics: const BouncingScrollPhysics(),
//       itemBuilder:
//           (context, index) => EstatesCards.primaryEstateCard(
//             image: 'https://images.unsplash.com/photo-1600585154340-be6161a56a0c',
//             type: ['Apartment', 'Villa', 'House'][index],
//             title: ['Sky Dandelions Apartment', 'Modern Villa', 'Dream House'][index],
//             rate: '3.8',
//             location: 'Cairo, Egypt',
//             price: '250',
//           ),
//     ),
//   ),
// );
