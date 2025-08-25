
import 'dart:io';

import 'package:blogs_app/core/errors.dart';
import 'package:blogs_app/core/usecases/use_cases.dart';
import 'package:blogs_app/features/blog/domain/entities/blog_entity.dart';
import 'package:fpdart/src/either.dart';

import '../repositories/blog_repositpry.dart';

class UploadBlog implements UseCase<Blog , UploadBlogParams>{
  final BlogRepository _blogRepository;
  UploadBlog(this._blogRepository);

  @override
  Future<Either<Failure, Blog>> call(UploadBlogParams params) async {
    return await _blogRepository.addBlog(
      image: params.image,
      title: params.title,
      description: params.description,
      postedId: params.postedId,
      tags: params.tags,
    );
  }
  
}

class UploadBlogParams {
  final String title;
  final String description;
  final String postedId;
  final File image;
  final List<String> tags;
  UploadBlogParams({
    required this.image,
    required this.title,
    required this.description,
    required this.postedId,
    required this.tags,
  });

}