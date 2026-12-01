import 'package:flutter/material.dart';

class FieldArt extends StatelessWidget {
  final double height;

  const FieldArt({super.key, this.height = 112});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: double.infinity,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF1C654B), Color(0xFF3F9A66), Color(0xFF174B3D)],
        ),
      ),
      child: Stack(
        children: [
          Positioned.fill(child: CustomPaint(painter: _PitchPainter())),
          Center(
            child: Icon(
              Icons.sports_soccer,
              size: height * .42,
              color: Colors.white.withValues(alpha: .86),
            ),
          ),
        ],
      ),
    );
  }
}

class _PitchPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: .55)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    canvas.drawRect(
      Rect.fromLTWH(size.width * .08, size.height * .12,
          size.width * .84, size.height * .76),
      paint,
    );
    canvas.drawLine(
      Offset(size.width / 2, size.height * .12),
      Offset(size.width / 2, size.height * .88),
      paint,
    );
    canvas.drawCircle(
      Offset(size.width / 2, size.height / 2),
      size.height * .19,
      paint,
    );
    canvas.drawRect(
      Rect.fromLTWH(size.width * .08, size.height * .32,
          size.width * .16, size.height * .36),
      paint,
    );
    canvas.drawRect(
      Rect.fromLTWH(size.width * .76, size.height * .32,
          size.width * .16, size.height * .36),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
