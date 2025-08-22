import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/chat_message_model.dart';
import '../constants/app_constants.dart';

part 'chat_service.g.dart';

class ChatService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final Dio _dio = Dio();

  // Send message to Portia and save to Firestore
  Future<ChatMessageModel> sendMessage({
    required String uid,
    required String message,
    Map<String, dynamic>? context,
  }) async {
    try {
      // Send to Portia backend
      final response = await _dio.post(
        '${AppConstants.baseUrl}${AppConstants.chatEndpoint}',
        data: {'uid': uid, 'message': message, 'context': context},
      );

      final portiaResponse = response.data;
      final assistantMessage =
          portiaResponse['reply'] ?? 'Sorry, I could not process your request.';
      final metadata = portiaResponse['metadata'] ?? {};

      // Save user message
      final userMessage = await _saveMessage(
        uid: uid,
        role: 'user',
        text: message,
        source: 'user',
      );

      // Save assistant message
      final assistantMessageModel = await _saveMessage(
        uid: uid,
        role: 'assistant',
        text: assistantMessage,
        source: 'portia',
        metadata: metadata,
      );

      return assistantMessageModel;
    } catch (e) {
      // Fallback response if Portia is unavailable
      final fallbackMessage = await _saveMessage(
        uid: uid,
        role: 'assistant',
        text:
            'I apologize, but I\'m currently experiencing technical difficulties. Please try again later.',
        source: 'fallback',
        metadata: {'error': e.toString()},
      );

      return fallbackMessage;
    }
  }

  // Save message to Firestore
  Future<ChatMessageModel> _saveMessage({
    required String uid,
    required String role,
    required String text,
    required String source,
    Map<String, dynamic>? metadata,
  }) async {
    try {
      final messageData = {
        'uid': uid,
        'role': role,
        'text': text,
        'createdAt': Timestamp.now(),
        'source': source,
        'metadata': metadata,
      };

      final docRef = await _firestore
          .collection(AppConstants.chatCollection)
          .doc(uid)
          .collection('messages')
          .add(messageData);

      return ChatMessageModel(
        id: docRef.id,
        uid: uid,
        role: role,
        text: text,
        createdAt: DateTime.now(),
        source: source,
        metadata: metadata,
      );
    } catch (e) {
      throw Exception('Failed to save message: $e');
    }
  }

  // Get chat history for a user
  Stream<List<ChatMessageModel>> getChatHistory(String uid) {
    return _firestore
        .collection(AppConstants.chatCollection)
        .doc(uid)
        .collection('messages')
        .orderBy('createdAt', descending: true)
        .limit(50)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => ChatMessageModel.fromFirestore(doc))
              .toList()
              .reversed
              .toList(),
        );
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
}

@riverpod
ChatService chatService(ChatServiceRef ref) {
  return ChatService();
}
