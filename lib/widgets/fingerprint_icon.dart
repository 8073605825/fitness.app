import 'package:flutter/material.dart';
import 'dart:ui' as ui;
import '../constants/app_colors.dart';

/// Fingerprint icon widget with gradient effect
/// Matches the CSS gradient: linear-gradient(135deg, #A445B2, #D41872, #FF0066)
class FingerprintIcon extends StatelessWidget {
  final double size;

  const FingerprintIcon({
    super.key,
    this.size = 28.0,
  });

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      shaderCallback: (bounds) => ui.Gradient.linear(
        const Offset(0, 0), // Start point (top-left)
        Offset(bounds.width, bounds.height), // End point (bottom-right) - 135deg
        [
          AppColors.fingerprintGradientStart, // #A445B2
          AppColors.fingerprintGradientMiddle, // #D41872
          AppColors.fingerprintGradientEnd, // #FF0066
        ],
        [0.0, 0.5, 1.0], // Color stops
      ),
      child: Icon(
        Icons.fingerprint,
        size: size,
        color: Colors.white, // This will be replaced by the gradient
      ),
    );
  }
}

