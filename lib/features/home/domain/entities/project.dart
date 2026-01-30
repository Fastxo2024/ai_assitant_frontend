/// Project entity
class Project {
  final String id;
  final String name;
  final String description;
  final int fileCount;
  final DateTime lastUpdated;

  const Project({
    required this.id,
    required this.name,
    required this.description,
    required this.fileCount,
    required this.lastUpdated,
  });
}
