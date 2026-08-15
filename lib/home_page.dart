import 'package:flutter/material.dart';
import 'widgets/animated_card.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  double turns = 0.0;
  double scale = 1.0;
  double opacity = 1.0;
  double width1 = 160.0;
  double height1 = 200.0;
  double left = 100.0;
  double top = 250.0;
  
  Color whiteColor = Colors.white.withValues(alpha: 0.98);
  Color startColor = const Color(0xFF4FACFE);
  Color centerColor = const Color(0xFF00C6FF);
  Color endColor = const Color(0xFF0061FF);

  void _incrementCounter() {
    setState(() {
      if (startColor == const Color(0xFF4FACFE) &&
          centerColor == const Color(0xFF00C6FF) &&
          endColor == const Color(0xFF0061FF)) {
        startColor = const Color(0xFFD66EFD);
        centerColor = const Color(0xFFA445F2);
        endColor = const Color(0xFF7B2FF7);
      } else {
        startColor = const Color(0xFF4FACFE);
        centerColor = const Color(0xFF00C6FF);
        endColor = const Color(0xFF0061FF);
      }

      if (turns == 0.0) {
        turns = 0.05;
      } else {
        turns = 0.0;
      }

      if (scale == 1.0) {
        scale = 1.25;
      } else {
        scale = 1.0;
      }

      if (width1 == 160.0) {
        width1 = 200.0;
      } else {
        width1 = 160.0;
      }

      if (height1 == 200.0) {
        height1 = 250.0;
      } else {
        height1 = 200.0;
      }

      if (opacity == 1.0) {
        opacity = 0.7;
      } else {
        opacity = 1.0;
      }
    });
  }

  void _onPanUpdate(DragUpdateDetails details) {
    setState(() {
      left += details.delta.dx;
      top += details.delta.dy;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E3B5E),
      appBar: AppBar(
        backgroundColor: const Color(0xFF00C6FF),
        title: Text(widget.title, style: const TextStyle(color: Colors.white)),
      ),
      body: Center(
        child: Stack(
          children: [
            AnimatedCardWidget(
              left: left,
              top: top,
              turns: turns,
              scale: scale,
              opacity: opacity,
              width1: width1,
              height1: height1,
              startColor: startColor,
              centerColor: centerColor,
              endColor: endColor,
              whiteColor: whiteColor,
              onTap: _incrementCounter,
              onPanUpdate: _onPanUpdate,
            ),
          ],
        ),
      ),
    );
  }
}