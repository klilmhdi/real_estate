import 'package:flutter/material.dart';
import 'package:real_estate/core/utils/color/color.dart';
import 'package:real_estate/core/utils/fonts/font_size.dart';

Widget customTextButton({
  required String text,
  required VoidCallback onPress,
  Color color = AppColor.secondary,
  double? size,
}) => TextButton(
  onPressed: onPress,
  style: ButtonStyle(
    overlayColor: WidgetStateColor.transparent,
    shadowColor: WidgetStateColor.transparent,
    backgroundColor: WidgetStateColor.transparent,
    surfaceTintColor: WidgetStateColor.transparent,
  ),
  child: Text(text, style: TextStyle(fontWeight: FontWeight.bold, color: color, fontSize: size ?? FontSize.font12size)),
);
