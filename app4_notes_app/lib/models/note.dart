class Note {
  final String id;
  final String title;
  final String content;
  final bool isTask;
  final bool isDone;
  final DateTime updatedAt;

  const Note({
    required this.id,
    required this.title,
    required this.content,
    required this.isTask,
    required this.isDone,
    required this.updatedAt,
  });

  Note copyWith({
    String? title,
    String? content,
    bool? isTask,
    bool? isDone,
    DateTime? updatedAt,
  }) {
    return Note(
      id: id,
      title: title ?? this.title,
      content: content ?? this.content,
      isTask: isTask ?? this.isTask,
      isDone: isDone ?? this.isDone,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toMap() => {
    'id': id,
    'title': title,
    'content': content,
    'isTask': isTask,
    'isDone': isDone,
    'updatedAt': updatedAt.toIso8601String(),
  };

  factory Note.fromMap(Map<String, dynamic> map) {
    return Note(
      id: map['id'] as String,
      title: map['title'] as String,
      content: map['content'] as String,
      isTask: map['isTask'] as bool,
      isDone: map['isDone'] as bool,
      updatedAt: DateTime.parse(map['updatedAt'] as String),
    );
  }
}