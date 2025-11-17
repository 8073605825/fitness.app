import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';
import '../constants/app_strings.dart';
import '../widgets/large_fb_logo.dart';
import '../widgets/navigation_arrows.dart';

/// Professional splash screen for FITBODY app (Page 1)
///
/// Matches the HTML/CSS design exactly:
/// - Dark background (#0d0d0d)
/// - Centered vertically and horizontally
/// - Large FB logo with running person (same as page 2)
/// - FITBODY text in neon yellow
/// - Arrow button at bottom to navigate to welcome screen
/// - Clean, minimalist aesthetic
/// - Fully responsive
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.splashBackground,
      body: SafeArea(
        child: Stack(
          children: [
            _SplashContent(),
            // Bottom navigation - only right arrow on home page
            NavigationArrows(
              showLeftArrow: false,
              showRightArrow: true,
              onNext: () {
                Navigator.pushNamed(context, '/welcome');
              },
            ),
          ],
        ),
      ),
    );
  }
}

/// Internal widget for splash screen content
/// Matches the exact HTML/CSS layout and styling
/// Uses same logo style as page 2
class _SplashContent extends StatelessWidget {
  const _SplashContent();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    // Responsive sizing
    final logoFontSize = size.width < 768
        ? 80.0
        : 100.0; // Smaller than page 2, but same style
    final fitbodyTextSize = size.width < 768 ? 28.0 : 32.0;

    return SizedBox(
      width: double.infinity,
      height: double.infinity,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            // FB Logo with running person (same style as page 2)
            Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: LargeFBLogo(fontSize: logoFontSize),
            ),

            // FITBODY text - matching HTML: margin-top: 8px, font-size: 32px
            Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: Text(
                AppStrings.appName,
                style: GoogleFonts.poppins(
                  fontSize: fitbodyTextSize,
                  fontWeight: FontWeight.w700, // font-weight: 700
                  color: AppColors.neonYellow, // color: #d4ff3f
                  letterSpacing: 0.0,
                  height: 1.0,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
