import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';

/// Professional navigation arrows widget
/// Shows < on left for back, > on right for next
class NavigationArrows extends StatelessWidget {
  final VoidCallback? onBack;
  final VoidCallback? onNext;
  final bool showLeftArrow;
  final bool showRightArrow;

  const NavigationArrows({
    super.key,
    this.onBack,
    this.onNext,
    this.showLeftArrow = true,
    this.showRightArrow = true,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: SafeArea(
        top: false,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
            child: Row(
              mainAxisAlignment: showLeftArrow && showRightArrow
                  ? MainAxisAlignment.spaceBetween
                  : (showRightArrow
                      ? MainAxisAlignment.end
                      : MainAxisAlignment.start),
              children: [
                // Left arrow - back navigation
                if (showLeftArrow && onBack != null)
                  _ArrowButton(
                    symbol: '<',
                    onTap: onBack!,
                  ),

                // Right arrow - next page navigation
                if (showRightArrow && onNext != null)
                  _ArrowButton(
                    symbol: '>',
                    onTap: onNext!,
                  ),
              ],
            ),
          ),
      ),
    );
  }
}

/// Individual arrow button widget
class _ArrowButton extends StatelessWidget {
  final String symbol;
  final VoidCallback onTap;

  const _ArrowButton({
    required this.symbol,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 48.0,
        height: 48.0,
        decoration: BoxDecoration(
          color: AppColors.neonYellow.withOpacity(0.15),
          shape: BoxShape.circle,
          border: Border.all(
            color: AppColors.neonYellow.withOpacity(0.5),
            width: 1.5,
          ),
        ),
        child: Center(
          child: Text(
            symbol,
            style: GoogleFonts.poppins(
              fontSize: 24.0,
              fontWeight: FontWeight.w700,
              color: AppColors.neonYellow,
              height: 1.0,
            ),
          ),
        ),
      ),
    );
  }
}

