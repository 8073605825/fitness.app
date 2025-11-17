import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';

/// Large FB logo with running person icon positioned in center
/// Matches page2.html design: 120px font size, purple text, neon lime running person
class LargeFBLogo extends StatelessWidget {
  final double fontSize;

  const LargeFBLogo({
    super.key,
    this.fontSize = 120.0,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        // FB text - purple, 120px, extrabold
        Text(
          'FB',
          style: GoogleFonts.poppins(
            fontSize: fontSize,
            fontWeight: FontWeight.w800, // font-extrabold
            color: AppColors.primary, // #7B61FF
            height: 1.0, // leading-none
            letterSpacing: 0,
          ),
        ),
        // Running person icon positioned in center
        Positioned(
          left: fontSize * 0.65, // Position to center-right of FB (translate-x-[15%])
          child: _RunningPersonIcon(size: fontSize * 0.42), // 50px when fontSize is 120px
        ),
      ],
    );
  }
}

/// Running person SVG icon widget
/// Matches the SVG from page2.html
class _RunningPersonIcon extends StatelessWidget {
  final double size;

  const _RunningPersonIcon({required this.size});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _RunningPersonPainter(),
      ),
    );
  }
}

/// Custom painter for running person icon
/// Simplified version matching the SVG path from page2.html
class _RunningPersonPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.neonLime // #DFFF6B
      ..style = PaintingStyle.fill;

    final scale = size.width / 24.0; // SVG viewBox is 24x24
    final centerX = 12 * scale;
    final centerY = 12 * scale;

    // Simplified running person - head
    canvas.drawCircle(
      Offset(centerX, centerY - 8 * scale),
      2.5 * scale,
      paint,
    );

    // Body
    final bodyRect = Rect.fromLTWH(
      centerX - 1.5 * scale,
      centerY - 5 * scale,
      3 * scale,
      6 * scale,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(bodyRect, Radius.circular(1.5 * scale)),
      paint,
    );

    // Arms (running motion)
    // Left arm forward
    final leftArmRect = Rect.fromLTWH(
      centerX + 1.5 * scale,
      centerY - 4 * scale,
      2 * scale,
      4 * scale,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(leftArmRect, Radius.circular(1 * scale)),
      paint,
    );

    // Right arm back
    final rightArmRect = Rect.fromLTWH(
      centerX - 3.5 * scale,
      centerY - 2 * scale,
      2 * scale,
      3.5 * scale,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(rightArmRect, Radius.circular(1 * scale)),
      paint,
    );

    // Legs (running stride)
    // Left leg forward
    final leftLegRect = Rect.fromLTWH(
      centerX - 1 * scale,
      centerY + 1 * scale,
      1.5 * scale,
      6 * scale,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(leftLegRect, Radius.circular(0.75 * scale)),
      paint,
    );

    // Right leg back
    final rightLegRect = Rect.fromLTWH(
      centerX + 1 * scale,
      centerY + 2 * scale,
      1.5 * scale,
      5 * scale,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(rightLegRect, Radius.circular(0.75 * scale)),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

