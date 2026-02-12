class Category {
  final String id;
  final String name;
  final String type;
  final String icon;
  final String color;

  Category({
    required this.id,
    required this.name,
    required this.type,
    required this.icon,
    required this.color,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'type': type,
    'icon': icon,
    'color': color,
  };

  factory Category.fromJson(Map<String, dynamic> json) => Category(
    id: json['id'],
    name: json['name'],
    type: json['type'],
    icon: json['icon'] ?? '💰',
    color: json['color'] ?? '#4CAF50',
  );
}
