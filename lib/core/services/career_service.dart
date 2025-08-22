import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/career_path_model.dart';
import '../constants/app_constants.dart';

part 'career_service.g.dart';

class CareerService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final Dio _dio = Dio();

  // Get all career paths
  Future<List<CareerPathModel>> getCareerPaths() async {
    try {
      final snapshot = await _firestore
          .collection(AppConstants.careerPathsCollection)
          .get();

      return snapshot.docs
          .map((doc) => CareerPathModel.fromFirestore(doc))
          .toList();
    } catch (e) {
      throw Exception('Failed to load career paths: $e');
    }
  }

  // Get opportunities
  Future<List<Map<String, dynamic>>> getOpportunities() async {
    try {
      final snapshot = await _firestore
          .collection(AppConstants.opportunitiesCollection)
          .where('verified', isEqualTo: true)
          .get();

      return snapshot.docs.map((doc) => {'id': doc.id, ...doc.data()}).toList();
    } catch (e) {
      throw Exception('Failed to load opportunities: $e');
    }
  }

  // Generate career plan using Portia
  Future<Map<String, dynamic>> generateCareerPlan({
    required String uid,
    required String fromMajor,
    required String targetCareer,
    Map<String, dynamic>? constraints,
  }) async {
    try {
      final response = await _dio.post(
        '${AppConstants.baseUrl}${AppConstants.generatePlanEndpoint}',
        data: {
          'uid': uid,
          'fromMajor': fromMajor,
          'targetCareer': targetCareer,
          'constraints': constraints,
        },
      );

      return response.data;
    } catch (e) {
      throw Exception('Failed to generate career plan: $e');
    }
  }

  // Save career plan to Firestore
  Future<void> saveCareerPlan({
    required String uid,
    required String careerId,
    required Map<String, dynamic> plan,
  }) async {
    try {
      await _firestore
          .collection(AppConstants.recommendationsCollection)
          .doc(uid)
          .collection('plans')
          .add({
            'careerId': careerId,
            'plan': plan,
            'generatedAt': Timestamp.now(),
            'source': 'portia',
          });
    } catch (e) {
      throw Exception('Failed to save career plan: $e');
    }
  }
}

@riverpod
CareerService careerService(CareerServiceRef ref) {
  return CareerService();
}
