import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../models/project.dart';
import '../../../models/project_page.dart';
import '../../../viewmodel/cubits/projects_cubit.dart';

class ProjectView extends StatefulWidget {
  final Project project;
  const ProjectView({super.key, required this.project});

  @override
  State<ProjectView> createState() => _ProjectViewState();
}

class _ProjectViewState extends State<ProjectView> {
  int pageIndex = 0;
  final controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final project = widget.project;
    final page = project.pages[pageIndex];

    return Scaffold(
      appBar: AppBar(title: Text(project.name)),
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(child: Text('Pages')),
            ...List.generate(project.pages.length, (i) {
              return ListTile(
                title: Text(project.pages[i].title),
                selected: i == pageIndex,
                onTap: () {
                  setState(() => pageIndex = i);
                  Navigator.pop(context);
                },
              );
            }),
            ListTile(
              leading: const Icon(Icons.add),
              title: const Text('Add Page'),
              onTap: () {
                final newPage = ProjectPage(
                  id: DateTime.now().toString(),
                  title: 'New Page',
                  messages: [],
                );

                setState(() {
                  project.pages.add(newPage);
                  pageIndex = project.pages.length - 1;
                });

                context.read<ProjectsCubit>().updateProject(project);
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: page.messages.map((m) {
                final isAi = m['role'] == 'ai';
                return Align(
                  alignment: isAi
                      ? Alignment.centerLeft
                      : Alignment.centerRight,
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    margin: const EdgeInsets.only(bottom: 8),
                    decoration: BoxDecoration(
                      color: isAi
                          ? Colors.grey.shade200
                          : Theme.of(context).primaryColor,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      m['text'],
                      style: TextStyle(
                        color: isAi ? Colors.black : Colors.white,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          SafeArea(
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.attach_file),
                  onPressed: () {},
                ),
                Expanded(
                  child: TextField(
                    controller: controller,
                    decoration: const InputDecoration(hintText: 'اكتب سؤالك…'),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send),
                  onPressed: () {
                    if (controller.text.isEmpty) return;

                    setState(() {
                      page.messages.add({
                        'role': 'user',
                        'text': controller.text,
                      });
                    });

                    controller.clear();
                    context.read<ProjectsCubit>().updateProject(project);
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
