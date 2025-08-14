import 'package:flutter/material.dart';

class BookBackgroundIcons extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
        ),
        child: CustomPaint(
          painter: BookBackgroundPainter(),
        ),
      ),
    );
  }
}

class BookBackgroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Color(0xFFE5E7EB)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    // Draw book icons in background
    for (int i = 0; i < 20; i++) {
      final x = (i * 80) % size.width;
      final y = (i * 60) % size.height;
      
      // Open book icon
      if (i % 2 == 0) {
        _drawOpenBook(canvas, Offset(x, y), paint);
      } else {
        // Stack of books icon
        _drawBookStack(canvas, Offset(x, y), paint);
      }
    }
  }

  void _drawOpenBook(Canvas canvas, Offset center, Paint paint) {
    // Left page
    canvas.drawRect(
      Rect.fromCenter(center: center - Offset(8, 0), width: 16, height: 20),
      paint,
    );
    // Right page
    canvas.drawRect(
      Rect.fromCenter(center: center + Offset(8, 0), width: 16, height: 20),
      paint,
    );
    // Spine
    canvas.drawLine(
      center - Offset(0, 10),
      center + Offset(0, 10),
      paint,
    );
  }

  void _drawBookStack(Canvas canvas, Offset center, Paint paint) {
    for (int i = 0; i < 3; i++) {
      canvas.drawRect(
        Rect.fromCenter(
          center: center + Offset(0, i * 3),
          width: 20,
          height: 4,
        ),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
