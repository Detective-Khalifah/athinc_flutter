import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_constants.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppConstants.appName),
        actions: [
          CircleAvatar(
            backgroundColor: Colors.white,
            child: Icon(
              Icons.person,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: const SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Career Path Section
            Text(
              'Your Career Path',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            CareerPathCard(),
            SizedBox(height: 32),

            // Recommended Courses Section
            Text(
              'Recommended Courses',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            RecommendedCoursesList(),
            SizedBox(height: 32),

            // Ongoing Activities Section
            Text(
              'Ongoing Activities',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            OngoingActivitiesList(),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: 0,
        onTap: (index) {
          switch (index) {
            case 0:
              context.go(AppConstants.homeRoute);
              break;
            case 1:
              context.go(AppConstants.chatRoute);
              break;
            case 2:
              context.go(AppConstants.exploreRoute);
              break;
            case 3:
              context.go(AppConstants.profileRoute);
              break;
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'Chat'),
          BottomNavigationBarItem(icon: Icon(Icons.explore), label: 'Explore'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

class CareerPathCard extends StatelessWidget {
  const CareerPathCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Data Scientist',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            LinearProgressIndicator(
              value: 0.5,
              backgroundColor: Colors.grey[300],
              valueColor: AlwaysStoppedAnimation<Color>(
                Theme.of(context).colorScheme.primary,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Skills'),
                Text(
                  '3/6 courses',
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class RecommendedCoursesList extends StatelessWidget {
  const RecommendedCoursesList({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildCourseItem(context, 'Intro to Python', false),
        const SizedBox(height: 8),
        _buildCourseItem(context, 'Statistics for Data Science', false),
      ],
    );
  }

  Widget _buildCourseItem(BuildContext context, String title, bool isSelected) {
    return Card(
      child: ListTile(
        leading: Radio<bool>(
          value: true,
          groupValue: isSelected,
          onChanged: (value) {},
        ),
        title: Text(title),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      ),
    );
  }
}

class OngoingActivitiesList extends StatelessWidget {
  const OngoingActivitiesList({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [_buildActivityItem(context, 'Internship at TechCorp', false)],
    );
  }

  Widget _buildActivityItem(
    BuildContext context,
    String title,
    bool isCompleted,
  ) {
    return Card(
      child: ListTile(
        leading: Checkbox(value: isCompleted, onChanged: (value) {}),
        title: Text(title),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      ),
    );
  }
}
