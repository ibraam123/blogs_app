import 'dart:io';

import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/blog_model.dart';

abstract interface class BlogRemoteDataSource {
  Future<List<BlogModel>> getBlogs();
  Future<BlogModel> getBlogById(String id);
  Future<String> uploadImage(File image, BlogModel blog);
  Future<BlogModel> addBlog(BlogModel blog);
  Future<void> updateBlog(BlogModel blog);
  Future<void> deleteBlog(String id);
}

class BlogRemoteDataSourceImpl implements BlogRemoteDataSource {
  final SupabaseClient supabaseClient;

  BlogRemoteDataSourceImpl({required this.supabaseClient});

  @override
  Future<BlogModel> addBlog(BlogModel blog) async {
    // START: Add Blog
    print('BlogRemoteDataSource: addBlog started with blog: ${blog.toJson()}');
    try {
      // Create a copy of the data
      final blogData = blog.toJson();
      print('BlogRemoteDataSource: blogData created: $blogData');

      // Remove ID if it's empty (let Supabase generate it)
      if (blog.id.isEmpty) {
        print(
          'BlogRemoteDataSource: blog.id is empty, removing id from blogData',
        );
        blogData.remove('id');
      }

      // Don't insert image yet
      print('BlogRemoteDataSource: removing image_url from blogData');
      blogData.remove('image_url');

      print('BlogRemoteDataSource: inserting blogData into Supabase');
      final response = await supabaseClient
          .from('blogs')
          .insert(blogData)
          .select()
          .single();
      print('BlogRemoteDataSource: Supabase response received: $response');
      print('BlogRemoteDataSource: addBlog finished successfully');
      return BlogModel.fromJson(response);
    } on PostgrestException catch (e) {
      print('BlogRemoteDataSource: addBlog PostgrestException: ${e.message}');
      throw Exception(e.message);
    } catch (e) {
      print('BlogRemoteDataSource: addBlog Exception: ${e.toString()}');
      throw Exception(e.toString());
    }
  }

  @override
  Future<String> uploadImage(File image, BlogModel blog) async {
    try {
      // upload to a storage bucket (must exist in dashboard, e.g. "blog-images")
      final bucket = supabaseClient.storage.from('blog_images');
      final path = '${blog.id}/${DateTime.now().millisecondsSinceEpoch}.jpg';

      await bucket.upload(path, image);
      final publicUrl = bucket.getPublicUrl(path);

      // update blog row with the image URL
      await supabaseClient
          .from('blogs')
          .update({'image_url': publicUrl})
          .eq('id', blog.id);
      return publicUrl;
    } on StorageException catch (e) {
      throw Exception(e.message);
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  @override
  Future<List<BlogModel>> getBlogs() async {
    // START: Get Blogs
    try {
      final response = await supabaseClient
          .from('blogs')
          .select('*, profiles(name)'); // join operation

      return response
          .map(
            (json) => BlogModel.fromJson(
              json,
            ).copyWith(posterName: json['profiles']?['name'] ?? ''),
          )
          .toList();
    } on PostgrestException catch (e) {
      throw Exception(e.message);
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  @override
  Future<BlogModel> getBlogById(String id) async {
    final response = await supabaseClient
        .from('blogs')
        .select()
        .eq('id', id)
        .single();

    return BlogModel.fromJson(response);
  }

  @override
  Future<void> deleteBlog(String id) async {
    // START: Delete Blog
    await supabaseClient.from('blogs').delete().eq('id', id);
  }

  @override
  Future<void> updateBlog(BlogModel blog) async {
    // START: Update Blog

    await supabaseClient.from('blogs').update(blog.toJson()).eq('id', blog.id);
  }
}
