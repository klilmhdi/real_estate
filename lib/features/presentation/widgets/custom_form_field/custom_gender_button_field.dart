import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate/core/enum/gender_enum.dart';
import 'package:real_estate/core/extensions/screen_size_extension.dart';
import 'package:real_estate/core/utils/color/color.dart';
import 'package:real_estate/core/utils/fonts/font_size.dart';

class GenderSelector extends StatefulWidget {
  final ValueChanged<GenderEnum> onGenderChanged;
  final String? Function(GenderEnum?)? validator;

  const GenderSelector({super.key, required this.onGenderChanged, this.validator});

  @override
  State<GenderSelector> createState() => _GenderSelectorState();
}

class _GenderSelectorState extends State<GenderSelector> {
  GenderEnum? _gender = GenderEnum.male;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => widget.onGenderChanged(_gender!));
  }

  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.center,
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    mainAxisSize: MainAxisSize.max,
    children: [
      Flexible(
        child: SizedBox(
          child: Text("Gender", style: TextStyle(fontWeight: FontWeight.bold, fontSize: FontSize.font18size)),
        ),
      ),
      50.kW,
      Expanded(
        flex: 3,
        child: RadioGroup<GenderEnum>(
          groupValue: _gender,
          onChanged:
              (GenderEnum? gender) => setState(() {
                _gender = gender;
                widget.onGenderChanged(_gender!);
              }),
          child: SizedBox(
            width: double.infinity,
            child: Row(
              children: [
                Expanded(
                  child: ListTile(
                    contentPadding: EdgeInsets.zero,
                    horizontalTitleGap: -5.w,
                    dense: true,
                    title: Text("Male", style: TextStyle(fontSize: FontSize.font15size, fontWeight: FontWeight.bold)),
                    leading: Radio<GenderEnum>(
                      value: GenderEnum.male,
                      activeColor: AppColor.secondary,
                      hoverColor: AppColor.primaryWhite,
                      backgroundColor: WidgetStatePropertyAll(AppColor.primaryWhite),
                    ),
                  ),
                ),
                Expanded(
                  child: ListTile(
                    contentPadding: EdgeInsets.zero,
                    horizontalTitleGap: -5.w,
                    dense: true,
                    title: Text("Female", style: TextStyle(fontSize: FontSize.font15size, fontWeight: FontWeight.bold)),
                    leading: Radio<GenderEnum>(
                      value: GenderEnum.female,
                      activeColor: AppColor.secondary,
                      hoverColor: AppColor.primaryWhite,
                      backgroundColor: WidgetStatePropertyAll(AppColor.primaryWhite),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      if (widget.validator?.call(_gender) != null) ...[
        5.kH,
        Text(
          widget.validator!.call(_gender).toString(),
          style: TextStyle(color: Colors.red, fontSize: FontSize.font12size),
        ),
      ],
    ],
  );
}
