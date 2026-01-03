import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:file_picker/file_picker.dart';
import 'package:image_picker/image_picker.dart';

import '../../../viewmodel/cubits/chat_cubit.dart';
import '../../../viewmodel/cubits/chat_state.dart';

class ChatView extends StatelessWidget {
  final String projectName;

  const ChatView({super.key, required this.projectName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(projectName)),
      body: Column(
        children: [
          /// ====== الرسائل ======
          Expanded(
            child: BlocBuilder<ChatCubit, ChatState>(
              builder: (context, state) {
                if (state is ChatLoaded) {
                  final messages = state.messages;

                  return Column(
                    children: [
                      Expanded(
                        child: ListView.builder(
                          padding: const EdgeInsets.all(12),
                          itemCount: messages.length,
                          itemBuilder: (context, index) {
                            final msg = messages[index];
                            final isUser = msg.isUser;

                            return Align(
                              alignment: isUser
                                  ? Alignment.centerRight
                                  : Alignment.centerLeft,
                              child: Container(
                                margin: const EdgeInsets.symmetric(vertical: 6),
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: isUser
                                      ? const Color(
                                          0xFF3F51B5,
                                        ).withOpacity(0.15)
                                      : Colors.grey.withOpacity(0.12),
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: Text(
                                  msg.text,
                                  textAlign: isUser
                                      ? TextAlign.right
                                      : TextAlign.left,
                                ),
                              ),
                            );
                          },
                        ),
                      ),

                      /// ====== لودينق ======
                      if (state.isLoading)
                        const Padding(
                          padding: EdgeInsets.all(8),
                          child: CircularProgressIndicator(),
                        ),
                    ],
                  );
                }

                return const Center(child: CircularProgressIndicator());
              },
            ),
          ),

          /// ====== الإدخال ======
          const _ChatInput(),
        ],
      ),
    );
  }
}

class _ChatInput extends StatefulWidget {
  const _ChatInput();

  @override
  State<_ChatInput> createState() => _ChatInputState();
}

class _ChatInputState extends State<_ChatInput> {
  final TextEditingController controller = TextEditingController();
  final ImagePicker picker = ImagePicker();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  /// إرسال نص
  void sendText() {
    final text = controller.text.trim();
    if (text.isEmpty) return;

    context.read<ChatCubit>().sendMessage(text: text);
    controller.clear();
  }

  /// رفع PDF
  Future<void> pickPdf() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
    );

    if (result != null && result.files.single.path != null) {
      final file = File(result.files.single.path!);
      context.read<ChatCubit>().sendMessage(file: file);
    }
  }

  /// رفع صورة
  Future<void> pickImage() async {
    final image = await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      context.read<ChatCubit>().sendMessage(file: File(image.path));
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
        child: Row(
          children: [
            /// 📎 PDF
            IconButton(icon: const Icon(Icons.attach_file), onPressed: pickPdf),

            /// 🖼 صورة
            IconButton(icon: const Icon(Icons.image), onPressed: pickImage),

            /// حقل الكتابة
            Expanded(
              child: TextField(
                controller: controller,
                onSubmitted: (_) => sendText(),
                decoration: const InputDecoration(
                  hintText: 'اكتب رسالتك...',
                  border: OutlineInputBorder(),
                ),
              ),
            ),

            const SizedBox(width: 8),

            /// إرسال
            IconButton(onPressed: sendText, icon: const Icon(Icons.send)),
          ],
        ),
      ),
    );
  }
}
