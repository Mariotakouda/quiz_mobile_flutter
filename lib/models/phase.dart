class Phase {
  final int id;
  final String? title;
  final String? description;

  Phase({required this.id, this.title, this.description});

  factory Phase.fromJson(Map<String, dynamic> json) => Phase(
        id: json['id'],
        title: json['title'],
        description: json['description'],
      );
}
