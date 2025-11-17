/// Authentication helper for local administrator login
/// 
/// Provides simple local authentication with hardcoded admin credentials
class AuthHelper {
  // Admin credentials
  static const String adminEmail = 'admin@fitbody.com';
  static const String adminPassword = 'admin123';

  /// Validates email format
  static bool isValidEmail(String email) {
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    return emailRegex.hasMatch(email.trim());
  }

  /// Validates password (minimum 6 characters)
  static bool isValidPassword(String password) {
    return password.trim().length >= 6;
  }

  /// Validates full name (minimum 2 characters)
  static bool isValidFullName(String name) {
    return name.trim().length >= 2;
  }

  /// Authenticates user with email and password
  /// Returns true if credentials match admin account
  static bool authenticate(String email, String password) {
    return email.trim().toLowerCase() == adminEmail.toLowerCase() &&
        password == adminPassword;
  }

  /// Validates if passwords match
  static bool passwordsMatch(String password, String confirmPassword) {
    return password.trim() == confirmPassword.trim();
  }
}

