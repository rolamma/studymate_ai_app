import 'dart:convert';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../models/project.dart';
import '../../models/project_page.dart';

class ProjectsState {
  final List<Project> projects;
  const ProjectsState({required this.projects});
}

class ProjectsCubit extends Cubit<ProjectsState> {
  ProjectsCubit() : super(const ProjectsState(projects: [])) {
    _load();
  }

  static const _key = 'projects_storage';

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    if (raw == null) return;

    final decoded = jsonDecode(raw) as List;
    final list = decoded.map((e) => Project.fromJson(e)).toList();
    emit(ProjectsState(projects: list));
  }

  Future<void> _save(List<Project> list) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _key,
      jsonEncode(list.map((e) => e.toJson()).toList()),
    );
  }

  Future<void> createProject(String name) async {
    final project = Project(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      name: name,
      createdAt: DateTime.now(),
      pages: [
        ProjectPage(
          id: 'intro',
          title: 'Introduction',
          messages: [
            {
              'role': 'ai',
              'text': 'مرحبًا 👋 ابدأ برفع الملفات أو اسألني عن دراستك',
            },
          ],
        ),
      ],
    );

    final updated = [project, ...state.projects];
    emit(ProjectsState(projects: updated));
    await _save(updated);
  }

  Future<void> updateProject(Project project) async {
    final updated = state.projects
        .map((p) => p.id == project.id ? project : p)
        .toList();

    emit(ProjectsState(projects: updated));
    await _save(updated);
  }
}
