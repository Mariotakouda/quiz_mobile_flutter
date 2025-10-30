import 'option.dart';

class Question {
  final int id;
  final int themeId;
  final String text;
  final List<Option> options;

  Question({required this.id, required this.themeId, required this.text, required this.options});

  factory Question.fromJson(Map<String, dynamic> json) {
    var opts = (json['options'] as List<dynamic>?) ?? [];
    return Question(
      id: json['id'],
      themeId: json['theme_id'],
      text: json['text'] ?? '',
      options: opts.map((o) => Option.fromJson(o)).toList(),
    );
  }
}
