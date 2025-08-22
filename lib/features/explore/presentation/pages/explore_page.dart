import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/models/career_path_model.dart';
import '../../../../core/providers/career_provider.dart';
import '../../../../core/theme/app_theme.dart';
import '../widgets/career_card.dart';
import '../widgets/opportunity_card.dart';

class ExplorePage extends ConsumerStatefulWidget {
  const ExplorePage({super.key});

  @override
  ConsumerState<ExplorePage> createState() => _ExplorePageState();
}

class _ExplorePageState extends ConsumerState<ExplorePage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);

    // Load career paths and opportunities
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(careerProvider.notifier).loadCareerPaths();
      ref.read(careerProvider.notifier).loadOpportunities();
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final careerState = ref.watch(careerProvider);

    return Scaffold(
      backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text(
          'Explore',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: Color(AppConstants.textPrimaryColorValue),
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          labelColor: const Color(AppConstants.accentColorValue),
          unselectedLabelColor: const Color(
            AppConstants.textSecondaryColorValue,
          ),
          indicatorColor: const Color(AppConstants.accentColorValue),
          tabs: const [
            Tab(text: 'Careers'),
            Tab(text: 'Courses'),
            Tab(text: 'Opportunities'),
          ],
        ),
      ),
      body: Column(
        children: [
          _buildSearchBar(),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildCareersTab(careerState),
                _buildCoursesTab(careerState),
                _buildOpportunitiesTab(careerState),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: TextField(
        controller: _searchController,
        decoration: InputDecoration(
          hintText: 'Search careers, courses, or opportunities...',
          prefixIcon: const Icon(Icons.search),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          filled: true,
          fillColor: const Color(AppConstants.surfaceColorValue),
        ),
        onChanged: (value) {
          // TODO: Implement search functionality
        },
      ),
    );
  }

  Widget _buildCareersTab(CareerState careerState) {
    if (careerState.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (careerState.careerPaths.isEmpty) {
      return const Center(child: Text('No career paths available'));
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: careerState.careerPaths.length,
      itemBuilder: (context, index) {
        final career = careerState.careerPaths[index];
        return CareerCard(
          career: career,
          onTap: () => _showCareerDetails(career),
        );
      },
    );
  }

  Widget _buildCoursesTab(CareerState careerState) {
    // TODO: Implement courses tab
    return const Center(child: Text('Courses coming soon...'));
  }

  Widget _buildOpportunitiesTab(CareerState careerState) {
    if (careerState.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (careerState.opportunities.isEmpty) {
      return const Center(child: Text('No opportunities available'));
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: careerState.opportunities.length,
      itemBuilder: (context, index) {
        final opportunity = careerState.opportunities[index];
        return OpportunityCard(
          opportunity: opportunity,
          onTap: () => _showOpportunityDetails(opportunity),
        );
      },
    );
  }

  void _showCareerDetails(CareerPathModel career) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _buildCareerDetailsSheet(career),
    );
  }

  Widget _buildCareerDetailsSheet(CareerPathModel career) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.8,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        children: [
          Container(
            width: 40,
            height: 4,
            margin: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    career.title,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(AppConstants.textPrimaryColorValue),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    career.description,
                    style: const TextStyle(
                      fontSize: 16,
                      color: Color(AppConstants.textSecondaryColorValue),
                    ),
                  ),
                  const SizedBox(height: 24),
                  _buildSection('Typical Roles', career.typicalRoles),
                  const SizedBox(height: 24),
                  _buildSection('Required Skills', career.requiredSkills),
                  const SizedBox(height: 24),
                  _buildRecommendedCourses(career.recommendedCourses),
                  const SizedBox(height: 32),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => _pivotToCareer(career),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(
                          AppConstants.accentColorValue,
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Pivot to this Career',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection(String title, List<String> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Color(AppConstants.textPrimaryColorValue),
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: items
              .map(
                (item) => Chip(
                  label: Text(item),
                  backgroundColor: const Color(AppConstants.surfaceColorValue),
                ),
              )
              .toList(),
        ),
      ],
    );
  }

  Widget _buildRecommendedCourses(List<CourseModel> courses) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Recommended Courses',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Color(AppConstants.textPrimaryColorValue),
          ),
        ),
        const SizedBox(height: 12),
        ...courses
            .map(
              (course) => Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  title: Text(course.title),
                  subtitle: Text(course.provider),
                  trailing: const Icon(Icons.open_in_new),
                  onTap: () {
                    // TODO: Open course link
                  },
                ),
              ),
            )
            .toList(),
      ],
    );
  }

  void _showOpportunityDetails(Map<String, dynamic> opportunity) {
    // TODO: Implement opportunity details
  }

  void _pivotToCareer(CareerPathModel career) {
    // TODO: Implement career pivot functionality
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Generating plan for ${career.title}...')),
    );
  }
}
