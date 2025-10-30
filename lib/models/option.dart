class Option {
  final int id;
  final String text;
  final bool isCorrect;

  Option({required this.id, required this.text, required this.isCorrect});

  factory Option.fromJson(Map<String, dynamic> json) => Option(
        id: json['id'],
        text: json['text'] ?? '',
        isCorrect: json['is_correct'] ?? false,
      );
}
