import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:real_estate/core/extensions/screen_size_extension.dart';
import 'package:real_estate/core/utils/assets/app_assets.dart';
import 'package:real_estate/core/utils/color/color.dart';
import 'package:real_estate/core/utils/fonts/font_size.dart';
import 'package:real_estate/features/presentation/widgets/custom_button/build_favourite_button.dart';

class EstatesCards {
  const EstatesCards._();

  static Widget primaryEstateCard({
    required String image,
    required String type,
    required String title,
    required String rate,
    required String location,
    required String price,
  }) => Container(
    width: 270.w,
    // margin: EdgeInsets.only(right: 16.w),
    decoration: BoxDecoration(color: AppColor.lightGray, borderRadius: BorderRadius.circular(16.r)),
    child: Row(
      children: [
        10.kW,
        Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(25.r),
                bottomLeft: Radius.circular(25.r),
                topRight: Radius.circular(25.r),
                bottomRight: Radius.circular(25.r),
              ),
              child: CachedNetworkImage(imageUrl: image, width: 130.w, height: 140.h, fit: BoxFit.cover),
            ),
            Positioned(top: 8, left: 8, child: buildFavouriteButton(onTap: () {})),
            Positioned(
              bottom: 8,
              left: 12,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                decoration: BoxDecoration(color: AppColor.primaryTitle, borderRadius: BorderRadius.circular(5.r)),
                child: Text(type, style: TextStyle(color: AppColor.primaryWhite, fontSize: 11.sp)),
              ),
            ),
          ],
        ),
        Expanded(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: FontSize.font14size,
                        fontWeight: FontWeight.bold,
                        color: AppColor.primaryDarkTitle,
                      ),
                    ),
                    4.kH,
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Icon(Icons.star, color: Colors.amber, size: FontSize.font14size),
                        4.kW,
                        Text(
                          rate,
                          style: TextStyle(
                            fontSize: FontSize.font12size,
                            color: AppColor.primaryDarkTitle,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    6.kH,
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Icon(Icons.location_on, color: Colors.grey, size: 14.sp),
                        4.kW,
                        Text(
                          location,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: FontSize.font12size,
                            color: AppColor.primaryDarkTitle,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                Text.rich(
                  TextSpan(
                    text: '\$ $price',
                    style: TextStyle(
                      fontSize: FontSize.font16size,
                      fontWeight: FontWeight.bold,
                      color: AppColor.primaryDarkTitle,
                    ),
                    children: [
                      TextSpan(
                        text: '/month',
                        style: TextStyle(
                          fontSize: FontSize.font12size,
                          color: AppColor.primaryDarkTitle,
                          fontWeight: FontWeight.w500,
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
  );

  static Widget secondaryEstateCard({
    required String image,
    required String title,
    required String rate,
    required String location,
    required String price,
  }) => Container(
    height: 230.h,
    width: 160.w,
    decoration: BoxDecoration(
      color: AppColor.primaryWhite,
      borderRadius: BorderRadius.circular(25.r),
      boxShadow: [
        BoxShadow(color: AppColor.secondary.withValues(alpha: 0.5), blurRadius: 10, offset: const Offset(0, 5)),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Stack(
            children: [
              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.all(Radius.circular(15.r)),
                  child: CachedNetworkImage(imageUrl: image, height: 160.h, width: 144.w, fit: BoxFit.cover),
                ),
              ),
              Positioned(
                right: 15,
                bottom: 10,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 15.h),
                  decoration: BoxDecoration(
                    color: AppColor.primaryDarkTitle.withValues(alpha: 0.6),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '\$$price/month',
                    style: TextStyle(
                      color: AppColor.primaryWhite,
                      fontWeight: FontWeight.w600,
                      fontSize: FontSize.font10size,
                    ),
                  ),
                ),
              ),
              Positioned(right: 10, top: 10, child: buildFavouriteButton(onTap: () {})),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.all(10.sp),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppColor.primaryDarkTitle,
                  fontSize: FontSize.font15size,
                ),
              ),
              4.kH,
              Row(
                children: [
                  Flexible(
                    child: Row(
                      children: [
                        Icon(Icons.star, color: Colors.amber, size: FontSize.font16size),
                        3.kW,
                        Text(
                          rate,
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: FontSize.font12size,
                            color: AppColor.primaryDarkTitle,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Flexible(
                    flex: 2,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SvgPicture.asset(AppAssets.map, color: AppColor.primaryDarkTitle, width: 10, height: 10),
                        3.kW,
                        Expanded(
                          child: Text(
                            location,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(fontSize: FontSize.font12size, color: AppColor.primaryTitle),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    ),
  );

  static Widget primaryAvatar({
    required String name,
    required String image,
    Color backgroundCircleColor = AppColor.lightGray,
    double radius = 45,
  }) => Container(
    padding: EdgeInsets.only(right: 8.r, left: 8.r, top: 4.h),
    child: Column(
      spacing: 3,
      children: [
        Stack(
          alignment: AlignmentGeometry.center,
          children: [
            CircleAvatar(backgroundColor: backgroundCircleColor, radius: (radius + 5).r),
            CircleAvatar(backgroundImage: NetworkImage(image), radius: radius.r),
          ],
        ),
        name == ''
            ? SizedBox()
            : Text(
              name,
              style: TextStyle(
                fontSize: FontSize.font16size,
                fontWeight: FontWeight.bold,
                color: AppColor.primaryDarkTitle,
              ),
            ),
      ],
    ),
  );

  static Widget secondaryAvatar() => Container();
}
