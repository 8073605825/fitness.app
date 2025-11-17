import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';
import '../widgets/navigation_arrows.dart';

/// Onboarding screen matching page3.html and image reference
/// 
/// Features:
/// - Full-screen background image
/// - Skip button at top right
/// - Centered purple card attached to left/right
/// - Running icon (yellow)
/// - Heading text (white)
/// - Page indicators (dashes - first white, others light purple)
/// - Next button at bottom
/// - Only left arrow for back navigation
/// - Max width: 390px (matching page4.html)
/// - Fully responsive
class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final maxWidth = 390.0;
    final screenWidth = size.width < maxWidth ? size.width : maxWidth;

    return Scaffold(
      backgroundColor: AppColors.backgroundDarkOnboarding,
      body: Center(
        child: Container(
          width: screenWidth,
          height: size.height,
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: Stack(
            children: [
              // Background image
              _BackgroundImage(),
              
              // Main content
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Column(
                    children: [
                      // Skip button below status bar
                      _SkipButton(),
                      
                      // Spacer to push content to middle section
                      const Spacer(flex: 2),
                      
                      // Content card (centered in middle section, attached to left/right)
                      _OnboardingContent(),
                      
                      // Next button
                      _NextButton(),
                      
                      // Bottom spacing before navigation arrows
                      const SizedBox(height: 24.0),
                    ],
                  ),
                ),
              ),
              
              // Bottom navigation - only left arrow (no right arrow)
              NavigationArrows(
                showLeftArrow: true,
                showRightArrow: false,
                onBack: () {
                  if (Navigator.canPop(context)) {
                    Navigator.pop(context);
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Background image widget
class _BackgroundImage extends StatelessWidget {
  static const String imageUrl =
      'https://lh3.googleusercontent.com/aida-public/AB6AXuBhUtT5bV9sUJ1n2iEnmU8Qph3-ZyM779EIGMk-BoNpxe_WgcLHRovCFX3lt03szzG8BYkK8ctm6xXBS0qUrEUvwq5aOdhTmN3ZMLwnL38bbEAryovK-5bCOR7F5-kn1L3IDZC84l5XbQOmQl8Z430XqTClzY3YepmoanO62L1dmNPmDOKQIoTzXwcN3ZdVdNod76ysKvWY4t3s9vGFflwJKHQFQWAUU96kGpvsVmtqgZUINpaGkM45gpWxBG8GyIUFBi1_p6b8ow0';

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: Image.network(
        imageUrl,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(color: AppColors.backgroundDarkOnboarding);
        },
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return Container(
            color: AppColors.backgroundDarkOnboarding,
            child: const Center(
              child: CircularProgressIndicator(color: AppColors.accent),
            ),
          );
        },
      ),
    );
  }
}

/// Skip button widget
/// Positioned in top-right corner
class _SkipButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.only(top: 16.0), // pt-4 equivalent
        child: Align(
          alignment: Alignment.topRight,
          child: GestureDetector(
            onTap: () {
              // Navigate to home/main screen
              // Navigator.pushNamedAndRemoveUntil(context, '/home', (route) => false);
            },
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Skip',
                  style: GoogleFonts.poppins(
                    fontSize: 16.0, // text-base
                    fontWeight: FontWeight.w500, // font-medium
                    color: AppColors.accent, // text-accent (yellow)
                  ),
                ),
                const SizedBox(width: 4.0),
                Icon(
                  Icons.fast_forward,
                  color: AppColors.accent,
                  size: 16.0,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Onboarding content card widget
/// Purple card with icon, heading, and page indicators
/// Attached to left and right edges, positioned in middle section
class _OnboardingContent extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity, // Attached to left and right
      decoration: BoxDecoration(
        color: AppColors.primaryOnboarding, // #A996FF
        borderRadius: BorderRadius.circular(24.0), // rounded-DEFAULT
      ),
      padding: const EdgeInsets.all(32.0), // p-8
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Running icon - centered at top
          Icon(
            Icons.directions_run_rounded,
            color: AppColors.accent, // Yellow
            size: 48.0, // text-4xl (36px in Tailwind, but image shows larger)
          ),
          
          // Heading text
          Padding(
            padding: const EdgeInsets.only(top: 16.0), // mt-4
            child: Text(
              'Start Your Journey Towards A More Active Lifestyle',
              style: GoogleFonts.poppins(
                fontSize: 26.0, // text-[26px]
                fontWeight: FontWeight.w700, // font-bold
                color: Colors.white,
                height: 1.2, // leading-tight
              ),
              textAlign: TextAlign.center,
            ),
          ),
          
          // Page indicators - using circles (first white/active, others white/50)
          Padding(
            padding: const EdgeInsets.only(top: 24.0), // mt-6
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Active indicator (white circle)
                Container(
                  width: 8.0, // w-2
                  height: 8.0, // h-2
                  decoration: const BoxDecoration(
                    color: Colors.white, // bg-white
                    shape: BoxShape.circle,
                  ),
                ),
                
                // Inactive indicators (white/50 circles)
                ...List.generate(2, (index) => Padding(
                  padding: const EdgeInsets.only(left: 8.0), // space-x-2
                  child: Container(
                    width: 8.0, // w-2
                    height: 8.0, // h-2
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.5), // bg-white/50
                      shape: BoxShape.circle,
                    ),
                  ),
                )),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Next button widget
/// Positioned below the content card
class _NextButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 24.0), // mt-6
      child: Center(
        child: GestureDetector(
          onTap: () {
            Navigator.pushNamed(context, '/nutrition-tips');
          },
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 64.0, // px-16
              vertical: 16.0, // py-4
            ),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.4), // bg-black/40
              borderRadius: BorderRadius.circular(9999.0), // rounded-full
              border: Border.all(
                color: Colors.white.withOpacity(0.3), // border-white/30
                width: 1.0,
              ),
            ),
            child: Text(
              'Next',
              style: GoogleFonts.poppins(
                fontSize: 18.0, // text-lg
                fontWeight: FontWeight.w500, // font-medium
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
