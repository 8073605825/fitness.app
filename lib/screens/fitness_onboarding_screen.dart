import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';

/// Fitness Onboarding screen matching page9.html design
/// 
/// Features:
/// - Full-screen layout split into two sections
/// - Top section (60%): Image with gradient overlay and yellow heading
/// - Bottom section (40%): Purple text section and Next button
/// - Dark mode support
/// - Responsive design
class FitnessOnboardingScreen extends StatelessWidget {
  const FitnessOnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDarkMode
          ? AppColors.backgroundDarkFitness
          : AppColors.backgroundLightFitness,
      body: SafeArea(
        child: Column(
          children: [
            // Top section (60% height) - Image with gradient and heading
            Expanded(
              flex: 60, // 60% of available height
              child: _TopSection(isDarkMode: isDarkMode),
            ),

            // Bottom section (40% height) - Purple text and button
            Expanded(
              flex: 40, // 40% of available height
              child: _BottomSection(isDarkMode: isDarkMode),
            ),
          ],
        ),
      ),
    );
  }
}

/// Top section with image, gradient overlay, and heading
class _TopSection extends StatelessWidget {
  final bool isDarkMode;

  const _TopSection({required this.isDarkMode});

  // Image URL from page9.html
  static const String imageUrl =
      'https://lh3.googleusercontent.com/aida-public/AB6AXuBxGLUkHCpxkFMNGKHoZc0vvfa4ZhnNLcuMOcAhN9fk7inuc_VuxO1qPW5yh2-U8j8S4TQqM5a-YgVPvWbn9LhTthy_9jf4QDa3fzSTMMVrOHQvdG5XeSAzNWEl1X0MwZNm0_HhTj9gjDEuhMN7rK2D5oAta_Y7nuoc-6SUysl1AmhUKL4rW3vtsNXYUHSdCsfppXLCpFjRcGE-fkhjjtUy4_7bj_Vyu-3-ALOnm3kKKPeIb_7WmoP8fw5EX9hEnV3SFZXgLKvnOGs';

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Background image
        Positioned.fill(
          child: Image.network(
            imageUrl,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              // Fallback to solid color if image fails to load
              return Container(
                color: isDarkMode
                    ? AppColors.backgroundDarkFitness
                    : AppColors.backgroundLightFitness,
              );
            },
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) return child;
              return Container(
                color: isDarkMode
                    ? AppColors.backgroundDarkFitness
                    : AppColors.backgroundLightFitness,
                child: const Center(
                  child: CircularProgressIndicator(color: Colors.white),
                ),
              );
            },
          ),
        ),

        // Gradient overlay (from transparent to black/80 at bottom)
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          child: Container(
            height: 192.0, // h-48 = 192px
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [
                  Colors.black.withOpacity(0.8), // from-black/80
                  Colors.transparent, // to-transparent
                ],
              ),
            ),
          ),
        ),

        // Heading text at bottom
        Positioned(
          left: 0,
          right: 0,
          bottom: 20.0, // pb-5 = 20px
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0), // px-6 = 24px
            child: Text(
              'Consistency Is The Key To Progress. Don\'t Give Up!',
              style: GoogleFonts.inter(
                fontSize: 28.0, // text-28pt = 28px
                fontWeight: FontWeight.w700, // font-bold
                color: AppColors.accentYellowFitness, // text-accent-yellow
                height: 1.2, // line-height: 1.2em
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ],
    );
  }
}

/// Bottom section with purple text area and Next button
class _BottomSection extends StatelessWidget {
  final bool isDarkMode;

  const _BottomSection({required this.isDarkMode});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Purple section with text
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(
            horizontal: 24.0, // px-6 = 24px
            vertical: 32.0, // py-8 = 32px
          ),
          decoration: const BoxDecoration(
            color: AppColors.primaryFitness, // bg-primary (#6A3DE8)
          ),
          child: Text(
            'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
            style: GoogleFonts.inter(
              fontSize: 14.0, // text-14pt = 14px
              fontWeight: FontWeight.w400,
              color: Colors.white, // text-white
              height: 1.4, // line-height: 1.4em
            ),
            textAlign: TextAlign.center,
          ),
        ),

        // Button section
        Expanded(
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(
              horizontal: 24.0, // px-6 = 24px
              vertical: 40.0, // py-10 = 40px
            ),
            decoration: BoxDecoration(
              color: isDarkMode
                  ? AppColors.backgroundDarkFitness
                  : AppColors.backgroundLightFitness,
            ),
            child: Center(
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    // Navigate to gender selection screen
                    Navigator.pushNamed(context, '/gender-selection');
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      vertical: 16.0, // py-4 = 16px
                      horizontal: 32.0, // px-8 = 32px
                    ),
                    backgroundColor: isDarkMode
                        ? AppColors.buttonDarkFitness // bg-button-dark
                        : const Color(0xFFE5E7EB), // bg-gray-200
                    side: BorderSide(
                      color: isDarkMode
                          ? AppColors.buttonBorderDarkFitness // border-button-border-dark
                          : const Color(0xFFD1D5DB), // border-gray-300
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30.0), // rounded-30px
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    'Next',
                    style: GoogleFonts.inter(
                      fontSize: 16.0, // text-16pt = 16px
                      fontWeight: FontWeight.w600, // font-semibold
                      color: isDarkMode
                          ? AppColors.textDarkFitness // text-text-dark
                          : AppColors.textLightFitness, // text-text-light
                      height: 1.5, // line-height: 1.5
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

