import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'chat_state.dart';

class ChatCubit extends Cubit<ChatState> {
  ChatCubit()
    : super(
        ChatLoaded([
          ChatMessage(
            text: '👋 ارفعي PDF أو صورة أو اكتبي سؤالك',
            isUser: false,
          ),
        ], isLoading: false),
      );

  final List<ChatMessage> _messages = [];

  Future<void> sendMessage({
    String? text,
    File? file,
    String level = 'Easy',
  }) async {
    if ((text == null || text.trim().isEmpty) && file == null) return;

    String userInput = '';

    // ===== رسالة المستخدم =====
    if (text != null && text.trim().isNotEmpty) {
      userInput = text.trim();
      _messages.add(ChatMessage(text: userInput, isUser: true));
    }

    if (file != null) {
      final fileName = file.path.split('/').last;
      userInput = 'ملف باسم $fileName';

      _messages.add(
        ChatMessage(text: '📎 تم رفع ملف: $fileName', isUser: true),
      );
    }

    emit(ChatLoaded(List.from(_messages), isLoading: true));

    // ===== محاكاة الذكاء الاصطناعي =====
    await Future.delayed(const Duration(seconds: 1));

    final reply = _generateSmartReply(userInput);

    _messages.add(ChatMessage(text: reply, isUser: false));
    emit(ChatLoaded(List.from(_messages), isLoading: false));
  }

  // 🔹 منطق الردود الذكية (Simulation AI)
  String _generateSmartReply(String input) {
    final text = input.toLowerCase();

    if (text.contains('قانون نيوتن الاول') || text.contains('نيوتن الاول')) {
      return '''
📘 **قانون نيوتن الأول (قانون القصور الذاتي):**

ينص على أن:
"يبقى الجسم على حالته من السكون أو الحركة المنتظمة في خط مستقيم ما لم تؤثر عليه قوة خارجية."

🔹 **الشرح:**
الأجسام لا تغيّر حالتها من تلقاء نفسها، بل تحتاج إلى قوة خارجية.

🔹 **مثال:**
عند توقف السيارة فجأة، يستمر جسم الراكب في الحركة للأمام.
''';
    }

    if (text.contains('ملف')) {
      return '''
📄 **تم استلام الملف بنجاح**

سيقوم النظام عند الربط الفعلي بالذكاء الاصطناعي بـ:
- تلخيص محتوى الملف
- استخراج النقاط المهمة
- إنشاء أسئلة مراجعة

(هذا نموذج محاكاة ذكي للعرض الأكاديمي)
''';
    }

    return '''
🤖 **StudyMate AI**

سؤالك مهم 👍  
حالياً يدعم النظام بعض المفاهيم الدراسية مثل:
- قانون نيوتن الأول
- أساسيات الفيزياء

وسيتم توسيع الذكاء الاصطناعي مستقبلاً ليشمل جميع المواد.
''';
  }
}
