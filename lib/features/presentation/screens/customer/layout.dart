import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:real_estate/features/presentation/manage/layout/customer_layout/customer_layout_cubit.dart';

// import 'package:real_estate/core/enum/transition_type_enum.dart';
// import 'package:real_estate/core/utils/animations/route_transitions_animation.dart';
// import 'package:real_estate/features/presentation/widgets/build_suggesstion_estates_card_swiper/build_suggesstion_estates_card_swiper.dart';
// import 'package:real_estate/features/presentation/widgets/custom_button/custom_button.dart';
// customOutlinedButton(
//   text: "Next",
//   onPressed:
//       () => RouteTransitionAnimation.navToWithTransition(
//         context,
//         EstateDiscoverScreen(),
//         TransitionTypeEnum.fade,
//       ),
// ),

class CustomerLayout extends StatelessWidget {
  const CustomerLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CustomerLayoutCubit(),
      child: BlocBuilder<CustomerLayoutCubit, CustomerLayoutState>(
        builder: (context, state) {
          var cubit = CustomerLayoutCubit.get(context);
          return Scaffold(
            body: cubit.screens[cubit.currentIndex],
            bottomNavigationBar: BottomNavigationBar(
              onTap: (index) => cubit.changeBottomNavBar(index),
              items: cubit.navBarsItems,
              currentIndex: cubit.currentIndex,
              showSelectedLabels: false,
              type: BottomNavigationBarType.shifting,
              // selectedLabelStyle: TextStyle(color: Colors.grey),
            ),
          );
        },
      ),
    );
  }
}
