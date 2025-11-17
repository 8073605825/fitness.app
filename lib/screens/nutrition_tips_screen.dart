import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';
import '../widgets/nutrition_icon.dart';
import '../widgets/navigation_arrows.dart';

/// Nutrition tips onboarding screen matching page4.html design
/// 
/// Features:
/// - Full-screen background image (woman with salad)
/// - Skip button at top right
/// - Centered purple card attached to left/right
/// - Nutrition icon (plate with checkmark)
/// - Heading text (white)
/// - Page indicators (dots - middle one active)
/// - Next button with glassmorphism effect
/// - Only left arrow for back navigation
/// - Max width: 390px (matching page4.html)
/// - Fully responsive
class NutritionTipsScreen extends StatelessWidget {
  const NutritionTipsScreen({super.key});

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
                      // Skip button at top
                      _SkipButton(),
                      
                      // Spacer to push content to middle section
                      const Spacer(flex: 2),
                      
                      // Content card (centered in middle section, attached to left/right)
                      _NutritionContent(),
                      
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
      'https://lh3.googleusercontent.com/aida-public/AB6AXuAuoXg2wvT6IDaqaDdePrmewojRHuO7xC6eb40QDVWWPwWL0_hXHmqvsWYgpHBeScrXrKTO0zxXqy0BbjISGNXCC4mQxkv3BPHwouVu5fI79KZVsli92eyfd5ImmTbRCMyQcd4OmsG1PyAF6VcPRyqCd-ItVss7AFUB4xcN_vFMAuKkl99gGYUNVA9f9n5WlWpJliQr0PjdoR3_8TQIihbDCG6zfUY4brq-MJhRvnMlMNvNeuxKESSovQtTpSMX-LK_V1OG0BRn3Qo';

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
                    color: AppColors.accent, // accent-yellow (#F9ED32)
                  ),
                ),
                const SizedBox(width: 6.0), // gap-1.5
                Icon(
                  Icons.play_arrow,
                  color: AppColors.accent,
                  size: 12.0, // text-xs
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Nutrition content card widget
/// Purple card with icon, heading, and page indicators
/// Attached to left and right edges, positioned in middle section
class _NutritionContent extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity, // Attached to left and right
      decoration: BoxDecoration(
        color: AppColors.primaryOnboarding, // #A996FF
        borderRadius: BorderRadius.circular(24.0), // rounded-3xl (1.5rem)
      ),
      padding: const EdgeInsets.all(32.0), // p-8
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Nutrition icon - centered at top
          const NutritionIcon(size: 36.0),
          
          // Heading text
          Padding(
            padding: const EdgeInsets.only(top: 16.0), // mt-4
            child: Text(
              'Find Nutrition Tips That Fit Your Lifestyle',
              style: GoogleFonts.poppins(
                fontSize: 26.0, // text-[26px]
                fontWeight: FontWeight.w700, // font-bold
                color: Colors.white,
                height: 1.2, // leading-tight
              ),
              textAlign: TextAlign.center,
            ),
          ),
          
          // Page indicators - using dots (middle one active)
          Padding(
            padding: const EdgeInsets.only(top: 24.0), // mt-6
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Inactive indicator (white/50 opacity)
                Container(
                  width: 8.0, // w-2
                  height: 8.0, // h-2
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.5), // bg-white opacity-50
                    shape: BoxShape.circle,
                  ),
                ),
                
                // Active indicator (white)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0), // gap-2
                  child: Container(
                    width: 8.0,
                    height: 8.0,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
                
                // Inactive indicator (white/50 opacity)
                Container(
                  width: 8.0,
                  height: 8.0,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.5), // bg-white opacity-50
                    shape: BoxShape.circle,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Next button widget with glassmorphism effect
/// Positioned below the content card
class _NextButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 24.0), // mt-6
      child: Center(
          child: GestureDetector(
          onTap: () {
            Navigator.pushNamed(context, '/community');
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
