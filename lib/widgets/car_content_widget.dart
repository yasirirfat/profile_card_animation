import 'package:flutter/material.dart';

class CardContentWidget extends StatelessWidget {
  final Color whiteColor;

  const CardContentWidget({
    super.key,
    required this.whiteColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Spacer(flex: 10),
        Expanded(
          flex: 35,
          child: Container(
            decoration: const BoxDecoration(
              color: Colors.amber,
              image: DecorationImage(
                image: AssetImage('assets/yasir.png'),
              ),
              shape: BoxShape.circle,
            ),
          ),
        ),
        const Spacer(flex: 2),
        Expanded(
          flex: 13,
          child: Text(
            'Yasir',
            style: TextStyle(
              color: whiteColor,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Expanded(
          flex: 10,
          child: Text(
            'Flutter Developer',
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.85),
              fontSize: 14,
              fontWeight: const FontWeight(400),
            ),
          ),
        ),
        Expanded(
          flex: 25,
          child: Row(
            children: [
              const Spacer(flex: 12),
              Expanded(
                flex: 20,
                child: Icon(
                  Icons.favorite,
                  color: whiteColor,
                  size: 30,
                ),
              ),
              const Spacer(flex: 8),
              Expanded(
                flex: 20,
                child: Icon(
                  Icons.chat,
                  color: whiteColor,
                  size: 25,
                ),
              ),
              const Spacer(flex: 8),
              Expanded(
                flex: 20,
                child: Icon(
                  Icons.share_outlined,
                  color: whiteColor,
                  size: 25,
                ),
              ),
              const Spacer(flex: 12),
            ],
          ),
        ),
        const Spacer(flex: 5),
      ],
    );
  }
}