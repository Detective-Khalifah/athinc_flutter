class AppConstants {
  // App Info
  static const String appName = 'AThinC';
  static const String appDescription = 'Academy Thinker Connect';

  // Colors
  static const int primaryColorValue = 0xFF1E3A8A; // Dark Blue
  static const int accentColorValue = 0xFF3B82F6; // Bright Blue
  static const int backgroundColorValue = 0xFFFFFFFF; // White
  static const int surfaceColorValue = 0xFFF8FAFC; // Light Grey
  static const int textPrimaryColorValue = 0xFF1E293B; // Dark Blue Text
  static const int textSecondaryColorValue = 0xFF64748B; // Grey Text

  // API Endpoints
  static const String baseUrl =
      'https://portia-service-url.com'; // Replace with actual URL
  static const String chatEndpoint = '/agent/chat';
  static const String generatePlanEndpoint = '/agent/generate_plan';

  // Firebase Collections
  static const String usersCollection = 'users';
  static const String chatCollection = 'chat';
  static const String careerPathsCollection = 'careerPaths';
  static const String opportunitiesCollection = 'opportunities';
  static const String recommendationsCollection = 'recommendations';
  static const String badgesCollection = 'badges';

  // Navigation
  static const String homeRoute = '/';
  static const String chatRoute = '/chat';
  static const String exploreRoute = '/explore';
  static const String profileRoute = '/profile';
  static const String onboardingRoute = '/onboarding';

  // Default Values
  static const String defaultAvatar = 'assets/images/default_avatar.png';
  static const String portiaAvatar = 'assets/images/portia_avatar.png';

  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 300);
  static const Duration longAnimation = Duration(milliseconds: 500);
}
