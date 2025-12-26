import 'package:flutter/material.dart';

class BottomCurve extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = const Color(0xFF8ED23B);

    final path = Path()
      ..moveTo(0, 40)
      ..quadraticBezierTo(
        size.width / 2,
        -40,
        size.width,
        40,
      )
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
