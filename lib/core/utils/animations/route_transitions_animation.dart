import 'package:flutter/material.dart';
import 'package:real_estate/core/enum/transition_type_enum.dart';

class RouteTransitionAnimation {
  const RouteTransitionAnimation._();

  static void navToWithTransition(
    BuildContext context,
    Widget widget,
    TransitionTypeEnum type, {
    Alignment alignment = Alignment.center,
    Duration transitionDuration = const Duration(milliseconds: 500),
    Duration reverseTransitionDuration = const Duration(milliseconds: 300),
  }) {
    switch (type) {
      case TransitionTypeEnum.fade:
        navToWithFade(context, widget);
        break;
      case TransitionTypeEnum.scale:
        navToWithScale(context, widget, alignment: alignment);
        break;
      case TransitionTypeEnum.slideRTL:
        navToWithRTL(context, widget);
        break;
      case TransitionTypeEnum.slideLTR:
        navToWithLTR(context, widget);
        break;
      case TransitionTypeEnum.slideBottom:
        navToFromBottom(context, widget);
        break;
      case TransitionTypeEnum.slideTop:
        navToFromTop(context, widget);
        break;
      case TransitionTypeEnum.rotation:
        navToWithRotation(context, widget);
        break;
      case TransitionTypeEnum.size:
        navToWithSize(context, widget);
        break;
    }
  }

  static void navAndFinishWithTransition(
    BuildContext context,
    Widget widget,
    TransitionTypeEnum type, {
    Alignment alignment = Alignment.center,
  }) {
    switch (type) {
      case TransitionTypeEnum.fade:
        navAndFinishWithFade(context, widget);
        break;
      case TransitionTypeEnum.scale:
        navAndFinishWithScale(context, widget, alignment: alignment);
        break;
      case TransitionTypeEnum.slideRTL:
        navAndFinishWithRTL(context, widget);
        break;
      case TransitionTypeEnum.slideLTR:
        navAndFinishWithLTR(context, widget);
        break;
      case TransitionTypeEnum.slideBottom:
        navAndFinishFromBottom(context, widget);
        break;
      case TransitionTypeEnum.slideTop:
        navAndFinishFromTop(context, widget);
        break;
      case TransitionTypeEnum.rotation:
        navAndFinishWithRotation(context, widget);
        break;
      case TransitionTypeEnum.size:
        navAndFinishWithSize(context, widget);
        break;
    }
  }

  // Basic transitions
  static void navTo(BuildContext context, Widget widget) => Navigator.push(context, _buildRoute(widget));

  static void navAndFinish(BuildContext context, Widget widget) =>
      Navigator.pushAndRemoveUntil(context, _buildRoute(widget), (route) => false);

  // Scale transitions
  static void navToWithScale(BuildContext context, Widget widget, {Alignment alignment = Alignment.bottomCenter}) =>
      Navigator.push(context, _buildScaleRoute(widget, alignment: alignment));

  static void navAndFinishWithScale(
    BuildContext context,
    Widget widget, {
    Alignment alignment = Alignment.bottomCenter,
  }) => Navigator.pushAndRemoveUntil(context, _buildScaleRoute(widget, alignment: alignment), (route) => false);

  // Slide transitions
  static void navToWithRTL(BuildContext context, Widget widget) =>
      Navigator.push(context, _buildSlideRoute(widget, beginOffset: const Offset(1.0, 0.0)));

  static void navAndFinishWithRTL(BuildContext context, Widget widget) => Navigator.pushAndRemoveUntil(
    context,
    _buildSlideRoute(widget, beginOffset: const Offset(1.0, 0.0)),
    (route) => false,
  );

  static void navToWithLTR(BuildContext context, Widget widget) =>
      Navigator.push(context, _buildSlideRoute(widget, beginOffset: const Offset(-1.0, 0.0)));

  static void navAndFinishWithLTR(BuildContext context, Widget widget) => Navigator.pushAndRemoveUntil(
    context,
    _buildSlideRoute(widget, beginOffset: const Offset(-1.0, 0.0)),
    (route) => false,
  );

  static void navToFromBottom(BuildContext context, Widget widget) =>
      Navigator.push(context, _buildSlideRoute(widget, beginOffset: const Offset(0.0, 1.0)));

  static void navAndFinishFromBottom(BuildContext context, Widget widget) => Navigator.pushAndRemoveUntil(
    context,
    _buildSlideRoute(widget, beginOffset: const Offset(0.0, 1.0)),
    (route) => false,
  );

  static void navToFromTop(BuildContext context, Widget widget) =>
      Navigator.push(context, _buildSlideRoute(widget, beginOffset: const Offset(0.0, -1.0)));

  static void navAndFinishFromTop(BuildContext context, Widget widget) => Navigator.pushAndRemoveUntil(
    context,
    _buildSlideRoute(widget, beginOffset: const Offset(0.0, -1.0)),
    (route) => false,
  );

  // Fade transitions
  static void navToWithFade(BuildContext context, Widget widget) => Navigator.push(context, _buildFadeRoute(widget));

  static void navAndFinishWithFade(BuildContext context, Widget widget) =>
      Navigator.pushAndRemoveUntil(context, _buildFadeRoute(widget), (route) => false);

