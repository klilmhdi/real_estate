import 'package:flutter/material.dart';

import '../../../../../../../core/utils/animations/route_transitions_animation.dart';
import '../../../../../../../core/utils/color/color.dart';
import '../../../../../../../core/utils/fonts/font_size.dart';
import '../../../../../widgets/custom_text_button/build_text_button_widget.dart';

Widget buildTitleWithViewAll(
  BuildContext context,
  String title, {
  bool isExplore = true,
  bool isHugeTitle = false,
  required Widget screen,
}) => Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  crossAxisAlignment: CrossAxisAlignment.center,
  children: [
    Text(
      title,
      style: TextStyle(
        fontSize: isHugeTitle ? FontSize.font25size : FontSize.font18size,
        color: AppColor.primaryDarkTitle,
        fontWeight: FontWeight.bold,
      ),
    ),
    customTextButton(
      text: isExplore ? "explore" : "view all",
      onPress: () => RouteTransitionAnimation.navToWithRTL(context, screen),
      color: AppColor.primaryTitle,
    ),
  ],
);
