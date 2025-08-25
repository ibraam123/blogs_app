class Blog {
  final String id;
  final String posterId;
  final String? posterName;
  final String title;
  final String content;
  final String imageUrl; // Can be empty string initially
  final List<String> topics;
  final DateTime updatedAt;

  Blog({
    this.posterName,
    required this.id,
    required this.posterId,
    required this.title,
    required this.content,
    required this.imageUrl, // Accepts empty string
    required this.topics,
    required this.updatedAt,
  });
}