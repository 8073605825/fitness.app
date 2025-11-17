import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';
import '../utils/auth_helper.dart';

/// Signup screen matching page7.html design
/// 
/// Features:
/// - 390px max width container (matching other pages)
/// - Header with back button and "Create Account" title
/// - "Let's Start!" heading
/// - Form section with purple background:
///   - Full name input
///   - Email or Mobile Number input
///   - Password input
///   - Confirm Password input
/// - Bottom section with:
///   - Terms and Privacy Policy text
///   - Sign Up button (full width)
///   - Social login buttons (Google, Facebook, Fingerprint)
///   - Log In link
/// - Dark mode support
/// - Fully responsive with scrollable content
class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  String? _fullNameError;
  String? _emailError;
  String? _passwordError;
  String? _confirmPasswordError;

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _handleSignUp(BuildContext context) {
    setState(() {
      _fullNameError = null;
      _emailError = null;
      _passwordError = null;
      _confirmPasswordError = null;
    });

    final fullName = _fullNameController.text.trim();
    final email = _emailController.text.trim();
    final password = _passwordController.text;
    final confirmPassword = _confirmPasswordController.text;

    // Validate fields
    bool isValid = true;

    if (fullName.isEmpty) {
      setState(() {
        _fullNameError = 'Full name is required';
      });
      isValid = false;
    } else if (!AuthHelper.isValidFullName(fullName)) {
      setState(() {
        _fullNameError = 'Full name must be at least 2 characters';
      });
      isValid = false;
    }

    if (email.isEmpty) {
      setState(() {
        _emailError = 'Email is required';
      });
      isValid = false;
    } else if (!AuthHelper.isValidEmail(email)) {
      setState(() {
        _emailError = 'Please enter a valid email';
      });
      isValid = false;
    }

    if (password.isEmpty) {
      setState(() {
        _passwordError = 'Password is required';
      });
      isValid = false;
    } else if (!AuthHelper.isValidPassword(password)) {
      setState(() {
        _passwordError = 'Password must be at least 6 characters';
      });
      isValid = false;
    }

    if (confirmPassword.isEmpty) {
      setState(() {
        _confirmPasswordError = 'Please confirm your password';
      });
      isValid = false;
    } else if (!AuthHelper.passwordsMatch(password, confirmPassword)) {
      setState(() {
        _confirmPasswordError = 'Passwords do not match';
      });
      isValid = false;
    }

    if (!isValid) {
      // Show snackbar warning
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill in all required fields correctly'),
          backgroundColor: Colors.red,
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }

    // Success - show message and navigate
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Account created successfully!'),
        backgroundColor: Colors.green,
        duration: Duration(seconds: 2),
      ),
    );

    // Navigate to login page after a short delay
    Future.delayed(const Duration(seconds: 1), () {
      Navigator.pushReplacementNamed(context, '/login');
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final maxWidth = 390.0;
    final screenWidth = size.width < maxWidth ? size.width : maxWidth;

    return Scaffold(
      backgroundColor: isDarkMode ? AppColors.backgroundDarkLogin : AppColors.backgroundLightSignup,
      body: Center(
        child: Container(
          width: screenWidth,
          height: size.height < 844 ? size.height : 844.0,
          constraints: BoxConstraints(maxWidth: maxWidth, maxHeight: 844.0),
          decoration: BoxDecoration(
            color: isDarkMode ? AppColors.backgroundDarkLogin : AppColors.backgroundLightSignup,
          ),
          child: Column(
            children: [
              // Header section
              _HeaderSection(isDarkMode: isDarkMode),
              
              // Content - scrollable to prevent overflow
              Expanded(
                child: SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: size.height - 200, // Approximate header height
                    ),
                    child: IntrinsicHeight(
                      child: Column(
                        children: [
                          // Form section (purple background)
                          _FormSection(
                            fullNameController: _fullNameController,
                            emailController: _emailController,
                            passwordController: _passwordController,
                            confirmPasswordController: _confirmPasswordController,
                            obscurePassword: _obscurePassword,
                            obscureConfirmPassword: _obscureConfirmPassword,
                            fullNameError: _fullNameError,
                            emailError: _emailError,
                            passwordError: _passwordError,
                            confirmPasswordError: _confirmPasswordError,
                            onPasswordToggle: () {
                              setState(() {
                                _obscurePassword = !_obscurePassword;
                              });
                            },
                            onConfirmPasswordToggle: () {
                              setState(() {
                                _obscureConfirmPassword = !_obscureConfirmPassword;
                              });
                            },
                          ),
                          
                          // Bottom section with button and social login
                          _BottomSection(
                            isDarkMode: isDarkMode,
                            onSignUp: () => _handleSignUp(context),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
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
  final bool isDarkMode;

  const _HeaderSection({required this.isDarkMode});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Container(
        padding: const EdgeInsets.fromLTRB(8.0, 8.0, 24.0, 12.0), // Reduced bottom padding
        decoration: BoxDecoration(
          color: isDarkMode ? AppColors.backgroundDarkLogin : AppColors.backgroundLightSignup,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Back button and title row
            SizedBox(
              height: 52.0, // Slightly reduced height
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
                            color: isDarkMode ? AppColors.brightText : AppColors.dimTextLight,
                          ),
                        ),
                      ),
                    ),
                  ),
                  
                  // Title (centered) - more visible
                  Center(
                    child: Text(
                      'Create Account',
                      style: GoogleFonts.poppins(
                        fontSize: 20.0, // Slightly reduced
                        fontWeight: FontWeight.w800, // Heavier weight
                        color: AppColors.accent, // text-yellow-accent
                        letterSpacing: 0.5,
                        shadows: [
                          Shadow(
                            color: Colors.black.withOpacity(0.5),
                            blurRadius: 6.0,
                            offset: const Offset(0, 2),
                          ),
                          Shadow(
                            color: Colors.black.withOpacity(0.3),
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
          
          const SizedBox(height: 8.0), // Reduced spacing
          
          // "Let's Start!" heading
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              "Let's Start!",
              style: GoogleFonts.poppins(
                fontSize: 20.0, // Slightly reduced
                fontWeight: FontWeight.w700, // font-bold
                color: isDarkMode ? AppColors.brightText : AppColors.dimTextLight,
              ),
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
  final TextEditingController fullNameController;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final TextEditingController confirmPasswordController;
  final bool obscurePassword;
  final bool obscureConfirmPassword;
  final String? fullNameError;
  final String? emailError;
  final String? passwordError;
  final String? confirmPasswordError;
  final VoidCallback onPasswordToggle;
  final VoidCallback onConfirmPasswordToggle;

  const _FormSection({
    required this.fullNameController,
    required this.emailController,
    required this.passwordController,
    required this.confirmPasswordController,
    required this.obscurePassword,
    required this.obscureConfirmPassword,
    this.fullNameError,
    this.emailError,
    this.passwordError,
    this.confirmPasswordError,
    required this.onPasswordToggle,
    required this.onConfirmPasswordToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.purpleAccent, // bg-purple-accent
      ),
      padding: const EdgeInsets.fromLTRB(24.0, 16.0, 24.0, 16.0), // Further reduced padding
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Full name input
          _SignupInputField(
            label: 'Full name',
            controller: fullNameController,
            placeholder: 'John Doe',
            keyboardType: TextInputType.name,
            errorText: fullNameError,
          ),
          
          const SizedBox(height: 12.0), // Reduced spacing
          
          // Email or Mobile Number input
          _SignupInputField(
            label: 'Email or Mobile Number',
            controller: emailController,
            placeholder: 'example@example.com',
            keyboardType: TextInputType.emailAddress,
            errorText: emailError,
          ),
          
          const SizedBox(height: 12.0), // Reduced spacing
          
          // Password input
          _SignupPasswordField(
            label: 'Password',
            controller: passwordController,
            placeholder: '**********',
            obscureText: obscurePassword,
            errorText: passwordError,
            onToggle: onPasswordToggle,
          ),
          
          const SizedBox(height: 12.0), // Reduced spacing
          
          // Confirm Password input
          _SignupPasswordField(
            label: 'Confirm Password',
            controller: confirmPasswordController,
            placeholder: '**********',
            obscureText: obscureConfirmPassword,
            errorText: confirmPasswordError,
            onToggle: onConfirmPasswordToggle,
          ),
        ],
      ),
    );
  }
}

/// Custom input field for signup form (non-password fields)
class _SignupInputField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final String placeholder;
  final TextInputType keyboardType;
  final String? errorText;

  const _SignupInputField({
    required this.label,
    required this.controller,
    required this.placeholder,
    required this.keyboardType,
    this.errorText,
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
            fontSize: 14.0, // Slightly reduced
            fontWeight: FontWeight.w500, // font-medium
            color: AppColors.brightText, // text-bright-text
          ),
        ),
        
        const SizedBox(height: 6.0), // Reduced spacing
        
        // Input field
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          obscureText: false,
          style: GoogleFonts.poppins(
            fontSize: 16.0,
            color: AppColors.formFieldText, // text-form-field-text
          ),
          decoration: InputDecoration(
            hintText: placeholder,
            hintStyle: GoogleFonts.poppins(
              fontSize: 16.0,
              color: AppColors.formFieldPlaceholder, // placeholder:text-form-field-placeholder
            ),
            filled: true,
            fillColor: AppColors.formFieldBg, // form-field-bg
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.0), // rounded-xl
              borderSide: errorText != null
                  ? const BorderSide(color: Colors.red, width: 2.0)
                  : BorderSide.none,
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0), // Reduced vertical padding
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.0),
              borderSide: BorderSide(
                color: errorText != null ? Colors.red : AppColors.focusBlue, // focus:ring-blue-500
                width: 2.0, // focus:ring-2
              ),
            ),
            errorText: errorText,
            errorStyle: GoogleFonts.poppins(
              fontSize: 12.0,
              color: Colors.white,
            ),
          ),
        ),
      ],
    );
  }
}

/// Password input field widget for signup (with visibility toggle)
class _SignupPasswordField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final String placeholder;
  final bool obscureText;
  final String? errorText;
  final VoidCallback onToggle;

  const _SignupPasswordField({
    required this.label,
    required this.controller,
    required this.placeholder,
    required this.obscureText,
    this.errorText,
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
            fontSize: 14.0, // Slightly reduced
            fontWeight: FontWeight.w500, // font-medium
            color: AppColors.brightText, // text-bright-text
          ),
        ),
        
        const SizedBox(height: 6.0), // Reduced spacing
        
        // Input field
        TextField(
          controller: controller,
          keyboardType: TextInputType.visiblePassword,
          obscureText: obscureText,
          style: GoogleFonts.poppins(
            fontSize: 16.0,
            color: AppColors.formFieldText, // text-form-field-text
          ),
          decoration: InputDecoration(
            hintText: placeholder,
            hintStyle: GoogleFonts.poppins(
              fontSize: 16.0,
              color: AppColors.formFieldPlaceholder, // placeholder:text-form-field-placeholder
            ),
            filled: true,
            fillColor: AppColors.formFieldBg, // form-field-bg
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.0), // rounded-xl
              borderSide: errorText != null
                  ? const BorderSide(color: Colors.red, width: 2.0)
                  : BorderSide.none,
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0), // Reduced vertical padding
            suffixIcon: IconButton(
              icon: Icon(
                obscureText ? Icons.visibility_off : Icons.visibility,
                color: AppColors.formFieldPlaceholder,
                size: 20.0,
              ),
              onPressed: onToggle,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.0),
              borderSide: BorderSide(
                color: errorText != null ? Colors.red : AppColors.focusBlue, // focus:ring-blue-500
                width: 2.0, // focus:ring-2
              ),
            ),
            errorText: errorText,
            errorStyle: GoogleFonts.poppins(
              fontSize: 12.0,
              color: Colors.white,
            ),
          ),
        ),
      ],
    );
  }
}

