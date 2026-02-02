

import 'package:flutter_bloc/flutter_bloc.dart';
import 'chat_state.dart';
import '../model/message_model.dart';

class ChatCubit extends Cubit<ChatState> {
  ChatCubit() : super(ChatLoaded([]));

  void sendMessage(String text) {
    if (text.trim().isEmpty) return;

    final currentState = state as ChatLoaded;

    final updatedMessages = List<MessageModel>.from(currentState.messages)
      ..add(MessageModel(text: text, isUser: true));

    emit(ChatLoaded(updatedMessages));

    Future.delayed(const Duration(seconds: 1), () {
      final botReply = getBotReply(text);

      final botMessages = List<MessageModel>.from(updatedMessages)
        ..add(MessageModel(text: botReply, isUser: false));

      emit(ChatLoaded(botMessages));
    });
  }


  String getBotReply(String question) {
    final q = question.trim().toLowerCase();

    if (q.contains('زحمة') || q.contains('ازدحام')) {
      return 'أكتر وقت كان فيه زحمة من 6 لـ 8 مساءً';
    }
    if (q.contains('اهلا') || q.contains('عرفني')) {
      return 'أهلاً 👋 أنا شات بوت الاستور';

    }

    if (q.contains('سيكشن') || q.contains('قسم')) {
      return 'قسم الرجالي هو أكتر قسم عليه حركة';
    }

    if (q.contains('ساعة') || q.contains('وقت')) {
      return 'أعلى معدل دخول كان الساعة 7 مساءً';
    }

    if (q.contains('تقرير')) {
      return '''
📊 تقرير الاستور:
- أكتر وقت زحمة: 6 - 8 مساءً
- أكتر قسم زيارة: الخضروات
- أقل وقت زحمة: 10 صباحًا
''';
    }

    return 'معلش، ممكن توضّح سؤالك أكتر؟';
  }
}
