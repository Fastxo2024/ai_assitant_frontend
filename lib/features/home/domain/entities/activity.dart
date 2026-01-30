/// Activity type
enum ActivityType {
  conversation,
  fileUpload,
  projectCreated,
  taskCompleted,
}

/// Activity entity
class Activity {
  final String id;
  final String title;
  final ActivityType type;
  final String? projectName;
  final DateTime timestamp;

  const Activity({
    required this.id,
    required this.title,
    required this.type,
    this.projectName,
    required this.timestamp,
  });
}
