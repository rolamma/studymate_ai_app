import 'dart:convert';
import 'package:http/http.dart' as http;

class AIService {
  // 🔗 رابط Firebase Function (نعدله لاحقًا بالضبط)
  static const String _url =
      'https://us-central1-YOUR_PROJECT_ID.cloudfunctions.net/chatAI';

  static Future<String> generate({
    required String userMessage,
    String level = 'Easy',
  }) async {
    try {
      final response = await http.post(
        Uri.parse(_url),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'message':
              'اشرح النص التالي بمستوى $level، ثم لخصه، ثم أنشئ أسئلة مراجعة:\n\n$userMessage',
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(utf8.decode(response.bodyBytes));
        return data['reply'];
      } else {
        return '❌ خطأ من الخادم (${response.statusCode})';
      }
    } catch (e) {
      return 'جالس ابحث لك انتظر ثواني';
    }
  }
}
