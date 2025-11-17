import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screens/splash_screen.dart';
import 'screens/welcome_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/nutrition_tips_screen.dart';
import 'screens/community_screen.dart';
import 'screens/login_screen.dart';
import 'screens/signup_screen.dart';
import 'screens/forgot_password_screen.dart';
import 'screens/set_password_screen.dart';
import 'screens/fitness_onboarding_screen.dart';
import 'screens/gender_selection_screen.dart';
import 'screens/age_selection_screen.dart';
import 'screens/weight_selection_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FITBODY',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.dark, // Default to dark mode to match HTML
      // Route configuration
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/welcome': (context) => const WelcomeScreen(),
        '/onboarding': (context) => const OnboardingScreen(),
        '/nutrition-tips': (context) => const NutritionTipsScreen(),
        '/community': (context) => const CommunityScreen(),
        '/login': (context) => const LoginScreen(),
        '/signup': (context) => const SignUpScreen(),
        '/forgot-password': (context) => const ForgotPasswordScreen(),
        '/set-password': (context) => const SetPasswordScreen(),
        '/fitness-onboarding': (context) => const FitnessOnboardingScreen(),
        '/gender-selection': (context) => const GenderSelectionScreen(),
        '/age-selection': (context) => const AgeSelectionScreen(),
        '/weight-selection': (context) => const WeightSelectionScreen(),
        // Add more routes here as you create new screens
        // '/home': (context) => const HomeScreen(),
      },
      // Custom route generator for named routes with parameters (optional)
      // onGenerateRoute: (settings) {
      //   // Handle dynamic routes here if needed
      //   return null;
      // },
    );
  }
}
