import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate/features/presentation/widgets/custom_appbar/custom_appbar.dart';
import 'package:real_estate/features/presentation/widgets/custom_button/custom_button_with_circle_avatar_widget.dart';

import '../../../../widgets/custom_switch_widgets/build_switch_grid_to_list_widget.dart';

class SavedScreen extends StatelessWidget {
  const SavedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppbar(
        context,
        title: 'My Estates Saved',
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: customButtonWithCircleAvatar(icon: Icons.delete_outline_rounded, onTap: () {}),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(15.sp),
          child: BuildSwitchGridToListWidget(title: 'estates', value: '0'),
        ),
      ),
    );
  }
}
