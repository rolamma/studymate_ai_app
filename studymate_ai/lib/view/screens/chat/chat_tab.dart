import 'package:flutter/material.dart';
import 'chat_view.dart';

class ChatTab extends StatelessWidget {
  const ChatTab({super.key});

  @override
  Widget build(BuildContext context) {
    return const ChatView(projectName: 'StudyMate Chat');
  }
}
