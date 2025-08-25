import 'dart:io';
import 'package:bloc/bloc.dart';
import 'package:blogs_app/features/blog/domain/usecases/get_all_blogs.dart';
import 'package:meta/meta.dart';
import '../../../../core/usecases/use_cases.dart';
import '../../domain/entities/blog_entity.dart';
import '../../domain/usecases/upload_blog.dart';

part 'blog_state.dart';

class BlogCubit extends Cubit<BlogState> {
  final UploadBlog _uploadBlog;
  final GetAllBlogs _getAllBlogs;


  BlogCubit(this._uploadBlog, this._getAllBlogs) : super(BlogInitial());

  Future<void> uploadBlog({
    required File image,
    required String title,
    required String content,
    required String posterId,
    required List<String> topics,
  }) async {
    emit(BlogLoading());
    try {
      final res = await _uploadBlog(
        UploadBlogParams(
          image: image,
          title: title,
          description: content,
          postedId: posterId,
          tags: topics,
        ),
      );
      res.fold((l) => emit(BlogFailure(l.message)), (r) => emit(BlogSuccess()));
    } catch (e) {
      emit(BlogFailure(e.toString()));
    }
  }
  Future<void> getAllBlogs() async {
    emit(BlogLoading());
    try {
      final res = await _getAllBlogs(NoParams());
      res.fold((l) => emit(BlogFailure(l.message)), (r) => emit(
        BlogDisplaySuccess(r),
      ));
      } catch (e) {
      emit(BlogFailure(e.toString()));
    }
  }
}
