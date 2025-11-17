import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';

/// Set Password screen for forgot password flow
/// 
/// Features:
/// - 390px max width container (matching other pages)
/// - Dark background (#212121)
/// - Header with back button and "Set Password" title in yellow
/// - Description text
/// - Purple section with Password and Confirm Password input fields
/// - Reset Password button at bottom
/// - Single page layout without scrolling
class SetPasswordScreen extends StatefulWidget {
  const SetPasswordScreen({super.key});

  @override
  State<SetPasswordScreen> createState() => _SetPasswordScreenState();
}

class _SetPasswordScreenState extends State<SetPasswordScreen> {
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _togglePasswordVisibility() {
    setState(() {
      _obscurePassword = !_obscurePassword;
    });
  }

  void _toggleConfirmPasswordVisibility() {
    setState(() {
      _obscureConfirmPassword = !_obscureConfirmPassword;
    });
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
          decoration: const BoxDecoration(
            color: AppColors.backgroundDarkLogin, // bg-[#212121]
          ),
          child: Column(
            children: [
              // Header section
              _HeaderSection(),
              
              // Form section (purple background)
              Flexible(
                child: _FormSection(
                  passwordController: _passwordController,
                  confirmPasswordController: _confirmPasswordController,
                  obscurePassword: _obscurePassword,
                  obscureConfirmPassword: _obscureConfirmPassword,
                  onPasswordToggle: _togglePasswordVisibility,
                  onConfirmPasswordToggle: _toggleConfirmPasswordVisibility,
                ),
              ),
              
              // Bottom section with Reset Password button
              Flexible(
                child: _BottomSection(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Header section with back button and title
class _HeaderSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
        decoration: const BoxDecoration(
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
                        // Navigate back to forgot password page
                        Navigator.pop(context);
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
                            color: AppColors.accent, // text-accent-yellow
                          ),
                        ),
                      ),
                    ),
                  ),
                  
                  // Title (centered) - more visible
                  Center(
                    child: Text(
                      'Set Password',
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
            
            // Description text
            Padding(
              padding: const EdgeInsets.only(top: 24.0, bottom: 24.0), // mt-6 mb-6
              child: Text(
                'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
                style: GoogleFonts.poppins(
                  fontSize: 14.0, // text-sm
                  color: AppColors.dimTextDark, // text-dim-text (#BDBDBD)
                  height: 1.5,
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

/// Form section with purple background
class _FormSection extends StatelessWidget {
  final TextEditingController passwordController;
  final TextEditingController confirmPasswordController;
  final bool obscurePassword;
  final bool obscureConfirmPassword;
  final VoidCallback onPasswordToggle;
  final VoidCallback onConfirmPasswordToggle;

  const _FormSection({
    required this.passwordController,
    required this.confirmPasswordController,
    required this.obscurePassword,
    required this.obscureConfirmPassword,
    required this.onPasswordToggle,
    required this.onConfirmPasswordToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: AppColors.primaryLogin, // bg-primary (#947BFF)
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24.0), // rounded-t-3xl
          topRight: Radius.circular(24.0),
        ),
      ),
      padding: const EdgeInsets.fromLTRB(24.0, 24.0, 24.0, 24.0), // Reduced padding for single page
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Password input field
          _PasswordInputField(
            label: 'Password',
            controller: passwordController,
            placeholder: '*************',
            obscureText: obscurePassword,
            onToggle: onPasswordToggle,
          ),
          
          const SizedBox(height: 16.0), // Reduced spacing for single page
          
          // Confirm Password input field
          _PasswordInputField(
            label: 'Confirm Password',
            controller: confirmPasswordController,
            placeholder: '*************',
            obscureText: obscureConfirmPassword,
            onToggle: onConfirmPasswordToggle,
          ),
        ],
      ),
    );
  }
}

/// Password input field widget
class _PasswordInputField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final String placeholder;
  final bool obscureText;
  final VoidCallback onToggle;

  const _PasswordInputField({
    required this.label,
    required this.controller,
    required this.placeholder,
    required this.obscureText,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Label
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 16.0, // text-base
            fontWeight: FontWeight.w500, // font-medium
            color: AppColors.brightText, // text-bright-text (#FFFFFF)
          ),
        ),
        
        const SizedBox(height: 8.0), // mt-2
        
        // Input field
        TextField(
          controller: controller,
          keyboardType: TextInputType.visiblePassword,
          obscureText: obscureText,
          style: GoogleFonts.poppins(
            fontSize: 16.0,
            color: AppColors.formFieldText, // text-form-field-text (#212121)
          ),
          decoration: InputDecoration(
            hintText: placeholder,
            hintStyle: GoogleFonts.poppins(
              fontSize: 16.0,
              color: AppColors.formFieldPlaceholder, // placeholder-form-placeholder (#616161)
            ),
            filled: true,
            fillColor: AppColors.formFieldBg, // bg-form-field-bg (#FFFFFF)
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.0), // rounded-xl
              borderSide: BorderSide.none, // border-0
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.0),
              borderSide: const BorderSide(
                color: AppColors.focusBlue, // focus:ring-blue-500
                width: 2.0,
              ),
            ),
            contentPadding: const EdgeInsets.all(16.0), // p-4
            suffixIcon: IconButton(
              icon: Icon(
                obscureText ? Icons.visibility_off : Icons.visibility,
                color: AppColors.formFieldPlaceholder,
                size: 20.0,
              ),
              onPressed: onToggle,
            ),
          ),
        ),
      ],
    );
  }
}

/// Bottom section with Reset Password button
class _BottomSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: AppColors.backgroundDarkLogin, // bg-[#212121]
      ),
      padding: const EdgeInsets.fromLTRB(24.0, 24.0, 24.0, 24.0), // Reduced padding for single page
      child: Align(
        alignment: Alignment.bottomCenter,
        child: SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {
              // Handle reset password
              // You can add validation and API call here
            },
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16.0), // py-4
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(9999.0), // rounded-full
                side: const BorderSide(
                  color: AppColors.buttonBorderDark, // border-button-border (#616161)
                ),
              ),
              backgroundColor: AppColors.buttonDark, // bg-button-bg (#333333)
              elevation: 0,
            ),
            child: Text(
              'Reset Password',
              style: GoogleFonts.poppins(
                fontSize: 18.0, // text-lg
                fontWeight: FontWeight.w500, // font-medium
                color: AppColors.brightText, // text-bright-text (#FFFFFF)
              ),
            ),
          ),
        ),
      ),
    );
  }
}