/// Bottom section with button, social login, and links
class _BottomSection extends StatelessWidget {
  final bool isDarkMode;
  final VoidCallback onSignUp;

  const _BottomSection({required this.isDarkMode, required this.onSignUp});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: isDarkMode ? AppColors.backgroundDarkLogin : AppColors.backgroundLightSignup,
      ),
      padding: const EdgeInsets.fromLTRB(24.0, 16.0, 24.0, 12.0), // Further reduced padding
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Terms and Privacy Policy text
          Text.rich(
            TextSpan(
              style: GoogleFonts.poppins(
                fontSize: 10.0, // Further reduced
                color: isDarkMode ? AppColors.dimTextDark : AppColors.dimTextLight,
              ),
              children: [
                const TextSpan(text: 'By continuing, you agree to '),
                TextSpan(
                  text: 'Terms of Use',
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w500, // font-medium
                    color: AppColors.accent, // text-yellow-accent
                  ),
                ),
                const TextSpan(text: ' and '),
                TextSpan(
                  text: 'Privacy Policy.',
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w500, // font-medium
                    color: AppColors.accent, // text-yellow-accent
                  ),
                ),
              ],
            ),
            textAlign: TextAlign.center,
          ),
          
          const SizedBox(height: 12.0), // Reduced spacing
          
          // Sign Up button (full width)
          SizedBox(
            width: double.infinity, // w-full
            child: ElevatedButton(
              onPressed: () {
                onSignUp();
              },
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 12.0), // Further reduced
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(9999.0), // rounded-full
                  side: BorderSide(
                    color: isDarkMode ? AppColors.buttonBorderDark : AppColors.buttonBorderLight,
                  ),
                ),
                backgroundColor: isDarkMode ? AppColors.buttonDark : AppColors.buttonLight,
                elevation: 0,
              ),
              child: Text(
                'Sign Up',
                style: GoogleFonts.poppins(
                  fontSize: 16.0, // Slightly reduced
                  fontWeight: FontWeight.w500, // font-medium
                  color: isDarkMode ? AppColors.brightText : AppColors.formFieldText,
                ),
              ),
            ),
          ),
          
          const SizedBox(height: 12.0), // Reduced spacing
          
          // "or sign up with" text
          Text(
            'or sign up with',
            style: GoogleFonts.poppins(
              fontSize: 12.0, // Slightly reduced
              color: isDarkMode ? AppColors.dimTextDark : AppColors.dimTextLight,
            ),
          ),
          
          const SizedBox(height: 10.0), // Reduced spacing
          
          // Social login buttons
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Google button
              _SocialLoginButtonSignup(
                isGoogle: true,
                onPressed: () {
                  // Handle Google login
                },
              ),
              
              const SizedBox(width: 16.0), // Reduced spacing
              
              // Facebook button
              _SocialLoginButtonSignup(
                isFacebook: true,
                onPressed: () {
                  // Handle Facebook login
                },
              ),
              
              const SizedBox(width: 16.0), // Reduced spacing
              
              // Apple button
              _SocialLoginButtonSignup(
                isApple: true,
                onPressed: () {
                  // Handle Apple login
                },
              ),
            ],
          ),
          
          const SizedBox(height: 12.0), // Reduced spacing
          
          // Log In link
          Padding(
            padding: const EdgeInsets.only(bottom: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Already have an account? ',
                  style: GoogleFonts.poppins(
                    fontSize: 12.0, // Slightly reduced
                    color: isDarkMode ? AppColors.dimTextDark : AppColors.dimTextLight,
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.pushReplacementNamed(context, '/login');
                  },
                  child: Text(
                    'Log In',
                    style: GoogleFonts.poppins(
                      fontSize: 12.0, // Slightly reduced
                      fontWeight: FontWeight.w500, // font-medium
                      color: AppColors.accent, // text-yellow-accent
                    ),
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

/// Social login button widget for signup page
/// Reuses the icon painters from login screen
class _SocialLoginButtonSignup extends StatelessWidget {
  final bool isGoogle;
  final bool isFacebook;
  final bool isApple;
  final VoidCallback onPressed;

  const _SocialLoginButtonSignup({
    this.isGoogle = false,
    this.isFacebook = false,
    this.isApple = false,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: 48.0, // w-12 h-12
        height: 48.0,
        decoration: BoxDecoration(
          color: AppColors.socialButtonBg, // bg-social-button-bg
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 4.0,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Center(
          child: _buildIcon(),
        ),
      ),
    );
  }

  Widget _buildIcon() {
    if (isGoogle) {
      return SizedBox(
        width: 24.0, // h-6 w-6
        height: 24.0,
        child: CustomPaint(
          painter: _GoogleIconPainter(),
        ),
      );
    }
    
    if (isFacebook) {
      return SizedBox(
        width: 24.0,
        height: 24.0,
        child: CustomPaint(
          painter: _FacebookIconPainter(),
        ),
      );
    }
    
    if (isApple) {
      return const Icon(
        Icons.apple,
        color: Color(0xFF4B5563), // #4B5563
        size: 24.0,
      );
    }
    
    return const SizedBox.shrink();
  }
}

// Reuse icon painters from login screen (imported via login_screen.dart)
class _GoogleIconPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;
    
    // Blue arc (270-360 degrees, left side)
    paint.color = const Color(0xFF4285F4);
    final blueArc = Path()
      ..addArc(
        Rect.fromCircle(center: center, radius: radius),
        -1.5708,
        3.1416,
      );
    canvas.drawPath(blueArc, paint);
    
    // Red arc (0-90 degrees, top right)
    paint.color = const Color(0xFFEA4335);
    final redArc = Path()
      ..addArc(
        Rect.fromCircle(center: center, radius: radius),
        0.0,
        1.5708,
      );
    canvas.drawPath(redArc, paint);
    
    // Yellow arc (90-180 degrees, top left)
    paint.color = const Color(0xFFFBBC05);
    final yellowArc = Path()
      ..addArc(
        Rect.fromCircle(center: center, radius: radius),
        1.5708,
        1.5708,
      );
    canvas.drawPath(yellowArc, paint);
    
    // Green arc (180-270 degrees, bottom left)
    paint.color = const Color(0xFF34A853);
    final greenArc = Path()
      ..addArc(
        Rect.fromCircle(center: center, radius: radius),
        3.1416,
        1.5708,
      );
    canvas.drawPath(greenArc, paint);
    
    // Draw inner white circle
    paint.color = Colors.white;
    canvas.drawCircle(center, radius * 0.6, paint);
    
    // Draw the "G" letter shape
    paint.color = const Color(0xFF4285F4);
    final gOpening = Path()
      ..moveTo(center.dx + radius * 0.15, center.dy - radius * 0.4)
      ..lineTo(center.dx + radius * 0.6, center.dy - radius * 0.4)
      ..lineTo(center.dx + radius * 0.6, center.dy - radius * 0.2)
      ..lineTo(center.dx + radius * 0.35, center.dy - radius * 0.2)
      ..lineTo(center.dx + radius * 0.35, center.dy + radius * 0.15)
      ..lineTo(center.dx + radius * 0.55, center.dy + radius * 0.15)
      ..lineTo(center.dx + radius * 0.55, center.dy + radius * 0.35)
      ..lineTo(center.dx + radius * 0.15, center.dy + radius * 0.35)
      ..close();
    canvas.drawPath(gOpening, paint);
    
    // Draw the horizontal bar of the "G"
    paint.color = Colors.white;
    final gBar = Path()
      ..moveTo(center.dx + radius * 0.35, center.dy)
      ..lineTo(center.dx + radius * 0.55, center.dy)
      ..lineTo(center.dx + radius * 0.55, center.dy + radius * 0.15)
      ..lineTo(center.dx + radius * 0.35, center.dy + radius * 0.15)
      ..close();
    canvas.drawPath(gBar, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _FacebookIconPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    final scale = size.width / 24.0;
    
    // Facebook blue background
    paint.color = const Color(0xFF1877F2);
    canvas.drawCircle(
      Offset(size.width / 2, size.height / 2),
      size.width / 2,
      paint,
    );
    
    // White "f" letter
    paint.color = Colors.white;
    final path = Path()
      ..moveTo(14 * scale, 7 * scale)
      ..lineTo(12.5 * scale, 7 * scale)
      ..lineTo(12.5 * scale, 9.5 * scale)
      ..lineTo(14 * scale, 9.5 * scale)
      ..lineTo(14 * scale, 13 * scale)
      ..lineTo(12.5 * scale, 13 * scale)
      ..lineTo(12.5 * scale, 16.5 * scale)
      ..lineTo(9.5 * scale, 16.5 * scale)
      ..lineTo(9.5 * scale, 13 * scale)
      ..lineTo(8 * scale, 13 * scale)
      ..lineTo(8 * scale, 9.5 * scale)
      ..lineTo(9.5 * scale, 9.5 * scale)
      ..lineTo(9.5 * scale, 7.5 * scale)
      ..cubicTo(9.5 * scale, 6.5 * scale, 9.8 * scale, 5.5 * scale, 10.5 * scale, 4.8 * scale)
      ..cubicTo(11.2 * scale, 4.1 * scale, 12.2 * scale, 3.8 * scale, 13.2 * scale, 3.8 * scale)
      ..lineTo(14 * scale, 3.8 * scale)
      ..lineTo(14 * scale, 7 * scale)
      ..close();
    
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

