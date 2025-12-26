import 'dart:async';
import 'package:flutter/material.dart';

class FrogCarousel extends StatefulWidget {
  const FrogCarousel({super.key});

  @override
  State<FrogCarousel> createState() => _FrogCarouselState();
}

class _FrogCarouselState extends State<FrogCarousel> {
  final frogs = [
    'assets/images/frog_1.png',
    'assets/images/frog_2.png',
    'assets/images/frog_3.png',
  ];

  int index = 0;
  Timer? timer;

  @override
  void initState() {
    super.initState();
    timer = Timer.periodic(const Duration(seconds: 2), (_) {
      setState(() => index = (index + 1) % frogs.length);
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 500),
      transitionBuilder: (child, animation) {
        return FadeTransition(
          opacity: animation,
          child: ScaleTransition(scale: animation, child: child),
        );
      },
      child: Image.asset(
        frogs[index],
        key: ValueKey(frogs[index]),
        height: 180,
      ),
    );
  }
}
