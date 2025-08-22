import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:go_router/go_router.dart';
import 'core/theme/app_theme.dart';
import 'core/constants/app_constants.dart';
import 'core/widgets/main_layout.dart';
import 'features/auth/presentation/pages/onboarding_page.dart';
import 'features/home/presentation/pages/home_page.dart';
import 'features/chat/presentation/pages/chat_page.dart';
import 'features/explore/presentation/pages/explore_page.dart';
import 'features/profile/presentation/pages/profile_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase
  await Firebase.initializeApp();

  runApp(const ProviderScope(child: AthinCApp()));
}

class AthinCApp extends ConsumerWidget {
  const AthinCApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = GoRouter(
      initialLocation: AppConstants.onboardingRoute,
      routes: [
        GoRoute(
          path: AppConstants.onboardingRoute,
          builder: (context, state) => const OnboardingPage(),
        ),
        ShellRoute(
          builder: (context, state, child) {
            // Don't show bottom navigation on onboarding
            if (state.uri.path == AppConstants.onboardingRoute) {
              return child;
            }

            // Determine current index based on route
            int currentIndex = 0;
            switch (state.uri.path) {
              case AppConstants.homeRoute:
                currentIndex = 0;
                break;
              case AppConstants.chatRoute:
                currentIndex = 1;
                break;
              case AppConstants.exploreRoute:
                currentIndex = 2;
                break;
              case AppConstants.profileRoute:
                currentIndex = 3;
                break;
            }

            return MainLayout(currentIndex: currentIndex, child: child);
          },
          routes: [
            GoRoute(
              path: AppConstants.homeRoute,
              builder: (context, state) => const HomePage(),
            ),
            GoRoute(
              path: AppConstants.chatRoute,
              builder: (context, state) => const ChatPage(),
            ),
            GoRoute(
              path: AppConstants.exploreRoute,
              builder: (context, state) => const ExplorePage(),
            ),
            GoRoute(
              path: AppConstants.profileRoute,
              builder: (context, state) => const ProfilePage(),
            ),
          ],
        ),
      ],
    );

    return MaterialApp.router(
      title: AppConstants.appName,
      theme: AppTheme.lightTheme,
      routerConfig: router,
      debugShowCheckedModeBanner: false,
    );
  }
}
