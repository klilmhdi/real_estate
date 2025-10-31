import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate/core/extensions/screen_size_extension.dart';
import 'package:real_estate/core/utils/color/color.dart';
import 'package:real_estate/core/utils/fonts/font_size.dart';
import 'package:real_estate/features/presentation/widgets/custom_appbar/custom_appbar.dart';
import 'package:real_estate/features/presentation/widgets/custom_button/custom_button.dart';
import 'package:real_estate/features/presentation/widgets/custom_cards/build_estates_cards.dart';

import '../../../../widgets/custom_switch_widgets/build_switch_grid_to_list_widget.dart';
import '../home/top_estates_agent_screen.dart';

class AgentDetailScreen extends StatefulWidget {
  final EstateAgent agent;

  const AgentDetailScreen({super.key, required this.agent});

  @override
  State<AgentDetailScreen> createState() => _AgentDetailScreenState();
}

class _AgentDetailScreenState extends State<AgentDetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppbar(context, title: 'Profile'),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: EdgeInsets.all(16.sp),
            child: Column(
              children: [
                Center(
                  child: Column(
                    children: [
                      EstatesCards.primaryAvatar(name: widget.agent.name, image: widget.agent.imageUrl),
                      Text(
                        widget.agent.email,
                        style: TextStyle(
                          color: AppColor.darkGray,
                          fontSize: FontSize.font14size,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                24.kH,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildStatItem(widget.agent.rating, '⭐⭐⭐⭐⭐', isDark: true),
                    _buildStatItem(widget.agent.reviews, 'Reviews'),
                    _buildStatItem(widget.agent.sold, 'Sold'),
                  ],
                ),
                24.kH,
                BuildSwitchGridToListWidget(title: ' listing', value: '140'),
                80.kH,
              ],
            ),
          ),
          Positioned(bottom: 20.h, left: 16.w, right: 16.w, child: CustomButton(text: "Start Chat", onPressed: () {})),
        ],
      ),
    );
  }

  Widget _buildStatItem(String value, String label, {bool isDark = false}) => Container(
    height: 70.h,
    width: 100.w,
    padding: EdgeInsets.all(8.sp),
    decoration: BoxDecoration(
      color: isDark ? Color(0xff234f681c) : Colors.transparent,
      borderRadius: BorderRadius.circular(12.r),
      border: Border.all(color: isDark ? Colors.transparent : AppColor.lightGray),
    ),
    child: Column(
      children: [
        Text(
          value,
          style: TextStyle(
            color: AppColor.primaryDarkTitle,
            fontWeight: FontWeight.bold,
            fontSize: FontSize.font20size,
          ),
        ),
        Text(
          label,
          style: TextStyle(color: AppColor.primaryTitle, fontSize: FontSize.font14size, fontWeight: FontWeight.w500),
        ),
      ],
    ),
  );
}
