class Event {
  final String id;
  final String userId;
  final String title;
  final String description;
  final DateTime startDate;
  final DateTime endDate;
  final String? location;
  final DateTime createdAt;

  Event({
    required this.id,
    required this.userId,
    required this.title,
    required this.description,
    required this.startDate,
    required this.endDate,
    this.location,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'userId': userId,
    'title': title,
    'description': description,
    'startDate': startDate.toIso8601String(),
    'endDate': endDate.toIso8601String(),
    'location': location,
    'createdAt': createdAt.toIso8601String(),
  };

  factory Event.fromJson(Map<String, dynamic> json) => Event(
    id: json['id'],
    userId: json['userId'],
    title: json['title'],
    description: json['description'] ?? '',
    startDate: DateTime.parse(json['startDate']),
    endDate: DateTime.parse(json['endDate']),
    location: json['location'],
    createdAt: DateTime.parse(json['createdAt']),
  );
}
