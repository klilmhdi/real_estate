import 'package:flutter/material.dart';

class DelayedGridView extends StatefulWidget {
  final int itemCount;
  final IndexedWidgetBuilder itemBuilder;
  final SliverGridDelegate gridDelegate;
  final Duration delay;
  final Duration duration;
  final Offset offset;
  final ScrollController? controller;
  final ScrollPhysics? physics;
  final bool shrinkWrap;
  final EdgeInsetsGeometry? padding;

  const DelayedGridView({
    super.key,
    required this.itemCount,
    required this.itemBuilder,
    required this.gridDelegate,
    this.delay = const Duration(milliseconds: 300),
    this.duration = const Duration(milliseconds: 600),
    this.offset = const Offset(0, 0.2),
    this.controller,
    this.physics,
    this.shrinkWrap = false,
    this.padding,
  });

  @override
  State<DelayedGridView> createState() => _DelayedGridViewState();
}

class _DelayedGridViewState extends State<DelayedGridView> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fade;
  late Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(vsync: this, duration: widget.duration);

    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeOut);

    _slide = Tween<Offset>(
      begin: widget.offset,
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    Future.delayed(widget.delay, () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => FadeTransition(
    opacity: _fade,
    child: SlideTransition(
      position: _slide,
      child: GridView.builder(
        controller: widget.controller,
        physics: widget.physics,
        shrinkWrap: widget.shrinkWrap,
        padding: widget.padding,
        itemCount: widget.itemCount,
        gridDelegate: widget.gridDelegate,
        itemBuilder: widget.itemBuilder,
      ),
    ),
  );
}
