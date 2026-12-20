class Task {
  final int id;
  final String title;
  final String? description;
  final DateTime reminderTime;
  bool isCompleted;   // ← شلنا final

  Task({
    required this.id,
    required this.title,
    this.description,
    required this.reminderTime,
    this.isCompleted = false,
  });

  // ← جديد: من مهمة لـ Map، عشان Hive يخزنها
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'reminderTime': reminderTime,
      'isCompleted': isCompleted,
    };
  }

  // ← جديد: من Map لمهمة، لما نقرأ من Hive
  factory Task.fromMap(Map map) {
    return Task(
      id: map['id'],
      title: map['title'],
      description: map['description'],
      reminderTime: map['reminderTime'],
      isCompleted: map['isCompleted'] ?? false,
    );
  }
}