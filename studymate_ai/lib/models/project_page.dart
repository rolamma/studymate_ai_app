class ProjectPage {
  final String id;
  final String title;
  final List<Map<String, dynamic>> messages;

  ProjectPage({required this.id, required this.title, required this.messages});

  factory ProjectPage.fromJson(Map<String, dynamic> json) {
    return ProjectPage(
      id: json['id'],
      title: json['title'],
      messages: List<Map<String, dynamic>>.from(json['messages']),
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'title': title, 'messages': messages};
  }
}
