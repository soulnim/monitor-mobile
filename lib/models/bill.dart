class Bill {
  final String id;
  final String userId;
  final String name;
  final double amount;
  final DateTime dueDate;
  final String frequency;
  final bool paid;
  final DateTime createdAt;

  Bill({
    required this.id,
    required this.userId,
    required this.name,
    required this.amount,
    required this.dueDate,
    required this.frequency,
    required this.paid,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'userId': userId,
    'name': name,
    'amount': amount,
    'dueDate': dueDate.toIso8601String(),
    'frequency': frequency,
    'paid': paid,
    'createdAt': createdAt.toIso8601String(),
  };

  factory Bill.fromJson(Map<String, dynamic> json) => Bill(
    id: json['id'],
    userId: json['userId'],
    name: json['name'],
    amount: json['amount'].toDouble(),
    dueDate: DateTime.parse(json['dueDate']),
    frequency: json['frequency'] ?? 'once',
    paid: json['paid'] ?? false,
    createdAt: DateTime.parse(json['createdAt']),
  );

  Bill copyWith({
    String? id,
    String? userId,
    String? name,
    double? amount,
    DateTime? dueDate,
    String? frequency,
    bool? paid,
    DateTime? createdAt,
  }) => Bill(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    name: name ?? this.name,
    amount: amount ?? this.amount,
    dueDate: dueDate ?? this.dueDate,
    frequency: frequency ?? this.frequency,
    paid: paid ?? this.paid,
    createdAt: createdAt ?? this.createdAt,
  );
}
