import 'package:flutter/material.dart';

/// App color constants matching the HTML/CSS design
class AppColors {
  // Primary colors - matching HTML exactly
  static const Color primary = Color(0xFF7B61FF); // Purple (#7B61FF) - page2
  static const Color primaryAlt = Color(0xFF9A65FF); // Purple (#9a65ff) - page1
  static const Color primaryOnboarding = Color(
    0xFFA996FF,
  ); // Purple (#A996FF) - page3
  static const Color primaryLogin = Color(
    0xFF947BFF,
  ); // Purple (#947BFF) - page6
  static const Color neonLime = Color(
    0xFFDFFF6B,
  ); // Neon lime (#DFFF6B) - page2
  static const Color neonYellow = Color(
    0xFFD4FF3F,
  ); // Neon yellow (#d4ff3f) - page1
  static const Color accent = Color(
    0xFFF9ED32,
  ); // Yellow accent (#F9ED32) - page3/page6
  static const Color limeGreen = Color(
    0xFFDFFF6B,
  ); // Keep for backward compatibility

  // Background colors
  static const Color backgroundLight = Color(
    0xFFFFFFFF,
  ); // White (#FFFFFF) - page2
  static const Color backgroundLightLogin = Color(
    0xFFF3F4F6,
  ); // Light grey (#F3F4F6) - page6
  static const Color backgroundDark = Color(
    0xFF000000,
  ); // Black (#000000) - page2
  static const Color backgroundDarkOnboarding = Color(
    0xFF121212,
  ); // Dark (#121212) - page3
  static const Color backgroundDarkLogin = Color(
    0xFF212121,
  ); // Dark (#212121) - page6
  static const Color splashBackground = Color(
    0xFF0D0D0D,
  ); // Dark background (#0d0d0d) - page1

  // Text colors for login page
  static const Color textLightMode = Color(
    0xFF111827,
  ); // Dark text for light mode (#111827) - page6
  static const Color textDarkMode = Color(
    0xFFFFFFFF,
  ); // White text for dark mode (#FFFFFF) - page6
  static const Color captionLight = Color(
    0xFF6B7280,
  ); // Grey text for light mode (#6B7280) - page6
  static const Color captionDark = Color(
    0xFFA1A1AA,
  ); // Lighter grey for dark mode (#A1A1AA) - page6

  // Colors for signup page (page7)
  static const Color backgroundLightSignup = Color(
    0xFFF5F5F5,
  ); // Light grey (#F5F5F5) - page7
  static const Color purpleAccent = Color(
    0xFF947BFF,
  ); // Purple accent (#947BFF) - page7 (same as primaryLogin)
  static const Color brightText = Color(
    0xFFFFFFFF,
  ); // Bright text white (#FFFFFF) - page7
  static const Color dimTextDark = Color(
    0xFFBDBDBD,
  ); // Dim text dark (#BDBDBD) - page7
  static const Color dimTextLight = Color(
    0xFF616161,
  ); // Dim text light (#616161) - page7
  static const Color formFieldBg = Color(
    0xFFFFFFFF,
  ); // Form field background (#FFFFFF) - page7
  static const Color formFieldText = Color(
    0xFF212121,
  ); // Form field text (#212121) - page7
  static const Color formFieldPlaceholder = Color(
    0xFF616161,
  ); // Form field placeholder (#616161) - page7
  static const Color buttonDark = Color(
    0xFF333333,
  ); // Button dark (#333333) - page7
  static const Color buttonLight = Color(
    0xFFE0E0E0,
  ); // Button light (#E0E0E0) - page7
  static const Color buttonBorderDark = Color(
    0xFF616161,
  ); // Button border dark (#616161) - page7
  static const Color buttonBorderLight = Color(
    0xFFBDBDBD,
  ); // Button border light (#BDBDBD) - page7
  static const Color socialButtonBg = Color(
    0xFFFFFFFF,
  ); // Social button background (#FFFFFF) - page7

  // Fingerprint gradient colors
  static const Color fingerprintGradientStart = Color(
    0xFFA445B2,
  ); // Gradient start (#A445B2)
  static const Color fingerprintGradientMiddle = Color(
    0xFFD41872,
  ); // Gradient middle (#D41872)
  static const Color fingerprintGradientEnd = Color(
    0xFFFF0066,
  ); // Gradient end (#FF0066)

  // Colors for forgot password page (page8)
  static const Color focusBlue = Color(
    0xFF007BFF,
  ); // Focus ring blue (#007BFF) - page8

  // Colors for fitness onboarding page (page9)
  static const Color primaryFitness = Color(
    0xFF6A3DE8,
  ); // Purple primary (#6A3DE8) - page9
  static const Color backgroundLightFitness = Color(
    0xFFF3F4F6,
  ); // Light gray (#F3F4F6) - page9
  static const Color backgroundDarkFitness = Color(
    0xFF1A1A1A,
  ); // Dark gray (#1A1A1A) - page9
  static const Color accentYellowFitness = Color(
    0xFFFDEE21,
  ); // Yellow accent (#FDEE21) - page9
  static const Color buttonDarkFitness = Color(
    0xFF303030,
  ); // Button dark (#303030) - page9
  static const Color buttonBorderDarkFitness = Color(
    0xFF505050,
  ); // Button border dark (#505050) - page9
  static const Color textLightFitness = Color(
    0xFF111827,
  ); // Text light (#111827) - page9
  static const Color textDarkFitness = Color(
    0xFFFFFFFF,
  ); // Text dark (#FFFFFF) - page9

  // Colors for gender selection page (page10)
  static const Color genderSelectedMale = Color(
    0xFF303030,
  ); // Dark gray for male button (#303030)
  static const Color genderSelectedFemale = Color(
    0xFFDFFF6B,
  ); // Bright lime green for female button (#DFFF6B)
  static const Color genderBorderMale = Color(
    0xFFFFFFFF,
  ); // White border for male (#FFFFFF)
  static const Color backButtonBlue = Color(
    0xFF007BFF,
  ); // Blue for back button (#007BFF)

  // Private constructor to prevent instantiation
  AppColors._();
}
