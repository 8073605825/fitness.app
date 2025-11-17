import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

/// Nutrition icon widget matching page4.html SVG
/// Shows a plate/bowl with checkmark in purple and yellow
class NutritionIcon extends StatelessWidget {
  final double size;

  const NutritionIcon({
    super.key,
    this.size = 36.0,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _NutritionIconPainter(),
      ),
    );
  }
}

/// Custom painter for nutrition icon matching SVG from page4.html
class _NutritionIconPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 36.0; // SVG viewBox is 36x36

    // Draw the bowl/plate shape (yellow, bottom)
    final bowlPath = Path()
      ..moveTo(22.5 * scale, 25.5 * scale)
      ..lineTo(18.75 * scale, 25.5 * scale)
      ..lineTo(15.75 * scale, 32.25 * scale)
      ..lineTo(31.5 * scale, 32.25 * scale)
      ..lineTo(28.5 * scale, 25.5 * scale)
      ..lineTo(24.75 * scale, 25.5 * scale)
      ..close();
    
    final bowlPaint = Paint()
      ..color = AppColors.accent // #F9ED32
      ..style = PaintingStyle.fill;
    canvas.drawPath(bowlPath, bowlPaint);

    // Draw the main plate/bowl shape (yellow, top)
    final platePaint = Paint()
      ..color = AppColors.accent // #F9ED32
      ..style = PaintingStyle.fill;
    
    final platePath = Path()
      ..moveTo(28.0263 * scale, 10.9725 * scale)
      ..cubicTo(
        26.9663 * scale, 8.3625 * scale,
        24.4988 * scale, 6.75 * scale,
        21.6563 * scale, 6.75 * scale,
      )
      ..cubicTo(
        19.7438 * scale, 6.75 * scale,
        18.0263 * scale, 7.56 * scale,
        16.9238 * scale, 8.8425 * scale,
      )
      ..cubicTo(
        16.5938 * scale, 8.49375 * scale,
        16.2 * scale, 8.19 * scale,
        15.75 * scale, 7.9425 * scale,
      )
      ..cubicTo(
        15.3 * scale, 7.695 * scale,
        14.85 * scale, 7.5 * scale,
        14.3363 * scale, 7.5 * scale,
      )
      ..cubicTo(
        14.0738 * scale, 7.5 * scale,
        13.8038 * scale, 7.5375 * scale,
        13.5413 * scale, 7.62 * scale,
      )
      ..cubicTo(
        12.4388 * scale, 7.9425 * scale,
        11.5163 * scale, 8.64 * scale,
        10.9463 * scale, 9.615 * scale,
      )
      ..cubicTo(
        9.88625 * scale, 11.43 * scale,
        10.1213 * scale, 13.905 * scale,
        11.1038 * scale, 15.525 * scale,
      )
      ..cubicTo(
        11.1813 * scale, 15.6525 * scale,
        11.2663 * scale, 15.7725 * scale,
        11.3513 * scale, 15.8925 * scale,
      )
      ..cubicTo(
        11.4938 * scale, 16.11 * scale,
        11.6288 * scale, 16.2825 * scale,
        11.7713 * scale, 16.4475 * scale,
      )
      ..cubicTo(
        14.6138 * scale, 19.8 * scale,
        17.6588 * scale, 22.3875 * scale,
        20.8238 * scale, 24.165 * scale,
      )
      ..cubicTo(
        21.4688 * scale, 24.51 * scale,
        22.1438 * scale, 24.69 * scale,
        22.8488 * scale, 24.69 * scale,
      )
      ..cubicTo(
        25.5938 * scale, 24.69 * scale,
        27.8438 * scale, 22.44 * scale,
        27.8438 * scale, 19.695 * scale,
      )
      ..cubicTo(
        27.8438 * scale, 19.3425 * scale,
        27.8138 * scale, 18.9975 * scale,
        27.7538 * scale, 18.66 * scale,
      )
      ..cubicTo(
        29.6138 * scale, 17.2275 * scale,
        30.2288 * scale, 14.625 * scale,
        29.1338 * scale, 12.33 * scale,
      )
      ..cubicTo(
        28.8038 * scale, 11.6775 * scale,
        28.4438 * scale, 11.3025 * scale,
        28.0238 * scale, 10.9725 * scale,
      )
      ..close();
    
    canvas.drawPath(platePath, platePaint);

    // Draw the circle (purple) at center
    final circlePaint = Paint()
      ..color = AppColors.primaryOnboarding // #A996FF
      ..style = PaintingStyle.fill;
    canvas.drawCircle(
      Offset(27 * scale, 18 * scale),
      6 * scale,
      circlePaint,
    );

    // Draw the checkmark (yellow)
    final checkPaint = Paint()
      ..color = AppColors.accent // #F9ED32
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5 * scale
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    
    final checkPath = Path()
      ..moveTo(24.1875 * scale, 18.0938 * scale)
      ..lineTo(26.25 * scale, 20.1562 * scale)
      ..lineTo(29.8125 * scale, 16.5938 * scale);
    
    canvas.drawPath(checkPath, checkPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

