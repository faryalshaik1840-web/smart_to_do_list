enum TaskCategory { work, personal, other }

class Task {
  String id;
  String title;
  String description;
  DateTime? reminderTime;
  bool isCompleted;
  TaskCategory category;

  Task({
    required this.id,
    required this.title,
    this.description = '',
    this.reminderTime,
    this.isCompleted = false,
    this.category = TaskCategory.other,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'description': description,
        'reminderTime': reminderTime?.toIso8601String(),
        'isCompleted': isCompleted,
        'category': category.index,
      };

  factory Task.fromJson(Map<String, dynamic> json) => Task(
        id: json['id'],
        title: json['title'],
        description: json['description'],
        reminderTime: json['reminderTime'] != null ? DateTime.parse(json['reminderTime']) : null,
        isCompleted: json['isCompleted'],
        category: TaskCategory.values[json['category'] ?? 2],
      );
}