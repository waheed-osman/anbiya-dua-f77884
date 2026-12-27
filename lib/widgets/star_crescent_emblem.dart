import 'package:flutter/material.dart';
import 'dart:math' as math;

class StarCrescentEmblem extends StatelessWidget {
  final double size;
  final Color? color;

  const StarCrescentEmblem({
    super.key,
    this.size = 32.0,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveColor = color ?? const Color(0xFFD4AF37); // لون ذهبي إسلامي راقٍ

    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _StarCrescentPainter(color: effectiveColor),
      ),
    );
  }
}

class _StarCrescentPainter extends CustomPainter {
  final Color color;

  _StarCrescentPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    // رسم الهلال الإسلامي
    final crescentPath = Path();
    // الدائرة الخارجية الكبرى للهلال
    crescentPath.addOval(Rect.fromCircle(center: center, radius: radius * 0.9));

    // دائرة الطرح (لصنع تقوس الهلال)
    final cutoutCenter = Offset(center.dx + radius * 0.35, center.dy);
    final cutoutPath = Path();
    cutoutPath.addOval(Rect.fromCircle(center: cutoutCenter, radius: radius * 0.75));

    final finalCrescentPath = Path.combine(
      PathOperation.difference,
      crescentPath,
      cutoutPath,
    );

    // للتأكد من نظافة الرسم وقوس الهلال الأنيق
    canvas.drawPath(finalCrescentPath, paint);

    // إضافة نجمة سباعية أو خماسية داخل أو بجانب الهلال (نجمة إسلامية متناسقة)
    final starCenter = Offset(center.dx - radius * 0.25, center.dy);
    final starRadius = radius * 0.35;
    final starPath = _createStarPath(starCenter, starRadius, 8);
    
    final starPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    canvas.drawPath(starPath, starPaint);
  }

  Path _createStarPath(Offset center, double radius, int points) {
    final path = Path();
    final angle = math.pi / points;

    for (int i = 0; i < 2 * points; i++) {
      final r = (i % 2 == 0) ? radius : radius * 0.45;
      final currAngle = i * angle - math.pi / 2;
      final x = center.dx + r * math.cos(currAngle);
      final y = center.dy + r * math.sin(currAngle);

      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    path.close();
    return path;
  }

  @override
  bool shouldRepaint(covariant _StarCrescentPainter oldDelegate) {
    return oldDelegate.color != color;
  }
}
