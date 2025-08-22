import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../constants/app_constants.dart';

class BottomNavigation extends StatelessWidget {
  final int currentIndex;

  const BottomNavigation({super.key, required this.currentIndex});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(
                context,
                index: 0,
                icon: Icons.home,
                label: 'Home',
                route: AppConstants.homeRoute,
              ),
              _buildNavItem(
                context,
                index: 1,
                icon: Icons.chat_bubble_outline,
                label: 'Chat',
                route: AppConstants.chatRoute,
              ),
              _buildNavItem(
                context,
                index: 2,
                icon: Icons.explore_outlined,
                label: 'Explore',
                route: AppConstants.exploreRoute,
              ),
              _buildNavItem(
                context,
                index: 3,
                icon: Icons.person_outline,
                label: 'Profile',
                route: AppConstants.profileRoute,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(
    BuildContext context, {
    required int index,
    required IconData icon,
    required String label,
    required String route,
  }) {
    final isSelected = currentIndex == index;

    return GestureDetector(
      onTap: () {
        if (!isSelected) {
          context.go(route);
        }
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isSelected ? icon : icon,
            color: isSelected
                ? const Color(AppConstants.accentColorValue)
                : const Color(AppConstants.textSecondaryColorValue),
            size: 24,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
              color: isSelected
                  ? const Color(AppConstants.accentColorValue)
                  : const Color(AppConstants.textSecondaryColorValue),
            ),
          ),
        ],
      ),
    );
  }
}
