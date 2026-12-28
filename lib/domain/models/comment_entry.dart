class CommentEntry {
  const CommentEntry({
    required this.id,
    required this.author,
    required this.message,
    required this.emoji,
    required this.likes,
    required this.createdAt,
  });

  final String id;
  final String author;
  final String message;
  final String emoji;
  final int likes;
  final DateTime createdAt;

  CommentEntry copyWith({int? likes}) => CommentEntry(
    id: id,
    author: author,
    message: message,
    emoji: emoji,
    likes: likes ?? this.likes,
    createdAt: createdAt,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'author': author,
    'message': message,
    'emoji': emoji,
    'likes': likes,
    'createdAt': createdAt.toIso8601String(),
  };

  Map<String, dynamic> toFirestore() => {
    'author': author,
    'message': message,
    'emoji': emoji,
    'likes': likes,
    'createdAt': createdAt.millisecondsSinceEpoch,
  };

  factory CommentEntry.fromJson(Map<String, dynamic> json) => CommentEntry(
    id: json['id'] as String? ?? '',
    author: json['author'] as String? ?? '',
    message: json['message'] as String? ?? '',
    emoji: json['emoji'] as String? ?? '🍺',
    likes: (json['likes'] as num?)?.toInt() ?? 0,
    createdAt:
        DateTime.tryParse(json['createdAt'] as String? ?? '') ?? DateTime.now(),
  );

  factory CommentEntry.fromFirestore(String id, Map<String, dynamic> data) {
    final rawCreated = data['createdAt'];
    DateTime parsedDate;
    if (rawCreated is int) {
      parsedDate = DateTime.fromMillisecondsSinceEpoch(rawCreated);
    } else if (rawCreated is String) {
      parsedDate = DateTime.tryParse(rawCreated) ?? DateTime.now();
    } else {
      parsedDate = DateTime.now();
    }
    return CommentEntry(
      id: id,
      author: data['author'] as String? ?? '',
      message: data['message'] as String? ?? '',
      emoji: data['emoji'] as String? ?? '🍺',
      likes: (data['likes'] as num?)?.toInt() ?? 0,
      createdAt: parsedDate,
    );
  }
}
