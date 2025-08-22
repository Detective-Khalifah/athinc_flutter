import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/career_path_model.dart';
import '../services/career_service.dart';
import 'auth_provider.dart';

part 'career_provider.g.dart';

@riverpod
class Career extends _$Career {
  @override
  CareerState build() {
    return const CareerState();
  }

  Future<void> loadCareerPaths() async {
    state = state.copyWith(isLoading: true);

    try {
      final careerPaths = await ref
          .read(careerServiceProvider)
          .getCareerPaths();
      state = state.copyWith(careerPaths: careerPaths, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false);
    }
  }

  Future<void> loadOpportunities() async {
    state = state.copyWith(isLoading: true);

    try {
      final opportunities = await ref
          .read(careerServiceProvider)
          .getOpportunities();
      state = state.copyWith(opportunities: opportunities, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false);
    }
  }

  Future<Map<String, dynamic>?> generateCareerPlan({
    required String fromMajor,
    required String targetCareer,
    Map<String, dynamic>? constraints,
  }) async {
    try {
      final currentUser = ref.read(currentUserProvider).value;
      if (currentUser == null) return null;

      final plan = await ref
          .read(careerServiceProvider)
          .generateCareerPlan(
            uid: currentUser.uid,
            fromMajor: fromMajor,
            targetCareer: targetCareer,
            constraints: constraints,
          );

      return plan;
    } catch (e) {
      return null;
    }
  }
}

class CareerState {
  final List<CareerPathModel> careerPaths;
  final List<Map<String, dynamic>> opportunities;
  final bool isLoading;

  const CareerState({
    this.careerPaths = const [],
    this.opportunities = const [],
    this.isLoading = false,
  });

  CareerState copyWith({
    List<CareerPathModel>? careerPaths,
    List<Map<String, dynamic>>? opportunities,
    bool? isLoading,
  }) {
    return CareerState(
      careerPaths: careerPaths ?? this.careerPaths,
      opportunities: opportunities ?? this.opportunities,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}
