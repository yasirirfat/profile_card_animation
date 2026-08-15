import 'package:flutter/material.dart';
import 'package:flutter_animation_practice/widgets/car_content_widget.dart';


class AnimatedCardWidget extends StatelessWidget {
  final double left;
  final double top;
  final double turns;
  final double scale;
  final double opacity;
  final double width1;
  final double height1;
  final Color startColor;
  final Color centerColor;
  final Color endColor;
  final Color whiteColor;
  final VoidCallback onTap;
  final GestureDragUpdateCallback onPanUpdate;

  const AnimatedCardWidget({
    super.key,
    required this.left,
    required this.top,
    required this.turns,
    required this.scale,
    required this.opacity,
    required this.width1,
    required this.height1,
    required this.startColor,
    required this.centerColor,
    required this.endColor,
    required this.whiteColor,
    required this.onTap,
    required this.onPanUpdate,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedPositioned(
      left: left,
      top: top,
      duration: const Duration(seconds: 1),
      child: AnimatedRotation(
        turns: turns,
        duration: const Duration(seconds: 1),
        child: AnimatedScale(
          scale: scale,
          duration: const Duration(seconds: 1),
          child: AnimatedOpacity(
            opacity: opacity,
            duration: const Duration(seconds: 1),
            child: GestureDetector(
              onTap: onTap,
              onPanUpdate: onPanUpdate,
              child: AnimatedContainer(
                duration: const Duration(seconds: 1),
                height: height1,
                width: width1,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [startColor, centerColor, endColor],
                  ),
                ),
                child: CardContentWidget(whiteColor: whiteColor),
              ),
            ),
          ),
        ),
      ),
    );
  }
}