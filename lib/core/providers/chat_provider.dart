import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/chat_message_model.dart';
import '../services/chat_service.dart';
import 'auth_provider.dart';

part 'chat_provider.g.dart';

@riverpod
class Chat extends _$Chat {
  @override
  ChatState build() {
    return const ChatState();
  }

  Future<void> sendMessage(String message) async {
    // Get current user ID
    final currentUser = ref.read(currentUserProvider).value;
    if (currentUser == null) return;

    // Add user message to state
    final userMessage = ChatMessageModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      uid: currentUser.uid,
      text: message,
      role: 'user',
      createdAt: DateTime.now(),
      source: 'user',
    );

    state = state.copyWith(
      messages: [...state.messages, userMessage],
      isLoading: true,
    );

    try {
      // Send message to Portia service
      final response = await ref
          .read(chatServiceProvider)
          .sendMessage(uid: currentUser.uid, message: message);

      // Add assistant response to state
      final assistantMessage = ChatMessageModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        uid: currentUser.uid,
        text: response.text,
        role: 'assistant',
        createdAt: DateTime.now(),
        source: response.source,
        metadata: response.metadata,
      );

      state = state.copyWith(
        messages: [...state.messages, assistantMessage],
        isLoading: false,
      );
    } catch (e) {
      // Handle error
      final errorMessage = ChatMessageModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        uid: currentUser.uid,
        text:
            'Sorry, I\'m having trouble connecting right now. Please try again later.',
        role: 'assistant',
        createdAt: DateTime.now(),
        source: 'fallback',
        metadata: {'error': e.toString()},
      );

      state = state.copyWith(
        messages: [...state.messages, errorMessage],
        isLoading: false,
      );
    }
  }

  Future<void> loadChatHistory() async {
    try {
      final currentUser = ref.read(currentUserProvider).value;
      if (currentUser == null) return;

      final messagesStream = ref
          .read(chatServiceProvider)
          .getChatHistory(currentUser.uid);
      await for (final messages in messagesStream) {
        state = state.copyWith(messages: messages);
      }
    } catch (e) {
      // Handle error silently for now
    }
  }

  Future<void> handleQuickAction(Map<String, dynamic> action) async {
    final actionType = action['type'];
    final payload = action['payload'];

    switch (actionType) {
      case 'add_to_goals':
        // TODO: Add to user goals
        break;
      case 'bookmark_course':
        // TODO: Bookmark course
        break;
      case 'apply_internship':
        // TODO: Apply to internship
        break;
      case 'generate_plan':
        // TODO: Generate career plan
        break;
      default:
        // Handle unknown action
        break;
    }
  }

  void clearChat() {
    state = state.copyWith(messages: []);
  }
}

class ChatState {
  final List<ChatMessageModel> messages;
  final bool isLoading;

  const ChatState({this.messages = const [], this.isLoading = false});

  ChatState copyWith({List<ChatMessageModel>? messages, bool? isLoading}) {
    return ChatState(
      messages: messages ?? this.messages,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}
