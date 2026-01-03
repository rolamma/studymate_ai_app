import 'project_page.dart';

class Project {
  final String id;
  final String name;
  final DateTime createdAt;
  final List<ProjectPage> pages;

  Project({
    required this.id,
    required this.name,
    required this.createdAt,
    required this.pages,
  });

  factory Project.fromJson(Map<String, dynamic> json) {
    return Project(
      id: json['id'],
      name: json['name'],
      createdAt: DateTime.parse(json['createdAt']),
      pages: (json['pages'] as List)
          .map((e) => ProjectPage.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'createdAt': createdAt.toIso8601String(),
      'pages': pages.map((e) => e.toJson()).toList(),
    };
  }
}
