import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';
import '../widgets/large_fb_logo.dart';
import '../widgets/navigation_arrows.dart';

/// Welcome screen matching page2.html design
/// 
/// Features:
/// - Full-screen background image with overlay
/// - Header with back button and login options (Google, Facebook, Apple)
/// - Centered welcome content with large FB logo
/// - "Welcome to" and "FITBODY" text
/// - Fully responsive
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      body: Stack(
        children: [
          // Background image
          _BackgroundImage(),
          
          // Dark overlay (bg-black/50 = 50% opacity)
          Container(
            color: Colors.black.withOpacity(0.5),
          ),
          
          // Header with back button
          _WelcomeHeader(),
          
          // Main content
          _WelcomeContent(),
          
          // Bottom navigation arrows - both left and right
          NavigationArrows(
            showLeftArrow: true,
            showRightArrow: true, // Added back right arrow to go to next page
            onBack: () {
              if (Navigator.canPop(context)) {
                Navigator.pop(context);
              }
            },
            onNext: () {
              Navigator.pushNamed(context, '/onboarding');
            },
          ),
        ],
      ),
    );
  }
}

/// Background image widget
class _BackgroundImage extends StatelessWidget {
  // Network image URL from page2.html
  static const String imageUrl =
      'https://lh3.googleusercontent.com/aida-public/AB6AXuCyFfQnrwJrfJqV_RcQIJs83Z0BRge2OxJVA-znDansAMLV5BxmOfYFgdbnuo2pGeATi6xveihXBjNRdrTqYPfQwyGoAHWXjyYBlv8IntIT_n3K6EAA97-c_fuYJV5yYoER1XQGYniKBMNp_R6f6rYefgx_iR3iPEbz69dlFH4audFvvsAGB1SE7q8lnQqK_YGtWvEbSryZWESRmU4Hajy9GHbVUt_hTAuBmUEEo2Yhz2YnV_LgRpJeFYUxlLqGiOwtsa9O6csGqA';

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: Image.network(
        imageUrl,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          // Fallback to solid color if image fails to load
          return Container(color: AppColors.backgroundDark);
        },
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return Container(
            color: AppColors.backgroundDark,
            child: const Center(
              child: CircularProgressIndicator(color: Colors.white),
            ),
          );
        },
      ),
    );
  }
}

/// Header widget with back button only
class _WelcomeHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Align(
          alignment: Alignment.topLeft,
          child: IconButton(
            icon: const Icon(
              Icons.arrow_back,
              color: Colors.white,
              size: 24.0,
            ),
            onPressed: () {
              if (Navigator.canPop(context)) {
                Navigator.pop(context);
              }
            },
          ),
        ),
      ),
    );
  }
}

/// Welcome content widget
/// Contains "Welcome to", FB logo, and FITBODY text
class _WelcomeContent extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    
    // Responsive font sizes
    final welcomeTextSize = size.width < 768 ? 16.0 : 18.0;
    final fbLogoSize = size.width < 768 ? 100.0 : 120.0;
    final fitbodyTextSize = size.width < 768 ? 40.0 : 48.0; // text-5xl

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Container with negative margin-top: -8rem (128px)
            Transform.translate(
              offset: const Offset(0, -128.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // "Welcome to" text
                  Padding(
                    padding: const EdgeInsets.only(bottom: 24.0),
                    child: Text(
                      'Welcome to',
                      style: GoogleFonts.poppins(
                        fontSize: welcomeTextSize,
                        fontWeight: FontWeight.w500, // font-medium
                        color: Colors.white,
                        letterSpacing: 0,
                        height: 1.0,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  
                  // FB Logo with running person
                  Padding(
                    padding: const EdgeInsets.only(bottom: 16.0), // mb-4
                    child: LargeFBLogo(fontSize: fbLogoSize),
                  ),
                  
                  // FITBODY text
                  Text(
                    'FITBODY',
                    style: GoogleFonts.poppins(
                      fontSize: fitbodyTextSize,
                      fontWeight: FontWeight.w800, // font-extrabold
                      color: AppColors.neonLime, // #DFFF6B
                      letterSpacing: 0.12, // tracking-widest equivalent
                      height: 1.0,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

