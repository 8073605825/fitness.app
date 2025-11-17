# FITBODY Flutter Application

A Flutter application with a structured, modular architecture for easy scalability.

## Project Structure

```
lib/
├── main.dart                 # App entry point with MaterialApp and routing
├── screens/                  # All screen widgets
│   └── splash_screen.dart   # Splash screen
├── widgets/                  # Reusable UI components
│   └── fitbody_logo.dart    # Custom FB logo with running person
├── constants/                # App constants
│   ├── app_colors.dart      # Color definitions
│   └── app_strings.dart     # String constants
└── theme/                    # App theme configuration
    └── app_theme.dart       # Light and dark themes
```

## Getting Started

1. Install dependencies:
   ```bash
   flutter pub get
   ```

2. Run the app:
   ```bash
   flutter run
   ```

## Adding New Screens

1. Create a new screen file in `lib/screens/` (e.g., `home_screen.dart`)
2. Add the route in `lib/main.dart`:
   ```dart
   routes: {
     '/': (context) => const SplashScreen(),
     '/home': (context) => const HomeScreen(),
     // Add more routes here
   },
   ```
3. Navigate using:
   ```dart
   Navigator.pushNamed(context, '/home');
   ```

## Features

- ✅ Modular project structure
- ✅ Responsive design
- ✅ Dark mode support
- ✅ Custom logo widget
- ✅ Clean code architecture
