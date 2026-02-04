
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project/core/services/api_service.dart';
import 'chat_state.dart';
import '../model/message_model.dart';

class ChatCubit extends Cubit<ChatState> {
  final ApiService _apiService = ApiService();

  ChatCubit() : super(ChatLoaded([]));

  Future<void> sendMessage(String text) async {
    if (text.trim().isEmpty) return;

    final currentState = state as ChatLoaded;

    // 1. Add User Message immediately
    final updatedMessages = List<MessageModel>.from(currentState.messages)
      ..add(MessageModel(text: text, isUser: true));

    emit(ChatLoaded(updatedMessages));

    // 2. Call API
    try {
      final response = await _apiService.chat(text);
      
      final botReply = response['response'] ?? 'Sorry, I did not understand that.';
      
      // Add Bot Message
      final botMessages = List<MessageModel>.from(updatedMessages)
        ..add(MessageModel(text: botReply, isUser: false));

      emit(ChatLoaded(botMessages));

    } catch (e) {
      // Handle Error
      final errorMessages = List<MessageModel>.from(updatedMessages)
        ..add(MessageModel(text: "Error connecting to chatbot: $e", isUser: false));
      emit(ChatLoaded(errorMessages));
    }
  }
}
