import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

/// Professional FB logo widget with running person icon integrated into the B letter
/// 
/// Matches the HTML/CSS SVG paths exactly:
/// - F letter: M0,0 H35 L35,35 H15 V15 H0 V0 Z M0,45 H35 V80 H0 V45 Z
/// - B letter: M52,0 C77.46,0 100,17.91 100,40 C100,62.09 77.46,80 52,80 L52,0 Z
/// 
/// Features:
/// - Bold, block-style "F" and "B" letters in vibrant purple
/// - Running person silhouette in lime green positioned in upper curve of "B"
/// - Exact SVG path matching for pixel-perfect design
/// - Scalable and responsive
class FitBodyLogo extends StatelessWidget {
  /// Size of the logo (width)
  final double size;

  const FitBodyLogo({
    super.key,
    this.size = 128.0,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size * 0.8, // Maintain 100:80 aspect ratio
      child: CustomPaint(
        painter: _FitBodyLogoPainter(),
      ),
    );
  }
}

/// Custom painter that draws the FB logo matching HTML SVG exactly
class _FitBodyLogoPainter extends CustomPainter {
  // Design constants (matching HTML viewBox="0 0 100 80")
  static const double _viewBoxWidth = 100.0;

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / _viewBoxWidth;
    
    // Draw the "F" letter - exact HTML SVG path
    _drawLetterF(canvas, scale);
    
    // Draw the "B" letter - exact HTML SVG path
    _drawLetterB(canvas, scale);
    
    // Draw the running person in the upper curve of B
    _drawRunningPerson(canvas, scale);
  }

  /// Draws the letter "F" using exact HTML SVG path:
  /// M0,0 H35 L35,35 H15 V15 H0 V0 Z M0,45 H35 V80 H0 V45 Z
  void _drawLetterF(Canvas canvas, double scale) {
    final paint = Paint()
      ..color = AppColors.primary // Purple #9a65ff
      ..style = PaintingStyle.fill;

    // Top part: M0,0 H35 L35,35 H15 V15 H0 V0 Z
    final fTopPath = Path()
      ..moveTo(0, 0)
      ..lineTo(35 * scale, 0)
      ..lineTo(35 * scale, 35 * scale)
      ..lineTo(15 * scale, 35 * scale)
      ..lineTo(15 * scale, 15 * scale)
      ..lineTo(0, 15 * scale)
      ..close();
    canvas.drawPath(fTopPath, paint);

    // Bottom part: M0,45 H35 V80 H0 V45 Z
    final fBottomPath = Path()
      ..moveTo(0, 45 * scale)
      ..lineTo(35 * scale, 45 * scale)
      ..lineTo(35 * scale, 80 * scale)
      ..lineTo(0, 80 * scale)
      ..close();
    canvas.drawPath(fBottomPath, paint);
  }

  /// Draws the letter "B" using exact HTML SVG path:
  /// M52,0 C77.46,0 100,17.91 100,40 C100,62.09 77.46,80 52,80 L52,0 Z
  void _drawLetterB(Canvas canvas, double scale) {
    final paint = Paint()
      ..color = AppColors.primary // Purple #9a65ff
      ..style = PaintingStyle.fill;

    final bPath = Path()
      ..moveTo(52 * scale, 0)
      ..cubicTo(
        77.46 * scale, 0,
        100 * scale, 17.91 * scale,
        100 * scale, 40 * scale,
      )
      ..cubicTo(
        100 * scale, 62.09 * scale,
        77.46 * scale, 80 * scale,
        52 * scale, 80 * scale,
      )
      ..lineTo(52 * scale, 0)
      ..close();
    
    canvas.drawPath(bPath, paint);
  }

  /// Draws the running person silhouette in lime green inside the upper curve of B
  /// Positioned at x=55-95, y=15-65 (matching HTML foreignObject)
  void _drawRunningPerson(Canvas canvas, double scale) {
    final paint = Paint()
      ..color = AppColors.neonYellow // Neon yellow #d4ff3f
      ..style = PaintingStyle.fill;

    // Center of running person (matching HTML positioning)
    final personX = 75 * scale;
    final personY = 25 * scale;
    final headRadius = 4.5 * scale;

    // Head (circle) - centered
    canvas.drawCircle(
      Offset(personX, personY),
      headRadius,
      paint,
    );

    // Body (torso) - vertical oval shape
    final bodyRect = Rect.fromLTWH(
      personX - 2 * scale,
      personY + headRadius + 0.5 * scale,
      4 * scale,
      9 * scale,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(bodyRect, Radius.circular(2 * scale)),
      paint,
    );

    // Left arm (forward swing) - right side visually
    final leftArmPath = Path()
      ..moveTo(personX + 2 * scale, personY + headRadius + 1.5 * scale)
      ..lineTo(personX + 5.5 * scale, personY + headRadius - 1 * scale)
      ..lineTo(personX + 6 * scale, personY + headRadius + 1.5 * scale)
      ..lineTo(personX + 4.5 * scale, personY + headRadius + 3.5 * scale)
      ..lineTo(personX + 2.5 * scale, personY + headRadius + 4.5 * scale)
      ..close();
    canvas.drawPath(leftArmPath, paint);

    // Right arm (back swing) - left side visually
    final rightArmPath = Path()
      ..moveTo(personX - 2 * scale, personY + headRadius + 2 * scale)
      ..lineTo(personX - 5.5 * scale, personY + headRadius + 4.5 * scale)
      ..lineTo(personX - 5.8 * scale, personY + headRadius + 6.5 * scale)
      ..lineTo(personX - 4 * scale, personY + headRadius + 7.5 * scale)
      ..lineTo(personX - 1.5 * scale, personY + headRadius + 6.5 * scale)
      ..close();
    canvas.drawPath(rightArmPath, paint);

    // Left leg (forward stride)
    final leftLegPath = Path()
      ..moveTo(personX - 1 * scale, personY + headRadius + 9 * scale)
      ..lineTo(personX - 2.5 * scale, personY + headRadius + 17 * scale)
      ..lineTo(personX - 1 * scale, personY + headRadius + 18 * scale)
      ..lineTo(personX + 1 * scale, personY + headRadius + 17.5 * scale)
      ..lineTo(personX + 1.8 * scale, personY + headRadius + 14.5 * scale)
      ..close();
    canvas.drawPath(leftLegPath, paint);

    // Right leg (back stride)
    final rightLegPath = Path()
      ..moveTo(personX + 2 * scale, personY + headRadius + 9.5 * scale)
      ..lineTo(personX + 4.5 * scale, personY + headRadius + 15 * scale)
      ..lineTo(personX + 5 * scale, personY + headRadius + 16.5 * scale)
      ..lineTo(personX + 3 * scale, personY + headRadius + 17.5 * scale)
      ..lineTo(personX + 1.5 * scale, personY + headRadius + 15.5 * scale)
      ..close();
    canvas.drawPath(rightLegPath, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
