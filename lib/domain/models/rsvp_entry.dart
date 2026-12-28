class RsvpEntry {
  const RsvpEntry({
    required this.id,
    required this.name,
    required this.attending,
    required this.guests,
    required this.beverage,
    required this.note,
    required this.createdAt,
  });

  final String id;
  final String name;
  final bool attending;
  final int guests;
  final String beverage;
  final String note;
  final DateTime createdAt;

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'attending': attending,
    'guests': guests,
    'beverage': beverage,
    'note': note,
    'createdAt': createdAt.toIso8601String(),
  };

  Map<String, dynamic> toFirestore() => {
    'name': name,
    'attending': attending,
    'guests': guests,
    'beverage': beverage,
    'note': note,
    'createdAt': createdAt.millisecondsSinceEpoch,
  };

  factory RsvpEntry.fromJson(Map<String, dynamic> json) => RsvpEntry(
    id: json['id'] as String? ?? '',
    name: json['name'] as String? ?? '',
    attending: json['attending'] as bool? ?? true,
    guests: (json['guests'] as num?)?.toInt() ?? 1,
    beverage: json['beverage'] as String? ?? 'Birra rubia',
    note: json['note'] as String? ?? '',
    createdAt:
        DateTime.tryParse(json['createdAt'] as String? ?? '') ?? DateTime.now(),
  );

  factory RsvpEntry.fromFirestore(String id, Map<String, dynamic> data) {
    final rawCreated = data['createdAt'];
    DateTime parsedDate;
    if (rawCreated is int) {
      parsedDate = DateTime.fromMillisecondsSinceEpoch(rawCreated);
    } else if (rawCreated is String) {
      parsedDate = DateTime.tryParse(rawCreated) ?? DateTime.now();
    } else {
      parsedDate = DateTime.now();
    }
    return RsvpEntry(
      id: id,
      name: data['name'] as String? ?? '',
      attending: data['attending'] as bool? ?? true,
      guests: (data['guests'] as num?)?.toInt() ?? 1,
      beverage: data['beverage'] as String? ?? 'Birra rubia',
      note: data['note'] as String? ?? '',
      createdAt: parsedDate,
    );
  }
}
