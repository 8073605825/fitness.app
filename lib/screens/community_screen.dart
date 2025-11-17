import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:ui'; // For BackdropFilter
import '../constants/app_colors.dart';
import '../widgets/community_icon.dart';
import '../widgets/navigation_arrows.dart';

/// Community onboarding screen matching page5.html design
/// Updated to match page4.html width/height and layout structure
/// 
/// Features:
/// - Full-screen background image (man with dumbbell)
/// - Skip button at top right
/// - Content positioned in middle (matching page4.html layout)
/// - Centered purple card attached to left/right
/// - Community icon (yellow, 48px)
/// - Heading text with line break (white, text-2xl)
/// - Page indicators (3 dots - third one active, matching page4 style)
/// - Get Started button with glassmorphism effect (not full width, matching page4)
/// - Only left arrow for back navigation
/// - Max width: 390px (matching page4.html)
/// - Max height: 844px (matching page4.html)
/// - Fully responsive
class CommunityScreen extends StatelessWidget {
  const CommunityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final maxWidth = 390.0; // Changed to match page4.html max-width: 390px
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
              
              // Main content - positioned in middle (matching page4.html structure)
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Column(
                    children: [
                      // Skip button at top
                      _SkipButton(),
                      
                      // Spacer to push content to middle section (matching page4)
                      const Spacer(flex: 2),
                      
                      // Content card (centered in middle section, attached to left/right)
                      _CommunityContent(),
                      
                      // Get Started button
                      _GetStartedButton(),
                      
                      // Bottom spacing before navigation arrows (matching page4)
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
      'https://lh3.googleusercontent.com/aida-public/AB6AXuAwD4ReownpwG26WLjJfIpWUlUywQtpmrG1VNkEfJwFhMb7dSjleq51vOb-6MpQIGWsLDG_FboLl1W4zEkwaiXIxkFbsL7_nTNDUdVylLo27mzz2rlpCzg1Oj2NkHdy4GlIH7rvWhKSZXQeMPZJJ4s8BHQW3bDA3c92-QHSX4cMUxyw806DZzgY7h5Md8q73Ug9mFtyekGRfnAQaLI9DOg93kTy8vj_NsDDfV1Rq2d5KwFFTFMUUsNfVGEoDGDVTCrERVuUb1hXoQ';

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
/// Positioned in top-right corner (matching page4.html)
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

/// Community content card widget
/// Purple card with icon, heading, and page indicators
/// Attached to left and right edges, positioned in middle section (matching page4.html)
class _CommunityContent extends StatelessWidget {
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
          // Community icon - centered at top (mb-4)
          Padding(
            padding: const EdgeInsets.only(bottom: 16.0), // mb-4
            child: const CommunityIcon(size: 48.0), // 48px
          ),
          
          // Heading text with line break
          Text(
            'A Community For You,\nChallenge Yourself',
            style: GoogleFonts.poppins(
              fontSize: 24.0, // text-2xl
              fontWeight: FontWeight.w700, // font-bold
              color: Colors.white,
              height: 1.2, // leading-tight
            ),
            textAlign: TextAlign.center,
          ),
          
          // Page indicators - three dots (third one active, matching page4 style)
          Padding(
            padding: const EdgeInsets.only(top: 24.0), // mt-6
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // First dot (inactive, white/50)
                Container(
                  width: 8.0, // w-2
                  height: 8.0, // h-2
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.5), // bg-white opacity-50
                    shape: BoxShape.circle,
                  ),
                ),
                
                // Second dot (inactive, white/50)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0), // gap-2
                  child: Container(
                    width: 8.0,
                    height: 8.0,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.5), // bg-white opacity-50
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
                
                // Third dot (active, white)
                Container(
                  width: 8.0,
                  height: 8.0,
                  decoration: const BoxDecoration(
                    color: Colors.white, // bg-white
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

/// Get Started button widget with glassmorphism effect
/// Positioned below the content card (matching page4.html style - not full width)
class _GetStartedButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 24.0), // mt-6
      child: Center(
        child: GestureDetector(
          onTap: () {
            Navigator.pushNamed(context, '/login');
          },
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 64.0, // px-16 (matching page4 button style)
              vertical: 16.0, // py-4
            ),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.4), // bg-black/40 (matching page4)
              borderRadius: BorderRadius.circular(9999.0), // rounded-full
              border: Border.all(
                color: Colors.white.withOpacity(0.3), // border-white/30 (matching page4)
                width: 1.0,
              ),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(9999.0),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0), // backdrop-filter: blur(10px)
                child: Text(
                  'Get Started',
                  style: GoogleFonts.poppins(
                    fontSize: 18.0, // text-lg
                    fontWeight: FontWeight.w500, // font-medium
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

