import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate/core/enum/swipe_direction_enum.dart';
import 'package:real_estate/core/extensions/screen_size_extension.dart';
import 'package:real_estate/core/utils/fonts/font_size.dart';

import '../../../../core/utils/color/color.dart';

class CardSwiper extends StatefulWidget {
  final List<Widget> cards;
  final Function(int index, SwipeDirectionEnum direction)? onSwipe;
  final Function(int index)? onTap;
  final Function(int index)? onDoubleTap;
  final Function()? onEnd;
  final double cardWidth;
  final double cardHeight;
  final double padding;
  final double scaleFactor;
  final double maxAngle;
  final bool isLoop;
  final bool allowVerticalSwipe;
  final bool allowHorizontalSwipe;
  final Duration animationDuration;

  const CardSwiper({
    super.key,
    required this.cards,
    this.onSwipe,
    this.onTap,
    this.onDoubleTap,
    this.onEnd,
    this.cardWidth = 300,
    this.cardHeight = 400,
    this.padding = 20,
    this.scaleFactor = 0.95,
    this.maxAngle = 20,
    this.isLoop = false,
    this.allowVerticalSwipe = true,
    this.allowHorizontalSwipe = true,
    this.animationDuration = const Duration(milliseconds: 300),
  });

  @override
  State<CardSwiper> createState() => _CardSwiperState();
}

class _CardSwiperState extends State<CardSwiper> with SingleTickerProviderStateMixin {
  late List<Widget> _cards;
  int _currentIndex = 0;
  Offset _position = Offset.zero;
  double _angle = 0.0;
  double _scale = 1.0;
  bool _isDragging = false;
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _cards = List.from(widget.cards);
    _animationController = AnimationController(vsync: this, duration: widget.animationDuration);
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _onPanStart(DragStartDetails details) {
    setState(() {
      _isDragging = true;
    });
  }

  void _onPanUpdate(DragUpdateDetails details) {
    if (!_isDragging) return;

    setState(() {
      _position += details.delta;
      final maxDrag = MediaQuery.of(context).size.width * 0.8;
      _position = Offset(_position.dx.clamp(-maxDrag, maxDrag), _position.dy.clamp(-maxDrag, maxDrag));
      _angle = (_position.dx / widget.cardWidth) * (widget.maxAngle * pi / 180);
      _scale = 1.0 - (_position.distance / (widget.cardWidth * 2)).clamp(0.0, 0.15);
    });
  }

  void _onPanEnd(DragEndDetails details) {
    if (!_isDragging) return;

    final double swipeThreshold = widget.cardWidth * 0.3;
    final double verticalThreshold = widget.cardHeight * 0.2;

    SwipeDirectionEnum direction = SwipeDirectionEnum.none;

    if (_position.dx.abs() > swipeThreshold && widget.allowHorizontalSwipe) {
      direction = _position.dx > 0 ? SwipeDirectionEnum.right : SwipeDirectionEnum.left;
    } else if (_position.dy.abs() > verticalThreshold && widget.allowVerticalSwipe) {
      direction = _position.dy > 0 ? SwipeDirectionEnum.down : SwipeDirectionEnum.up;
    }

    if (direction != SwipeDirectionEnum.none) {
      _swipeCard(direction);
    } else {
      _resetCard();
    }
  }

  void _swipeCard(SwipeDirectionEnum direction) {
    if (widget.onSwipe != null) {
      widget.onSwipe!(_currentIndex, direction);
    }

    setState(() {
      final double screenWidth = MediaQuery.of(context).size.width;
      final double screenHeight = MediaQuery.of(context).size.height;
      switch (direction) {
        case SwipeDirectionEnum.left:
          _position = Offset(-screenWidth, _position.dy);
          break;
        case SwipeDirectionEnum.right:
          _position = Offset(screenWidth, _position.dy);
          break;
        case SwipeDirectionEnum.up:
          _position = Offset(_position.dx, -screenHeight);
          break;
        case SwipeDirectionEnum.down:
          _position = Offset(_position.dx, screenHeight);
          break;
        case SwipeDirectionEnum.none:
          break;
      }
    });

    Future.delayed(const Duration(milliseconds: 200), () {
      if (mounted) {
        setState(() {
          _currentIndex++;
          if (_currentIndex >= _cards.length) {
            if (widget.isLoop) {
              _currentIndex = 0;
            } else {
              _currentIndex = _cards.length - 1;
              if (widget.onEnd != null) widget.onEnd!();
            }
          }
          _resetCard();
        });
      }
    });
  }

  void _resetCard() {
    setState(() {
      _position = Offset.zero;
      _angle = 0.0;
      _scale = 1.0;
      _isDragging = false;
    });
  }

  void _onTap() {
    if (widget.onTap != null) {
      widget.onTap!(_currentIndex);
    }
  }

  void _onDoubleTap() {
    if (widget.onDoubleTap != null) {
      widget.onDoubleTap!(_currentIndex);
    }
  }

  Widget _buildSwipeIndicators() => Positioned.fill(
    child: IgnorePointer(
      child: AnimatedOpacity(
        opacity: _isDragging ? 1.0 : 0.0,
        duration: const Duration(milliseconds: 200),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildSwipeIndicator('❌', 'غير معجب', AppColor.error, _position.dx < -50),
            _buildSwipeIndicator('💚', 'معجب', AppColor.success, _position.dx > 50),
            _buildSwipeIndicator('⭐', 'مفضل', AppColor.warning, _position.dy < -50),
            _buildSwipeIndicator('📝', 'حفظ', AppColor.info, _position.dy > 50),
          ],
        ),
      ),
    ),
  );

  Widget _buildSwipeIndicator(String emoji, String text, Color color, bool isActive) => Transform.scale(
    scale: isActive ? 1.2 : 0.8,
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          padding: EdgeInsets.all(12.w),
          decoration: BoxDecoration(
            color: color.withValues(alpha: isActive ? 0.2 : 0.1),
            shape: BoxShape.circle,
            border: Border.all(color: color.withValues(alpha: isActive ? 0.8 : 0.3)),
          ),
          child: Text(emoji, style: TextStyle(fontSize: 20.w)),
        ),
        4.kH,
        Text(
          text,
          style: TextStyle(
            fontSize: FontSize.font16size,
            color: color,
            fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) => SizedBox(
    width: widget.cardWidth.w,
    height: widget.cardHeight.h,
    child: Stack(
      children: [
        ..._cards.asMap().entries.map((entry) {
          final index = entry.key;
          final card = entry.value;
          if (index <= _currentIndex) return const SizedBox.shrink();
          final behindIndex = index - _currentIndex;
          final scale = pow(widget.scaleFactor, behindIndex).toDouble();
          final offset = behindIndex * widget.padding;
          return Positioned.fill(
            child: Align(
              alignment: Alignment.topCenter,
              child: Transform.translate(
                offset: Offset(0, offset),
                child: Transform.scale(scale: scale, child: Opacity(opacity: 1.0 - (behindIndex * 0.2), child: card)),
              ),
            ),
          );
        }),
        if (_isDragging) _buildSwipeIndicators(),
        if (_currentIndex < _cards.length)
          GestureDetector(
            onPanStart: _onPanStart,
            onPanUpdate: _onPanUpdate,
            onPanEnd: _onPanEnd,
            onTap: _onTap,
            onDoubleTap: _onDoubleTap,
            child: Transform.translate(
              offset: _position,
              child: Transform.rotate(
                angle: _angle,
                child: Transform.scale(scale: _scale, child: _cards[_currentIndex]),
              ),
            ),
          ),
      ],
    ),
  );
}
