import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:json_annotation/json_annotation.dart';

part 'career_path_model.g.dart';

@JsonSerializable()
class CareerPathModel {
  final String id;
  final String title;
  final String description;
  final List<String> typicalRoles;
  final List<String> requiredSkills;
  final List<CourseModel> recommendedCourses;

  const CareerPathModel({
    required this.id,
    required this.title,
    required this.description,
    required this.typicalRoles,
    required this.requiredSkills,
    required this.recommendedCourses,
  });

  factory CareerPathModel.fromJson(Map<String, dynamic> json) =>
      _$CareerPathModelFromJson(json);
  Map<String, dynamic> toJson() => _$CareerPathModelToJson(this);

  factory CareerPathModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return CareerPathModel(
      id: doc.id,
      title: data['title'] ?? '',
      description: data['description'] ?? '',
      typicalRoles: List<String>.from(data['typicalRoles'] ?? []),
      requiredSkills: List<String>.from(data['requiredSkills'] ?? []),
      recommendedCourses: (data['recommendedCourses'] as List<dynamic>? ?? [])
          .map((course) => CourseModel.fromJson(course))
          .toList(),
    );
  }

  CareerPathModel copyWith({
    String? id,
    String? title,
    String? description,
    List<String>? typicalRoles,
    List<String>? requiredSkills,
    List<CourseModel>? recommendedCourses,
  }) {
    return CareerPathModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      typicalRoles: typicalRoles ?? this.typicalRoles,
      requiredSkills: requiredSkills ?? this.requiredSkills,
      recommendedCourses: recommendedCourses ?? this.recommendedCourses,
    );
  }
}

@JsonSerializable()
class CourseModel {
  final String id;
  final String title;
  final String provider;
  final String link;

  const CourseModel({
    required this.id,
    required this.title,
    required this.provider,
    required this.link,
  });

  factory CourseModel.fromJson(Map<String, dynamic> json) =>
      _$CourseModelFromJson(json);
  Map<String, dynamic> toJson() => _$CourseModelToJson(this);

  CourseModel copyWith({
    String? id,
    String? title,
    String? provider,
    String? link,
  }) {
    return CourseModel(
      id: id ?? this.id,
      title: title ?? this.title,
      provider: provider ?? this.provider,
      link: link ?? this.link,
    );
  }
}
