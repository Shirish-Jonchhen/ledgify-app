import 'package:flutter/material.dart';

class AppGradientLinearProgressIndicator extends StatelessWidget {
  final double value; // Progress value between 0.0 and 1.0
  final double height;
  final BorderRadiusGeometry borderRadius;
  final BorderRadiusGeometry borderRadiusActive;
  final Color backgroundColor;
  final LinearGradient gradient;
  final Duration animationDuration;
  final Curve animationCurve;

  const AppGradientLinearProgressIndicator({
    super.key,
    required this.value,
    this.height = 8.0,
    this.borderRadius = const BorderRadius.all(Radius.circular(100)),
    this.backgroundColor = Colors.white,
    required this.gradient,
    this.borderRadiusActive = const BorderRadius.all(Radius.circular(100)),
    this.animationDuration = const Duration(milliseconds: 500),
    this.animationCurve = Curves.easeInOut,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius,
      child: Stack(
        children: [
          Container(
            height: height,
            color: backgroundColor,
          ),
          TweenAnimationBuilder<double>(
            tween: Tween<double>(
              begin: 0,
              end: value.clamp(0.0, 1.0),
            ),
            duration: animationDuration,
            curve: animationCurve,
            builder: (context, animatedValue, child) {
              return FractionallySizedBox(
                alignment: Alignment.centerLeft,
                widthFactor: animatedValue,
                child: Container(
                  height: height,
                  decoration: BoxDecoration(
                    borderRadius: borderRadiusActive,
                    gradient: gradient,
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
