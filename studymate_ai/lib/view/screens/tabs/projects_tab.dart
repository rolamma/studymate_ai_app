import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../viewmodel/cubits/projects_cubit.dart';
import '../../../viewmodel/cubits/chat_cubit.dart';
import '../chat/chat_view.dart';

class ProjectsTab extends StatelessWidget {
  const ProjectsTab({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text('Projects')),
      body: BlocBuilder<ProjectsCubit, ProjectsState>(
        builder: (context, state) {
          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // اسم المشروع
                TextField(
                  controller: controller,
                  decoration: const InputDecoration(
                    hintText: 'اسم المشروع',
                    border: OutlineInputBorder(),
                  ),
                ),

                const SizedBox(height: 10),

                // زر إنشاء مشروع
                SizedBox(
                  width: double.infinity,
                  height: 45,
                  child: ElevatedButton(
                    onPressed: () {
                      context.read<ProjectsCubit>().createProject(
                        controller.text,
                      );
                      controller.clear();
                    },
                    child: const Text('Create Project'),
                  ),
                ),

                const SizedBox(height: 20),

                // قائمة المشاريع
                Expanded(
                  child: state.projects.isEmpty
                      ? const Center(child: Text('لا يوجد مشاريع'))
                      : ListView.builder(
                          itemCount: state.projects.length,
                          itemBuilder: (context, i) {
                            final project = state.projects[i];

                            return Card(
                              child: ListTile(
                                leading: const Icon(Icons.folder_open_outlined),
                                title: Text(project.name),
                                subtitle: const Text('Tap to open chat'),
                                onTap: () {
                                  // 🔥 هنا الربط المهم
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => BlocProvider(
                                        create: (_) => ChatCubit(),
                                        child: ChatView(
                                          projectName: project.name,
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
