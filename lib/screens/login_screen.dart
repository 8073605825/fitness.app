import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';
import '../utils/auth_helper.dart';
import 'dart:ui'; // For backdrop filter

/// Login screen matching page6.html design
/// 
/// Features:
/// - 390px width, 844px height container (matching page4/page5)
/// - Header with back button and "Log In" title
/// - Welcome section with heading and description
/// - Login form with purple background
///   - Username/email input field
///   - Password input field
///   - Forgot Password link
/// - Bottom section with:
///   - Log In button (outlined)
///   - Social login buttons (Google, Facebook, Apple)
///   - Sign Up link
/// - Dark mode support
/// - Fully responsive
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _obscurePassword = true;
  String? _emailError;
  String? _passwordError;

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleLogin(BuildContext context) {
    setState(() {
      _emailError = null;
      _passwordError = null;
    });

    final email = _usernameController.text.trim();
    final password = _passwordController.text;

    // Validate fields
    bool isValid = true;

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
    }

    if (!isValid) {
      // Show snackbar warning
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill in all required fields'),
          backgroundColor: Colors.red,
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }

    // Authenticate
    if (AuthHelper.authenticate(email, password)) {
      // Successful login
      Navigator.pushReplacementNamed(context, '/fitness-onboarding');
    } else {
      // Invalid credentials
      setState(() {
        _emailError = 'Invalid email or password';
        _passwordError = 'Invalid email or password';
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Invalid email or password. Admin: admin@fitbody.com / admin123'),
          backgroundColor: Colors.red,
          duration: Duration(seconds: 3),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final maxWidth = 390.0;
    final screenWidth = size.width < maxWidth ? size.width : maxWidth;

    return Scaffold(
      backgroundColor: isDarkMode ? Colors.black : const Color(0xFFE5E7EB), // bg-gray-200 dark:bg-black
      body: Center(
        child: Container(
          width: screenWidth,
          height: size.height < 844 ? size.height : 844.0,
          constraints: BoxConstraints(maxWidth: maxWidth, maxHeight: 844.0),
          decoration: BoxDecoration(
            color: isDarkMode ? AppColors.backgroundDarkLogin : AppColors.backgroundLightLogin,
            borderRadius: BorderRadius.circular(24.0), // rounded-3xl
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 10.0,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            children: [
              // Header
              _LoginHeader(),
              
              // Content - single page without scrolling
              Expanded(
                child: Column(
                  children: [
                    // Welcome section - with reduced padding
                    Flexible(
                      child: _WelcomeSection(isDarkMode: isDarkMode),
                    ),
                    
                    // Login form section (purple background)
                    _LoginFormSection(
                      usernameController: _usernameController,
                      passwordController: _passwordController,
                      obscurePassword: _obscurePassword,
                      emailError: _emailError,
                      passwordError: _passwordError,
                      onPasswordToggle: () {
                        setState(() {
                          _obscurePassword = !_obscurePassword;
                        });
                      },
                    ),
                    
                    // Bottom section with buttons and social login
                    Flexible(
                      child: _BottomSection(
                        isDarkMode: isDarkMode,
                        onLogin: _handleLogin,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Header widget with back button and title
class _LoginHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    
    return SafeArea(
      bottom: false,
      child: Container(
        padding: const EdgeInsets.only(left: 8.0, right: 8.0, top: 4.0), // Reduced top padding to move header up
        decoration: BoxDecoration(
          color: isDarkMode ? AppColors.backgroundDarkLogin : AppColors.backgroundLightLogin,
        ),
        child: SizedBox(
          height: 52.0, // Slightly reduced height
          child: Stack(
            children: [
              // Back button with "<" text - positioned at top left
              Positioned(
                left: 0,
                top: 0,
                child: InkWell(
                  onTap: () {
                    if (Navigator.canPop(context)) {
                      Navigator.pop(context);
                    }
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
                  'Log In',
                  style: GoogleFonts.poppins(
                    fontSize: 22.0, // Slightly larger for better visibility
                    fontWeight: FontWeight.w800, // Heavier weight
                    color: AppColors.accent, // text-accent-yellow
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
      ),
    );
  }
}

/// Welcome section with heading and description
class _WelcomeSection extends StatelessWidget {
  final bool isDarkMode;

  const _WelcomeSection({required this.isDarkMode});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(32.0, 16.0, 32.0, 16.0), // Reduced padding for single page
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Welcome heading
          Text(
            'Welcome',
            style: GoogleFonts.poppins(
              fontSize: 28.0, // Slightly reduced for single page
              fontWeight: FontWeight.w700, // font-bold
              color: isDarkMode ? AppColors.textDarkMode : AppColors.textLightMode,
            ),
            textAlign: TextAlign.center,
          ),
          
          const SizedBox(height: 8.0), // Reduced spacing
          
          // Description text
          Text(
            'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
            style: GoogleFonts.poppins(
              fontSize: 13.0, // Slightly smaller
              fontWeight: FontWeight.w400,
              color: isDarkMode ? AppColors.captionDark : AppColors.captionLight,
              height: 1.5, // Slightly reduced line height
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

/// Login form section with purple background
class _LoginFormSection extends StatelessWidget {
  final TextEditingController usernameController;
  final TextEditingController passwordController;
  final bool obscurePassword;
  final String? emailError;
  final String? passwordError;
  final VoidCallback onPasswordToggle;

  const _LoginFormSection({
    required this.usernameController,
    required this.passwordController,
    required this.obscurePassword,
    this.emailError,
    this.passwordError,
    required this.onPasswordToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.primaryLogin, // bg-primary (#947BFF)
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(24.0), // rounded-t-3xl
          topRight: Radius.circular(24.0),
        ),
      ),
      padding: const EdgeInsets.fromLTRB(32.0, 24.0, 32.0, 24.0), // Reduced padding for single page
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Username/email input field
          _InputField(
            label: 'Username or email',
            controller: usernameController,
            placeholder: 'example@example.com',
            keyboardType: TextInputType.emailAddress,
            obscureText: false,
            errorText: emailError,
          ),
          
          const SizedBox(height: 16.0), // Reduced spacing for single page
          
          // Password input field
          _InputField(
            label: 'Password',
            controller: passwordController,
            placeholder: '************',
            keyboardType: TextInputType.visiblePassword,
            obscureText: obscurePassword,
            errorText: passwordError,
            suffixIcon: IconButton(
              icon: Icon(
                obscurePassword ? Icons.visibility_off : Icons.visibility,
                color: Colors.white.withOpacity(0.7),
                size: 20.0,
              ),
              onPressed: onPasswordToggle,
            ),
          ),
          
          const SizedBox(height: 16.0), // Reduced spacing for single page
          
          // Forgot Password link
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () {
                Navigator.pushNamed(context, '/forgot-password');
              },
              style: TextButton.styleFrom(
                padding: EdgeInsets.zero,
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: Text(
                'Forgot Password?',
                style: GoogleFonts.poppins(
                  fontSize: 14.0, // text-sm
                  fontWeight: FontWeight.w500, // font-medium
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Custom input field widget
class _InputField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final String placeholder;
  final TextInputType keyboardType;
  final bool obscureText;
  final Widget? suffixIcon;
  final String? errorText;

  const _InputField({
    required this.label,
    required this.controller,
    required this.placeholder,
    required this.keyboardType,
    this.obscureText = false,
    this.suffixIcon,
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
            fontSize: 14.0, // text-sm
            fontWeight: FontWeight.w500, // font-medium
            color: Colors.white,
          ),
        ),
        
        const SizedBox(height: 8.0), // mb-2
        
        // Input field
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          obscureText: obscureText,
          style: GoogleFonts.poppins(
            fontSize: 16.0,
            color: const Color(0xFF111827), // text-gray-900
          ),
          decoration: InputDecoration(
            hintText: placeholder,
            hintStyle: GoogleFonts.poppins(
              fontSize: 16.0,
              color: const Color(0xFF9CA3AF), // placeholder:text-gray-400
            ),
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16.0), // rounded-2xl
              borderSide: errorText != null
                  ? const BorderSide(color: Colors.red, width: 2.0)
                  : BorderSide.none,
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16.0, // px-4
              vertical: 12.0, // py-3
            ),
            suffixIcon: suffixIcon,
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16.0),
              borderSide: BorderSide(
                color: errorText != null
                    ? Colors.red
                    : AppColors.accent, // focus:ring-accent-yellow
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

/// Bottom section with login button, social login, and sign up link
class _BottomSection extends StatelessWidget {
  final bool isDarkMode;
  final void Function(BuildContext) onLogin;

  const _BottomSection({required this.isDarkMode, required this.onLogin});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: isDarkMode ? AppColors.backgroundDarkLogin : AppColors.backgroundLightLogin,
      ),
      padding: const EdgeInsets.fromLTRB(32.0, 20.0, 32.0, 16.0), // Reduced padding for single page
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Log In button (outlined)
          SizedBox(
            width: double.infinity,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 320.0), // max-w-xs
              child: OutlinedButton(
                onPressed: () {
                  onLogin(context);
                },
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    vertical: 12.0, // py-3
                    horizontal: 24.0, // px-6
                  ),
                  side: BorderSide(
                    color: isDarkMode ? AppColors.textDarkMode : AppColors.textLightMode,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(9999.0), // rounded-full
                  ),
                  backgroundColor: Colors.transparent,
                ),
                child: Text(
                  'Log In',
                  style: GoogleFonts.poppins(
                    fontSize: 16.0,
                    fontWeight: FontWeight.w600, // font-semibold
                    color: isDarkMode ? AppColors.textDarkMode : AppColors.textLightMode,
                  ),
                ),
              ),
            ),
          ),
          
          const SizedBox(height: 16.0), // Reduced spacing for single page
          
          // "or sign up with" text
          Text(
            'or sign up with',
            style: GoogleFonts.poppins(
              fontSize: 14.0, // text-sm
              color: isDarkMode ? AppColors.captionDark : AppColors.captionLight,
            ),
          ),
          
          const SizedBox(height: 16.0), // Reduced spacing for single page
          
          // Social login buttons
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Google button - using professional custom icon
              _SocialLoginButton(
                isGoogle: true,
                onPressed: () {
                  // Handle Google login
                },
              ),
              
              const SizedBox(width: 16.0), // space-x-4
              
              // Facebook button - using professional custom icon
              _SocialLoginButton(
                isFacebook: true,
                onPressed: () {
                  // Handle Facebook login
                },
              ),
              
              const SizedBox(width: 16.0), // space-x-4
              
              // Apple button
              _SocialLoginButton(
                isApple: true,
                onPressed: () {
                  // Handle Apple login
                },
              ),
            ],
          ),
          
          // Sign up link at bottom
          Padding(
            padding: const EdgeInsets.only(top: 16.0, bottom: 8.0), // Reduced spacing for single page
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Don't have an account? ",
                  style: GoogleFonts.poppins(
                    fontSize: 14.0, // text-sm
                    color: isDarkMode ? AppColors.captionDark : AppColors.captionLight,
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(context, '/signup');
                  },
                  child: Text(
                    'Sign Up',
                    style: GoogleFonts.poppins(
                      fontSize: 14.0, // text-sm
                      fontWeight: FontWeight.w700, // font-bold
                      color: AppColors.accent, // text-accent-yellow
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

/// Social login button widget with improved icons
class _SocialLoginButton extends StatelessWidget {
  final String? iconUrl;
  final bool isApple;
  final bool isGoogle;
  final bool isFacebook;
  final VoidCallback onPressed;

  const _SocialLoginButton({
    this.iconUrl,
    this.isApple = false,
    this.isGoogle = false,
    this.isFacebook = false,
    required this.onPressed,
  }) : assert(
          iconUrl != null || isApple || isGoogle || isFacebook,
          'Either iconUrl or one of isApple/isGoogle/isFacebook must be provided',
        );

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: 48.0, // w-12
        height: 48.0, // h-12
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          border: Border.all(
            color: const Color(0xFFE5E7EB), // border-gray-200
            width: 1.0,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 2.0,
              offset: const Offset(0, 1),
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
    // Google icon (custom painter)
    if (isGoogle) {
      return SizedBox(
        width: 24.0,
        height: 24.0,
        child: CustomPaint(
          painter: _GoogleIconPainter(),
        ),
      );
    }
    
    // Facebook icon (custom painter)
    if (isFacebook) {
      return SizedBox(
        width: 24.0,
        height: 24.0,
        child: CustomPaint(
          painter: _FacebookIconPainter(),
        ),
      );
    }
    
    // Apple icon
    if (isApple) {
      return const Icon(
        Icons.apple,
        color: Color(0xFF4B5563), // #4B5563
        size: 24.0,
      );
    }
    
    // Fallback to network image if URL provided
    if (iconUrl != null) {
      return Image.network(
        iconUrl!,
        width: 24.0, // w-6
        height: 24.0, // h-6
        fit: BoxFit.contain,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return const SizedBox(
            width: 24.0,
            height: 24.0,
            child: Center(
              child: SizedBox(
                width: 12.0,
                height: 12.0,
                child: CircularProgressIndicator(
                  strokeWidth: 2.0,
                  color: Color(0xFF4B5563),
                ),
              ),
            ),
          );
        },
        errorBuilder: (context, error, stackTrace) {
          // Fallback to Google icon if network fails
          return SizedBox(
            width: 24.0,
            height: 24.0,
            child: CustomPaint(
              painter: _GoogleIconPainter(),
            ),
          );
        },
      );
    }
    
    // Default fallback
    return const Icon(
      Icons.account_circle,
      color: Color(0xFF4B5563),
      size: 24.0,
    );
  }
}

/// Custom painter for Google icon (professional "G" logo)
/// Matches Google's official brand colors and design
class _GoogleIconPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;
    
    // Draw colored sections of the Google "G" logo
    
    // Blue arc (270-360 degrees, left side)
    paint.color = const Color(0xFF4285F4); // Google Blue
    final blueArc = Path()
      ..addArc(
        Rect.fromCircle(center: center, radius: radius),
        -1.5708, // -90 degrees (top)
        3.1416, // 180 degrees (to bottom)
      );
    canvas.drawPath(blueArc, paint);
    
    // Red arc (0-90 degrees, top right)
    paint.color = const Color(0xFFEA4335); // Google Red
    final redArc = Path()
      ..addArc(
        Rect.fromCircle(center: center, radius: radius),
        0.0, // 0 degrees (right)
        1.5708, // 90 degrees (to top)
      );
    canvas.drawPath(redArc, paint);
    
    // Yellow arc (90-180 degrees, top left)
    paint.color = const Color(0xFFFBBC05); // Google Yellow
    final yellowArc = Path()
      ..addArc(
        Rect.fromCircle(center: center, radius: radius),
        1.5708, // 90 degrees (top)
        1.5708, // 90 degrees (to left)
      );
    canvas.drawPath(yellowArc, paint);
    
    // Green arc (180-270 degrees, bottom left)
    paint.color = const Color(0xFF34A853); // Google Green
    final greenArc = Path()
      ..addArc(
        Rect.fromCircle(center: center, radius: radius),
        3.1416, // 180 degrees (left)
        1.5708, // 90 degrees (to bottom)
      );
    canvas.drawPath(greenArc, paint);
    
    // Draw inner white circle to create the "G" shape
    paint.color = Colors.white;
    canvas.drawCircle(center, radius * 0.6, paint);
    
    // Draw the "G" letter shape (white cutout)
    paint.color = const Color(0xFF4285F4); // Match blue for the opening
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
    
    // Draw the horizontal bar of the "G" (white)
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

/// Custom painter for Facebook icon (professional "f" logo)
class _FacebookIconPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    final scale = size.width / 24.0;
    
    // Facebook blue background
    paint.color = const Color(0xFF1877F2); // Facebook blue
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

