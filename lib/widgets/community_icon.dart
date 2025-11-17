import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

/// Community icon widget matching page5.html SVG
/// Shows people/community icon in yellow (#F9ED32)
class CommunityIcon extends StatelessWidget {
  final double size;

  const CommunityIcon({
    super.key,
    this.size = 48.0,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _CommunityIconPainter(),
      ),
    );
  }
}

/// Custom painter for community icon matching SVG from page5.html
/// SVG path: M16 11c1.66 0 2.99-1.34 2.99-3S17.66 5 16 5c-1.66 0-3 1.34-3 3s1.34 3 3 3zm-8 0c1.66 0 2.99-1.34 2.99-3S9.66 5 8 5C6.34 5 5 6.34 5 8s1.34 3 3 3zm0 2c-2.33 0-7 1.17-7 3.5V19h14v-2.5c0-2.33-4.67-3.5-7-3.5zm8 0c-.29 0-.62.02-.97.05 1.16.84 1.97 1.97 1.97 3.45V19h6v-2.5c0-2.33-4.67-3.5-7-3.5z
class _CommunityIconPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0; // SVG viewBox is 24x24
    final paint = Paint()
      ..color = AppColors.accent // #F9ED32
      ..style = PaintingStyle.fill;

    // Right group circles (top and bottom)
    // Top circle
    canvas.drawCircle(Offset(16 * scale, 8 * scale), 3 * scale, paint);
    // Bottom circle (slightly smaller)
    canvas.drawCircle(Offset(16 * scale, 16 * scale), 2.5 * scale, paint);
    
    // Left group circles
    // Top circle
    canvas.drawCircle(Offset(8 * scale, 8 * scale), 3 * scale, paint);
    // Bottom circle (slightly smaller)
    canvas.drawCircle(Offset(8 * scale, 16 * scale), 2.5 * scale, paint);

    // Body shapes connecting the circles
    // Right person body (connecting two circles)
    final rightBody = Path()
      ..addRRect(RRect.fromRectAndRadius(
        Rect.fromLTWH(14 * scale, 10 * scale, 4 * scale, 6 * scale),
        Radius.circular(2 * scale),
      ));
    canvas.drawPath(rightBody, paint);

    // Left person body (connecting two circles)
    final leftBody = Path()
      ..addRRect(RRect.fromRectAndRadius(
        Rect.fromLTWH(6 * scale, 10 * scale, 4 * scale, 6 * scale),
        Radius.circular(2 * scale),
      ));
    canvas.drawPath(leftBody, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

