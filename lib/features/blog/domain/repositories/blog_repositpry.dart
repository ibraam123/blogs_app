import 'dart:io';

import 'package:blogs_app/features/blog/domain/entities/blog_entity.dart';
import 'package:fpdart/fpdart.dart';

import '../../../../core/errors.dart';

abstract interface class BlogRepository {
  Future<Either<Failure, Blog>> addBlog({
    required File image,
    required String title,
    required String description,
    required String postedId,
    required List<String> tags,
  });
  Future<Either<Failure, List<Blog>>> getBlogs();
  Future<Either<Failure, Blog>> getBlogById(String id);
  Future<Either<Failure, void>> deleteBlog(String id);
}
