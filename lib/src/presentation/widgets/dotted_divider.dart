import 'package:flutter/material.dart';

class DottedDivider extends StatelessWidget {
  final Color color;
  final double height;
  final double dotWidth;
  final double dotSpacing;

  const DottedDivider({
    super.key,
    required this.color,
    this.height = 1.0,
    this.dotWidth = 4.0,
    this.dotSpacing = 4.0,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: CustomPaint(
        painter: _DottedLinePainter(
          color: color,
          dotWidth: dotWidth,
          dotSpacing: dotSpacing,
        ),
        size: Size.infinite,
      ),
    );
  }
}

class _DottedLinePainter extends CustomPainter {
  final Color color;
  final double dotWidth;
  final double dotSpacing;

  _DottedLinePainter({
    required this.color,
    required this.dotWidth,
    required this.dotSpacing,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1
      ..strokeCap = StrokeCap.round;

    double startX = 0;
    final y = size.height / 2;

    while (startX < size.width) {
      canvas.drawLine(Offset(startX, y), Offset(startX + dotWidth, y), paint);
      startX += dotWidth + dotSpacing;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
