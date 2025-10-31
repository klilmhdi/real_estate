import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate/core/utils/color/color.dart';
import 'package:real_estate/core/utils/fonts/font_size.dart';

class CustomButton extends StatefulWidget {
  final String text;
  final VoidCallback onPressed;
  final Color color;
  final double width;
  final double height;
  final double borderRadius;

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.color = AppColor.secondary,
    this.width = 250.0,
    this.height = 60.0,
    this.borderRadius = 10,
  });

  @override
  State<CustomButton> createState() => _CustomButtonState();
}

class _CustomButtonState extends State<CustomButton> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 50),
      lowerBound: 0.0,
      upperBound: 0.1,
    )..addListener(() => setState(() {}));

    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.95,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTapDown(TapDownDetails details) => _controller.forward();

  void _onTapUp(TapUpDetails details) {
    _controller.reverse();
    widget.onPressed();
  }

  void _onTapCancel() => _controller.reverse();

  @override
  Widget build(BuildContext context) => Transform.scale(
    scale: _scaleAnimation.value,
    child: GestureDetector(
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _onTapCancel,
      child: Container(
        width: widget.width.w,
        height: widget.height.h,
        decoration: BoxDecoration(
          color: widget.color,
          borderRadius: BorderRadius.circular(widget.borderRadius.sp),
          boxShadow: [
            BoxShadow(color: widget.color.withValues(alpha: 0.5), blurRadius: 15.0, offset: const Offset(0, 8)),
          ],
        ),
        child: Center(
          child: Text(
            widget.text,
            style: TextStyle(color: AppColor.primaryWhite, fontSize: FontSize.font18size, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    ),
  );
}

Widget customOutlinedButton({
  required String text,
  required VoidCallback onPressed,
  Color borderColor = AppColor.secondary,
  Color fontColor = AppColor.secondary,
  double width = 280.0,
  double height = 60.0,
  double borderRadius = 10,
}) => GestureDetector(
  onTap: onPressed,
  child: Container(
    width: width.w,
    height: height.h,
    decoration: BoxDecoration(
      color: AppColor.primaryWhite,
      // color: Colors.transparent,
      borderRadius: BorderRadius.circular(borderRadius.sp),
      border: Border.all(width: 3.w, color: borderColor),
      boxShadow: [BoxShadow(color: borderColor.withValues(alpha: 0.5), blurRadius: 15.0, offset: const Offset(0, 8))],
    ),
    child: Center(
      child: Text(
        text,
        style: TextStyle(color: fontColor, fontSize: FontSize.font18size, fontWeight: FontWeight.bold),
      ),
    ),
  ),
);
