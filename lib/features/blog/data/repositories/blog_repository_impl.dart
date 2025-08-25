import 'dart:io';
import 'dart:developer' as developer;

import 'package:blogs_app/core/errors.dart';
import 'package:blogs_app/features/blog/data/datasources/blog_remote_data_source.dart';
import 'package:blogs_app/features/blog/data/models/blog_model.dart';
import 'package:blogs_app/features/blog/domain/entities/blog_entity.dart';
import 'package:fpdart/src/either.dart';
import '../../domain/repositories/blog_repositpry.dart';

class BlogRepositoryImpl implements BlogRepository {
  final BlogRemoteDataSource _blogRemoteDataSource;
  BlogRepositoryImpl(this._blogRemoteDataSource);

  @override
  Future<Either<Failure, Blog>> addBlog({
    required File image,
    required String title,
    required String description,
    required String postedId,
    required List<String> tags,
  }) async {
    try {
      developer.log('Starting addBlog process...', name: 'BlogRepositoryImpl');
      // Create blog model WITHOUT id - let Supabase generate it
      BlogModel blogModel = BlogModel(
        id: '', // This will be removed before insertion
        posterId: postedId,
        title: title,
        content: description,
        imageUrl: '', // Will be updated after image upload
        topics: tags,
        updatedAt: DateTime.now(),
      );


      // Insert blog and get the generated ID from Supabase
      final insertedBlog = await _blogRemoteDataSource.addBlog(blogModel);

      // Upload image using the actual ID from Supabase
      final imageUrl = await _blogRemoteDataSource.uploadImage(image, insertedBlog);

      // Update the blog with the image URL
      final updatedBlog = insertedBlog.copyWith(imageUrl: imageUrl);

      return Right(updatedBlog);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteBlog(String id) {
    // TODO: implement deleteBlog
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, Blog>> getBlogById(String id) {
    // TODO: implement getBlogById
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, List<Blog>>> getBlogs() async {
    try {
      final blogs = await _blogRemoteDataSource.getBlogs();
      return Right(blogs);
      } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}