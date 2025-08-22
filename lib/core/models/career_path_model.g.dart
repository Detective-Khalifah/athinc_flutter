// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'career_path_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CareerPathModel _$CareerPathModelFromJson(Map<String, dynamic> json) =>
    CareerPathModel(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      typicalRoles: (json['typicalRoles'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      requiredSkills: (json['requiredSkills'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      recommendedCourses: (json['recommendedCourses'] as List<dynamic>)
          .map((e) => CourseModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CareerPathModelToJson(CareerPathModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'typicalRoles': instance.typicalRoles,
      'requiredSkills': instance.requiredSkills,
      'recommendedCourses': instance.recommendedCourses,
    };

CourseModel _$CourseModelFromJson(Map<String, dynamic> json) => CourseModel(
  id: json['id'] as String,
  title: json['title'] as String,
  provider: json['provider'] as String,
  link: json['link'] as String,
);

Map<String, dynamic> _$CourseModelToJson(CourseModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'provider': instance.provider,
      'link': instance.link,
    };
