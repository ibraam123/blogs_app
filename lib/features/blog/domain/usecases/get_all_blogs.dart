

import 'package:blogs_app/core/errors.dart';
import 'package:blogs_app/core/usecases/use_cases.dart';
import 'package:blogs_app/features/blog/domain/entities/blog_entity.dart';
import 'package:fpdart/src/either.dart';

import '../repositories/blog_repositpry.dart';

class GetAllBlogs implements UseCase<List<Blog>, NoParams> {
  final BlogRepository _blogRepository;
  GetAllBlogs(this._blogRepository);

  @override
  Future<Either<Failure, List<Blog>>> call(NoParams params) async {
    return await _blogRepository.getBlogs();
  }
  
}