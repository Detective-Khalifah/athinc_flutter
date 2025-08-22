import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:json_annotation/json_annotation.dart';

part 'chat_message_model.g.dart';

@JsonSerializable()
class ChatMessageModel {
  final String id;
  final String uid;
  final String role; // "user" or "assistant"
  final String text;
  final DateTime createdAt;
  final String source; // "portia", "curated", or "fallback"
  final Map<String, dynamic>? metadata;

  const ChatMessageModel({
    required this.id,
    required this.uid,
    required this.role,
    required this.text,
    required this.createdAt,
    required this.source,
    this.metadata,
  });

  factory ChatMessageModel.fromJson(Map<String, dynamic> json) =>
      _$ChatMessageModelFromJson(json);
  Map<String, dynamic> toJson() => _$ChatMessageModelToJson(this);

  factory ChatMessageModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return ChatMessageModel(
      id: doc.id,
      uid: data['uid'] ?? '',
      role: data['role'] ?? '',
      text: data['text'] ?? '',
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      source: data['source'] ?? '',
      metadata: data['metadata'],
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'uid': uid,
      'role': role,
      'text': text,
      'createdAt': Timestamp.fromDate(createdAt),
      'source': source,
      'metadata': metadata,
    };
  }

  ChatMessageModel copyWith({
    String? id,
    String? uid,
    String? role,
    String? text,
    DateTime? createdAt,
    String? source,
    Map<String, dynamic>? metadata,
  }) {
    return ChatMessageModel(
      id: id ?? this.id,
      uid: uid ?? this.uid,
      role: role ?? this.role,
      text: text ?? this.text,
      createdAt: createdAt ?? this.createdAt,
      source: source ?? this.source,
      metadata: metadata ?? this.metadata,
    );
  }
}