  // Rotation transitions
  static void navToWithRotation(BuildContext context, Widget widget) =>
      Navigator.push(context, _buildRotationRoute(widget));

  static void navAndFinishWithRotation(BuildContext context, Widget widget) =>
      Navigator.pushAndRemoveUntil(context, _buildRotationRoute(widget), (route) => false);

  // Size transitions
  static void navToWithSize(BuildContext context, Widget widget) => Navigator.push(context, _buildSizeRoute(widget));

  static void navAndFinishWithSize(BuildContext context, Widget widget) =>
      Navigator.pushAndRemoveUntil(context, _buildSizeRoute(widget), (route) => false);

  // Custom transition
  static void navToWithCustomTransition(
    BuildContext context,
    Widget widget, {
    required RouteTransitionsBuilder transitionBuilder,
    Duration transitionDuration = const Duration(milliseconds: 300),
    Duration reverseTransitionDuration = const Duration(milliseconds: 300),
  }) => Navigator.push(
    context,
    _buildCustomRoute(
      widget,
      transitionBuilder: transitionBuilder,
      transitionDuration: transitionDuration,
      reverseTransitionDuration: reverseTransitionDuration,
    ),
  );

  // Helper methods for building routes
  static MaterialPageRoute _buildRoute(Widget widget) => MaterialPageRoute(builder: (context) => widget);

  static PageRouteBuilder _buildScaleRoute(Widget widget, {Alignment alignment = Alignment.center}) => PageRouteBuilder(
    pageBuilder: (context, animation, secondaryAnimation) => widget,
    transitionDuration: const Duration(milliseconds: 500),
    reverseTransitionDuration: const Duration(milliseconds: 300),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final curvedAnimation = CurvedAnimation(parent: animation, curve: Curves.fastOutSlowIn);
      return ScaleTransition(scale: curvedAnimation, alignment: alignment, child: child);
    },
  );

  static PageRouteBuilder _buildSlideRoute(Widget widget, {required Offset beginOffset}) => PageRouteBuilder(
    pageBuilder: (context, animation, secondaryAnimation) => widget,
    transitionDuration: const Duration(milliseconds: 500),
    reverseTransitionDuration: const Duration(milliseconds: 300),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final curvedAnimation = CurvedAnimation(parent: animation, curve: Curves.fastOutSlowIn);
      return SlideTransition(
        position: Tween<Offset>(begin: beginOffset, end: Offset.zero).animate(curvedAnimation),
        child: child,
      );
    },
  );

  static PageRouteBuilder _buildFadeRoute(Widget widget) => PageRouteBuilder(
    pageBuilder: (context, animation, secondaryAnimation) => widget,
    transitionDuration: const Duration(milliseconds: 400),
    reverseTransitionDuration: const Duration(milliseconds: 300),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final curvedAnimation = CurvedAnimation(parent: animation, curve: Curves.easeInOut);
      return FadeTransition(opacity: curvedAnimation, child: child);
    },
  );

  static PageRouteBuilder _buildRotationRoute(Widget widget) => PageRouteBuilder(
    pageBuilder: (context, animation, secondaryAnimation) => widget,
    transitionDuration: const Duration(milliseconds: 600),
    reverseTransitionDuration: const Duration(milliseconds: 300),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final curvedAnimation = CurvedAnimation(parent: animation, curve: Curves.easeInOut);
      return RotationTransition(
        turns: Tween<double>(begin: 0.0, end: 1.0).animate(curvedAnimation),
        child: ScaleTransition(scale: Tween<double>(begin: 0.0, end: 1.0).animate(curvedAnimation), child: child),
      );
    },
  );

  static PageRouteBuilder _buildSizeRoute(Widget widget) => PageRouteBuilder(
    pageBuilder: (context, animation, secondaryAnimation) => widget,
    transitionDuration: const Duration(milliseconds: 400),
    reverseTransitionDuration: const Duration(milliseconds: 300),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final curvedAnimation = CurvedAnimation(parent: animation, curve: Curves.fastOutSlowIn);
      return Align(child: SizeTransition(sizeFactor: curvedAnimation, child: child));
    },
  );

  static PageRouteBuilder _buildCustomRoute(
    Widget widget, {
    required RouteTransitionsBuilder transitionBuilder,
    required Duration transitionDuration,
    required Duration reverseTransitionDuration,
  }) => PageRouteBuilder(
    pageBuilder: (context, animation, secondaryAnimation) => widget,
    transitionDuration: transitionDuration,
    reverseTransitionDuration: reverseTransitionDuration,
    transitionsBuilder: transitionBuilder,
  );
}

// Example of usage:
/*
// الطريقة الجديدة مع Enum:
RouteTransitionAnimation.navToWithTransition(
  context,
  NextScreen(),
  TransitionType.fade
);

RouteTransitionAnimation.navAndFinishWithTransition(
  context,
  HomeScreen(),
  TransitionType.scale,
  alignment: Alignment.topCenter,
);

// الطرق القديمة لا تزال تعمل:
RouteTransitionAnimation.navToWithFade(context, NextScreen());
RouteTransitionAnimation.navAndFinishWithScale(context, HomeScreen());
RouteTransitionAnimation.navToWithRotation(context, DetailScreen());
*/
