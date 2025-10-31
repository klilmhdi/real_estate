import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:real_estate/core/utils/assets/app_assets.dart';
import 'package:real_estate/core/utils/color/color.dart';
import 'package:real_estate/features/presentation/screens/customer/screens/home/home_screen.dart';
import 'package:real_estate/features/presentation/screens/customer/screens/profile/profile_screen.dart';
import 'package:real_estate/features/presentation/screens/customer/screens/saved/saved_screen.dart';

import '../../../screens/customer/screens/search/search_screen.dart';

part 'customer_layout_state.dart';

class CustomerLayoutCubit extends Cubit<CustomerLayoutState> {
  CustomerLayoutCubit() : super(CustomerLayoutInitial());

  static CustomerLayoutCubit get(context) => BlocProvider.of(context);

  int currentIndex = 0;

  List<BottomNavigationBarItem> navBarsItems = [
    BottomNavigationBarItem(
      icon: SvgPicture.asset(AppAssets.home, color: AppColor.lightBlack, width: 16.w, height: 16.h),
      activeIcon: SvgPicture.asset(AppAssets.home, color: AppColor.primary, width: 20.w, height: 20.h),
      label: ("Home"),
    ),
    BottomNavigationBarItem(
      icon: SvgPicture.asset(AppAssets.map, color: AppColor.lightBlack, width: 16.w, height: 16.h),
      activeIcon: SvgPicture.asset(AppAssets.map, color: AppColor.primary, width: 20.w, height: 20.h),
      label: ("Search"),
    ),
    BottomNavigationBarItem(
      icon: SvgPicture.asset(AppAssets.save2, color: AppColor.lightBlack, width: 16.w, height: 16.h),
      activeIcon: SvgPicture.asset(AppAssets.save2, color: AppColor.primary, width: 20.w, height: 20.h),
      label: ("Save"),
    ),
    BottomNavigationBarItem(
      icon: SvgPicture.asset(AppAssets.person2, color: AppColor.lightBlack, width: 16.w, height: 16.h),
      activeIcon: SvgPicture.asset(AppAssets.person2, color: AppColor.primary, width: 20.w, height: 20.h),
      label: ("Profile"),
    ),
  ];

  List<Widget> screens = [HomeScreen(), SearchScreen(), SavedScreen(), ProfileScreen()];

  void changeBottomNavBar(index) {
    currentIndex = index;
    emit(ChangeBottomNavigationBarState(index));
  }
}
