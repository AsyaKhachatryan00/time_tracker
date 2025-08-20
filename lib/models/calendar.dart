class Calendar {
  final String id;
  final String title;
  final DateTime date;

  Calendar({required this.id, required this.title, required this.date});

  factory Calendar.fromJson(Map<String, dynamic> json) => Calendar(
    id: json['id'],
    title: json['title'],
    date: DateTime.parse(json['date'] as String),
  );
}
