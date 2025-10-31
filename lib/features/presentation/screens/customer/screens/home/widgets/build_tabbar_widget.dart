import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:real_estate/core/enum/property_types_enum.dart';
import 'package:real_estate/core/enum/transition_type_enum.dart';
import 'package:real_estate/core/extensions/property_type_extension.dart';
import 'package:real_estate/core/extensions/screen_size_extension.dart';
import 'package:real_estate/core/utils/animations/route_transitions_animation.dart';
import 'package:real_estate/features/presentation/widgets/custom_appbar/custom_appbar.dart';
import 'package:real_estate/features/presentation/widgets/custom_button/custom_button.dart';
import 'package:real_estate/features/presentation/widgets/custom_button/custom_button_with_circle_avatar_widget.dart';

import '../../../../../../../core/utils/assets/app_assets.dart';
import '../../../../../../../core/utils/color/color.dart';
import '../../../../../../../core/utils/fonts/font_size.dart';

class TabItem {
  final PropertyType type;
  final bool isSelected;

  TabItem({required this.type, this.isSelected = false});

  TabItem copyWith({bool? isSelected}) {
    return TabItem(type: type, isSelected: isSelected ?? this.isSelected);
  }
}

class BannerItem {
  final String title;
  final String subtitle;
  final PropertyType type;
  final String imageUrl;
  final String couponCode;
  final String description;
  final DateTime saleDate;

  BannerItem({
    required this.title,
    required this.subtitle,
    required this.type,
    required this.imageUrl,
    required this.couponCode,
    required this.description,
    required this.saleDate,
  });
}

class TabBarBanner extends StatefulWidget {
  const TabBarBanner({super.key});

  @override
  State<TabBarBanner> createState() => _TabBarBannerState();
}

class _TabBarBannerState extends State<TabBarBanner> {
  int tabBatCurrentIndex = 0;

  final List<TabItem> _tabItems = [
    TabItem(type: PropertyType.all),
    TabItem(type: PropertyType.house),
    TabItem(type: PropertyType.apartment),
    TabItem(type: PropertyType.villa),
  ];

  final List<BannerItem> _allBanners = [
    BannerItem(
      title: 'Halloween\nSale',
      subtitle: 'All discount up to 60%',
      type: PropertyType.house,
      imageUrl: 'https://images.unsplash.com/photo-1600585154340-be6161a56a0c',
      couponCode: 'HLWN40',
      description:
          'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip.\n\nSed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium do bramque laudantium.',
      saleDate: DateTime(2022, 10, 27),
    ),
    BannerItem(
      title: 'Summer\nVacation',
      subtitle: 'All discount up to 60%',
      type: PropertyType.apartment,
      imageUrl: 'https://images.unsplash.com/photo-1600585154340-be6161a56a0c',
      couponCode: 'SUMMER30',
      description: 'Special summer vacation deals for apartments. Enjoy amazing discounts and offers.',
      saleDate: DateTime(2022, 7, 15),
    ),
    BannerItem(
      title: 'Dream\nHouse',
      subtitle: 'Special offers for houses',
      type: PropertyType.house,
      imageUrl: 'https://images.unsplash.com/photo-1600585154340-be6161a56a0c',
      couponCode: 'DREAM25',
      description: 'Exclusive offers for dream houses with premium amenities and locations.',
      saleDate: DateTime(2022, 8, 20),
    ),
    BannerItem(
      title: 'Luxury\nApartment',
      subtitle: 'Amazing apartment deals',
      type: PropertyType.apartment,
      imageUrl: 'https://images.unsplash.com/photo-1600585154340-be6161a56a0c',
      couponCode: 'LUXURY35',
      description: 'Luxury apartments with modern facilities and premium services.',
      saleDate: DateTime(2022, 9, 10),
    ),
    BannerItem(
      title: 'Premium\nVilla',
      subtitle: 'Exclusive villa offers',
      type: PropertyType.villa,
      imageUrl: 'https://images.unsplash.com/photo-1600585154340-be6161a56a0c',
      couponCode: 'VILLA50',
      description: 'Premium villas with exclusive designs and premium locations.',
      saleDate: DateTime(2022, 11, 5),
    ),
    BannerItem(
      title: 'Modern\nVilla',
      subtitle: 'Luxury villa collection',
      type: PropertyType.villa,
      imageUrl: 'https://images.unsplash.com/photo-1600585154340-be6161a56a0c',
      couponCode: 'MODERN45',
      description: 'Modern villas with contemporary designs and smart home features.',
      saleDate: DateTime(2022, 12, 1),
    ),
  ];

  List<BannerItem> getFilteredBanners() {
    final selectedType = _tabItems[tabBatCurrentIndex].type;
    if (selectedType == PropertyType.all) {
      return _allBanners;
    } else {
      return _allBanners.where((banner) => banner.type == selectedType).toList();
    }
  }

  void _navigateToBannerDetailScreen(BannerItem banner) => RouteTransitionAnimation.navToWithTransition(
    context,
    BannerDetailScreen(banner: banner),
    TransitionTypeEnum.slideRTL,
  );

  @override
  Widget build(BuildContext context) => Column(children: [_buildTabBar(), buildBannerCard()]);

