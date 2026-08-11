class Project {
  final String name;
  final String description;
  final List<String> tags;
  final String? githubUrl;
  final String? demoUrl;

  const Project({
    required this.name,
    required this.description,
    required this.tags,
    this.githubUrl,
    this.demoUrl,
  });
}
