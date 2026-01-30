/// Task entity
class Task {
  final String id;
  final String title;
  final DateTime? time;
  final bool isCompleted;

  const Task({
    required this.id,
    required this.title,
    this.time,
    this.isCompleted = false,
  });

  Task copyWith({
    String? id,
    String? title,
    DateTime? time,
    bool? isCompleted,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      time: time ?? this.time,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}