  Widget _buildTabBar() => SizedBox(
    height: 50.h,
    child: ListView.builder(
      physics: const BouncingScrollPhysics(),
      itemCount: _tabItems.length,
      scrollDirection: Axis.horizontal,
      itemBuilder:
          (context, index) => Container(
            margin: EdgeInsets.symmetric(horizontal: 8.w),
            child: Column(
              children: [
                GestureDetector(
                  onTap: () => setState(() => tabBatCurrentIndex = index),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
                    decoration: BoxDecoration(
                      color: tabBatCurrentIndex == index ? AppColor.secondary : AppColor.lightGray,
                      borderRadius: BorderRadius.circular(tabBatCurrentIndex == index ? 15.sp : 10.sp),
                    ),
                    child: Center(
                      child: Text(
                        _tabItems[index].type.title,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: tabBatCurrentIndex == index ? AppColor.primaryWhite : AppColor.secondary,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 4.h),
                Visibility(
                  visible: tabBatCurrentIndex == index,
                  child: Container(
                    width: 6.w,
                    height: 6.h,
                    decoration: const BoxDecoration(color: AppColor.secondary, shape: BoxShape.circle),
                  ),
                ),
              ],
            ),
          ),
    ),
  );

  Widget buildBannerCard() {
    final filteredBanners = getFilteredBanners();

    return SizedBox(
      height: 180.h,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: filteredBanners.length,
        itemBuilder:
            (context, index) => GestureDetector(
              onTap: () => _navigateToBannerDetailScreen(filteredBanners[index]),
              child: bannerCard(
                imageUrl: filteredBanners[index].imageUrl,
                title: filteredBanners[index].title,
                subtitle: filteredBanners[index].subtitle,
              ),
            ),
      ),
    );
  }
}

Widget bannerCard({required String imageUrl, required String title, required String subtitle}) => Container(
  width: 270.w,
  margin: EdgeInsets.only(right: 8.w),
  decoration: BoxDecoration(
    borderRadius: BorderRadius.only(
      topRight: Radius.circular(20.r),
      bottomRight: Radius.circular(20.r),
      topLeft: Radius.circular(20.r),
      bottomLeft: const Radius.circular(0),
    ),
    image: DecorationImage(image: NetworkImage(imageUrl), fit: BoxFit.cover),
  ),
  child: Container(
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(20.r),
      gradient: LinearGradient(
        colors: [AppColor.primaryBlack.withValues(alpha: 0.6), Colors.transparent],
        begin: Alignment.bottomCenter,
        end: Alignment.topCenter,
      ),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Padding(
          padding: EdgeInsets.all(20.sp),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: AppColor.primaryWhite,
                  fontSize: FontSize.font20size,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2.1,
                ),
              ),
              4.kH,
              Text(
                subtitle,
                style: TextStyle(color: AppColor.lightGray, fontSize: FontSize.font12size, letterSpacing: 2.1),
              ),
            ],
          ),
        ),
        8.kH,
        Container(
          width: 100.w,
          height: 40.h,
          decoration: BoxDecoration(
            color: AppColor.primaryDarkTitle,
            borderRadius: BorderRadius.only(topRight: Radius.circular(20.r)),
          ),
          child: Padding(padding: EdgeInsets.all(15.sp), child: SvgPicture.asset(AppAssets.arrow)),
        ),
      ],
    ),
  ),
);

class BannerDetailScreen extends StatelessWidget {
  final BannerItem banner;

  const BannerDetailScreen({super.key, required this.banner});

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColor.primaryWhite,
    appBar: customAppbar(
      context,
      actions: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: customButtonWithCircleAvatar(icon: CupertinoIcons.share, onTap: () {}),
        ),
      ],
    ),
    body: SingleChildScrollView(
      padding: EdgeInsets.all(20.sp),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(child: bannerCard(imageUrl: banner.imageUrl, title: banner.title, subtitle: banner.subtitle)),
          25.kH,
          Text.rich(
            TextSpan(
              text: "Limited time ",
              style: TextStyle(
                color: AppColor.primaryTitle,
                fontSize: FontSize.font25size,
                fontWeight: FontWeight.w500,
              ),
              children: [
                TextSpan(
                  text: banner.title,
                  style: TextStyle(
                    color: AppColor.primaryDarkTitle,
                    fontSize: FontSize.font25size,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextSpan(
                  text: ' is coming back!',
                  style: TextStyle(
                    color: AppColor.primaryTitle,
                    fontSize: FontSize.font25size,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          16.kH,
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 5,
            children: [
              Icon(Icons.calendar_month, color: AppColor.primary, size: FontSize.font12size),
              Text(
                _formatDate(banner.saleDate),
                style: TextStyle(
                  color: AppColor.primaryDarkTitle,
                  fontSize: FontSize.font10size,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          24.kH,
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(16.sp),
            decoration: BoxDecoration(
              color: AppColor.secondary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: AppColor.secondary),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  spacing: 10,
                  children: [
                    Container(
                      width: 53.w,
                      height: 53.h,
                      decoration: BoxDecoration(color: AppColor.secondary, borderRadius: BorderRadius.circular(18.r)),
                      child: Center(child: Icon(Icons.discount_outlined, color: AppColor.primaryWhite, size: 24.sp)),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          banner.couponCode,
                          style: TextStyle(
                            color: AppColor.primaryDarkTitle,
                            fontSize: FontSize.font20size,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 2.0,
                          ),
                        ),
                        Text(
                          'Use this coupon to get 40% off on your transaction',
                          style: TextStyle(color: AppColor.darkGray, fontSize: FontSize.font10size),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
          18.kH,
          Text(banner.description, style: TextStyle(color: AppColor.primaryTitle, fontSize: FontSize.font14size)),
          15.kH,
          CustomButton(text: "Explore more", onPressed: () {}, width: double.infinity),
          15.kH,
        ],
      ),
    ),
  );

  String _formatDate(DateTime date) {
    final months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }
}
