import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';
import '../utils/auth_helper.dart';

/// Forgot Password screen matching page8.html design
/// 
/// Features:
/// - 390px max width container (matching other pages)
/// - Dark background (#212121)
/// - Header with back button and "Forgotten Password" title in yellow
/// - "Forgot Password?" heading with description
/// - Purple section with email input field
/// - Continue button at bottom
/// - Fully responsive with scrollable content
class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final TextEditingController _emailController = TextEditingController();
  String? _emailError;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _handleContinue(BuildContext context) {
    setState(() {
      _emailError = null;
    });

    final email = _emailController.text.trim();

    // Validate email
    if (email.isEmpty) {
      setState(() {
        _emailError = 'Email is required';
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter your email address'),
          backgroundColor: Colors.red,
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }

    if (!AuthHelper.isValidEmail(email)) {
      setState(() {
        _emailError = 'Please enter a valid email';
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a valid email address'),
          backgroundColor: Colors.red,
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }

    // Valid email - navigate to set password screen
    Navigator.pushNamed(context, '/set-password');
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final maxWidth = 390.0;
    final screenWidth = size.width < maxWidth ? size.width : maxWidth;

    return Scaffold(
      backgroundColor: AppColors.backgroundDarkLogin, // bg-[#212121]
      body: Center(
        child: Container(
          width: screenWidth,
          height: size.height < 844 ? size.height : 844.0,
          constraints: BoxConstraints(maxWidth: maxWidth, maxHeight: 844.0),
          decoration: BoxDecoration(
            color: AppColors.backgroundDarkLogin, // bg-[#212121]
          ),
          child: Column(
            children: [
              // Header and content section
              _HeaderSection(emailController: _emailController),
              
              // Email input section (purple background)
              Flexible(
                child: _EmailSection(
                  emailController: _emailController,
                  emailError: _emailError,
                ),
              ),
              
              // Bottom section with Continue button
              Flexible(
                child: _BottomSection(
                  onContinue: () => _handleContinue(context),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Header section with back button, title, heading, and description
class _HeaderSection extends StatelessWidget {
  final TextEditingController emailController;

  const _HeaderSection({required this.emailController});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0), // Adjusted padding
        decoration: BoxDecoration(
          color: AppColors.backgroundDarkLogin, // bg-[#212121]
        ),
        child: Column(
          children: [
            // Back button and title row
            SizedBox(
              height: 56.0, // Fixed height for consistent header
              child: Stack(
                children: [
                  // Back button with "<" text - positioned at top left
                  Positioned(
                    left: 0,
                    top: 0,
                    child: InkWell(
                      onTap: () {
                        // Navigate back to login page
                        Navigator.pushReplacementNamed(context, '/login');
                      },
                      borderRadius: BorderRadius.circular(28.0),
                      child: Container(
                        width: 48.0,
                        height: 48.0,
                        alignment: Alignment.center,
                        child: Text(
                          '<',
                          style: GoogleFonts.poppins(
                            fontSize: 28.0,
                            fontWeight: FontWeight.w700,
                            color: AppColors.brightText, // text-bright-text
                          ),
                        ),
                      ),
                    ),
                  ),
                  
                  // Title (centered) - more visible
                  Center(
                    child: Text(
                      'Forgotten Password',
                      style: GoogleFonts.poppins(
                        fontSize: 22.0, // Slightly larger for better visibility
                        fontWeight: FontWeight.w800, // Heavier weight
                        color: AppColors.accent, // text-accent-yellow
                        letterSpacing: 0.5,
                        shadows: [
                          Shadow(
                            color: Colors.black.withOpacity(0.6),
                            blurRadius: 6.0,
                            offset: const Offset(0, 2),
                          ),
                          Shadow(
                            color: Colors.black.withOpacity(0.4),
                            blurRadius: 3.0,
                            offset: const Offset(0, 1),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 8.0), // Small spacing before content
            
            // Heading and description
            Padding(
              padding: const EdgeInsets.only(top: 16.0, bottom: 24.0), // Reduced padding for single page
              child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // "Forgot Password?" heading
                Text(
                  'Forgot Password?',
                  style: GoogleFonts.poppins(
                    fontSize: 22.0, // Slightly reduced for single page
                    fontWeight: FontWeight.w700, // font-bold
                    color: AppColors.brightText, // text-bright-text
                  ),
                ),
                
                const SizedBox(height: 8.0), // mt-2
                
                // Description text
                Text(
                  'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod.',
                  style: GoogleFonts.poppins(
                    fontSize: 13.0, // Slightly reduced
                    color: AppColors.dimTextDark, // text-dim-text (#BDBDBD)
                    height: 1.5,
                  ),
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

/// Email input section with purple background
class _EmailSection extends StatelessWidget {
  final TextEditingController emailController;
  final String? emailError;

  const _EmailSection({required this.emailController, this.emailError});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.purpleAccent, // bg-primary (#947BFF)
      ),
      padding: const EdgeInsets.fromLTRB(24.0, 24.0, 24.0, 24.0), // Reduced padding for single page
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Label
          Text(
            'Enter your email address',
            style: GoogleFonts.poppins(
              fontSize: 16.0, // text-base
              fontWeight: FontWeight.w500, // font-medium
              color: AppColors.brightText, // text-bright-text
            ),
          ),
          
          const SizedBox(height: 8.0), // mt-2
          
          // Email input field
          TextField(
            controller: emailController,
            keyboardType: TextInputType.emailAddress,
            style: GoogleFonts.poppins(
              fontSize: 16.0, // text-base
              color: AppColors.formFieldText, // text-form-text (#212121)
            ),
            decoration: InputDecoration(
              hintText: 'example@example.com',
              hintStyle: GoogleFonts.poppins(
                fontSize: 16.0, // text-base
                color: AppColors.formFieldPlaceholder, // placeholder-form-placeholder (#616161)
              ),
              filled: true,
              fillColor: AppColors.formFieldBg, // bg-form-bg (#FFFFFF)
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.0), // rounded-xl-custom (12px)
                borderSide: emailError != null
                    ? const BorderSide(color: Colors.red, width: 2.0)
                    : BorderSide.none,
              ),
              contentPadding: const EdgeInsets.all(16.0), // p-4
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.0),
                borderSide: BorderSide(
                  color: emailError != null ? Colors.red : AppColors.focusBlue, // focus-blue (#007BFF)
                  width: 2.0, // outline: 2px solid
                ),
              ),
              errorText: emailError,
              errorStyle: GoogleFonts.poppins(
                fontSize: 12.0,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Bottom section with Continue button
class _BottomSection extends StatelessWidget {
  final VoidCallback onContinue;

  const _BottomSection({required this.onContinue});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.backgroundDarkLogin, // bg-[#212121]
      ),
      padding: const EdgeInsets.fromLTRB(24.0, 24.0, 24.0, 24.0), // Reduced padding for single page
      child: Align(
        alignment: Alignment.bottomCenter,
        child: SizedBox(
          width: double.infinity, // w-full
          child: ElevatedButton(
          onPressed: () {
            onContinue();
          },
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 16.0), // py-4
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(9999.0), // rounded-full
              side: BorderSide(
                color: AppColors.buttonBorderDark, // border-button-border (#616161)
              ),
            ),
            backgroundColor: AppColors.buttonDark, // bg-button-bg (#333333)
            elevation: 0,
          ),
          child: Text(
            'Continue',
            style: GoogleFonts.poppins(
              fontSize: 18.0, // text-lg
              fontWeight: FontWeight.w500, // font-medium
              color: AppColors.brightText, // text-bright-text
            ),
          ),
        ),
      ),
      ),
    );
  }
}

