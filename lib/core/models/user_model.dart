import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:json_annotation/json_annotation.dart';

part 'user_model.g.dart';

@JsonSerializable()
class UserModel {
  final String uid;
  final String displayName;
  final String email;
  final String institution;
  final String major;
  final List<String> interests;
  final int? graduationYear;
  final DateTime createdAt;
  final DateTime lastActive;

  const UserModel({
    required this.uid,
    required this.displayName,
    required this.email,
    required this.institution,
    required this.major,
    required this.interests,
    this.graduationYear,
    required this.createdAt,
    required this.lastActive,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);
  Map<String, dynamic> toJson() => _$UserModelToJson(this);

  factory UserModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return UserModel(
      uid: doc.id,
      displayName: data['displayName'] ?? '',
      email: data['email'] ?? '',
      institution: data['institution'] ?? '',
      major: data['major'] ?? '',
      interests: List<String>.from(data['interests'] ?? []),
      graduationYear: data['graduationYear'],
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      lastActive: (data['lastActive'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'displayName': displayName,
      'email': email,
      'institution': institution,
      'major': major,
      'interests': interests,
      'graduationYear': graduationYear,
      'createdAt': Timestamp.fromDate(createdAt),
      'lastActive': Timestamp.fromDate(lastActive),
    };
  }

  UserModel copyWith({
    String? uid,
    String? displayName,
    String? email,
    String? institution,
    String? major,
    List<String>? interests,
    int? graduationYear,
    DateTime? createdAt,
    DateTime? lastActive,
  }) {
    return UserModel(
      uid: uid ?? this.uid,
      displayName: displayName ?? this.displayName,
      email: email ?? this.email,
      institution: institution ?? this.institution,
      major: major ?? this.major,
      interests: interests ?? this.interests,
      graduationYear: graduationYear ?? this.graduationYear,
      createdAt: createdAt ?? this.createdAt,
      lastActive: lastActive ?? this.lastActive,
    );
  }
}
