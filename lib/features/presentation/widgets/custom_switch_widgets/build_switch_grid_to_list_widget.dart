import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:real_estate/core/extensions/screen_size_extension.dart';
import 'package:real_estate/core/utils/assets/app_assets.dart';

import '../../../../../../../core/utils/color/color.dart';
import '../../../../../../../core/utils/fonts/font_size.dart';
import '../custom_grid_view/build_delayed_grid_view_cards.dart';
import '../custom_list_views/build_delayed_list_view_cards.dart';

class BuildSwitchGridToListWidget extends StatefulWidget {
  final String title, value;

  const BuildSwitchGridToListWidget({super.key, required this.title, required this.value});

  @override
  State<BuildSwitchGridToListWidget> createState() => _BuildSwitchGridToListWidgetState();
}

class _BuildSwitchGridToListWidgetState extends State<BuildSwitchGridToListWidget> {
  bool isGridView = true;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text.rich(
            TextSpan(
              text: widget.value,
              style: TextStyle(
                color: AppColor.primaryDarkTitle,
                fontWeight: FontWeight.bold,
                fontSize: FontSize.font18size,
              ),
              children: [
                TextSpan(
                  text: widget.title,
                  style: TextStyle(
                    color: AppColor.primaryTitle,
                    fontWeight: FontWeight.w600,
                    fontSize: FontSize.font18size,
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 93.w,
            height: 40.h,
            decoration: BoxDecoration(color: AppColor.lightGray, borderRadius: BorderRadius.circular(8.r)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                InkWell(
                  onTap: () => setState(() => isGridView = false),
                  child: Container(
                    width: 46.w,
                    height: 40.h,
                    padding: EdgeInsets.all(15.sp),
                    decoration: BoxDecoration(
                      color: isGridView ? AppColor.primary : Colors.transparent,
                      borderRadius: BorderRadius.only(topLeft: Radius.circular(8.r), bottomLeft: Radius.circular(8.r)),
                    ),
                    child: SvgPicture.asset(
                      AppAssets.grid,
                      color: isGridView ? AppColor.primaryWhite : AppColor.darkGray,
                      width: 12.w,
                      height: 12.h,
                    ),
                  ),
                ),
                // List View Button
                InkWell(
                  onTap: () => setState(() => isGridView = false),
                  child: Container(
                    width: 46.w,
                    height: 40.h,
                    padding: EdgeInsets.all(15.sp),
                    decoration: BoxDecoration(
                      color: !isGridView ? AppColor.primary : Colors.transparent,
                      borderRadius: BorderRadius.only(
                        topRight: Radius.circular(8.r),
                        bottomRight: Radius.circular(8.r),
                      ),
                    ),
                    child: SvgPicture.asset(
                      AppAssets.list,
                      color: !isGridView ? AppColor.primaryWhite : AppColor.darkGray,
                      width: 12.w,
                      height: 12.h,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      16.kH,
      isGridView ? buildDelayedGridViewCards() : buildDelayedListViewCards(context, scrollDirection: Axis.vertical),
    ],
  );
}
