import 'package:blogs_app/features/blog/domain/entities/blog_entity.dart';

class BlogModel extends Blog {
  BlogModel({
    super.posterName,
    required super.id,
    required super.posterId,
    required super.title,
    required super.content,
    required super.imageUrl,
    required super.topics,
    required super.updatedAt,
  });

  factory BlogModel.fromJson(Map<String, dynamic> json) {
    return BlogModel(
      id: json['id'] ?? '',
      posterId: json['poster_id'] ?? '', // Handle null
      title: json['title'] ?? '', // Handle null
      content: json['content'] ?? '', // Handle null
      imageUrl: json['image_url'] ?? '', // Handle null - this is the main fix
      topics: List<String>.from(json['topics'] ?? []), // Handle null
      updatedAt: DateTime.parse(json['updated_at'] ?? DateTime.now().toIso8601String()), // Handle null
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'poster_id': posterId,
      'title': title,
      'content': content,
      'image_url': imageUrl.isEmpty ? null : imageUrl, // Return null if empty
      'topics': topics,
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  BlogModel copyWith({
    String? id,
    String? posterId,
    String? title,
    String? content,
    String? imageUrl,
    List<String>? topics,
    DateTime? updatedAt,
    String? posterName,
  }){
    return BlogModel(
      id: id ?? this.id,
      posterName: posterName ?? this.posterName,
      posterId: posterId ?? this.posterId,
      title: title ?? this.title,
      content: content ?? this.content,
      imageUrl: imageUrl ?? this.imageUrl,
      topics: topics ?? this.topics,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}