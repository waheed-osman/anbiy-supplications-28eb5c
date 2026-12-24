import 'package:flutter/material.dart';

class IslamicStarBadge extends StatelessWidget {
  final double size;
  final Color? color;

  const IslamicStarBadge({super.key, this.size = 48, this.color});

  @override
  Widget build(BuildContext context) {
    final themeColor = color ?? Theme.of(context).colorScheme.tertiary;
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: StarPainter(color: themeColor),
      ),
    );
  }
}

class StarPainter extends CustomPainter {
  final Color color;

  StarPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 4;

    // Draw simple dual square Islamic motif
    canvas.save();
    canvas.translate(center.dx, center.dy);
    for (int i = 0; i < 2; i++) {
      canvas.rotate(0.785398); // 45 degrees
      final rect = Rect.fromCircle(center: Offset.zero, radius: radius * 0.85);
      canvas.drawRect(rect, paint);
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
