class ThemeModel {
  final int id;
  final int phaseId;
  final String? title;
  final String? description;

  ThemeModel({required this.id, required this.phaseId, this.title, this.description});

  factory ThemeModel.fromJson(Map<String, dynamic> json) => ThemeModel(
        id: json['id'],
        phaseId: json['phase_id'],
        title: json['title'],
        description: json['description'],
      );
}
