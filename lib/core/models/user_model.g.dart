// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserModel _$UserModelFromJson(Map<String, dynamic> json) => UserModel(
  uid: json['uid'] as String,
  displayName: json['displayName'] as String,
  email: json['email'] as String,
  institution: json['institution'] as String,
  major: json['major'] as String,
  interests: (json['interests'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  graduationYear: (json['graduationYear'] as num?)?.toInt(),
  createdAt: DateTime.parse(json['createdAt'] as String),
  lastActive: DateTime.parse(json['lastActive'] as String),
);

Map<String, dynamic> _$UserModelToJson(UserModel instance) => <String, dynamic>{
  'uid': instance.uid,
  'displayName': instance.displayName,
  'email': instance.email,
  'institution': instance.institution,
  'major': instance.major,
  'interests': instance.interests,
  'graduationYear': instance.graduationYear,
  'createdAt': instance.createdAt.toIso8601String(),
  'lastActive': instance.lastActive.toIso8601String(),
};
