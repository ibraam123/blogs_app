import 'dart:io';

import 'package:blogs_app/core/colors.dart';
import 'package:blogs_app/core/common/widgets/loader.dart';
import 'package:blogs_app/core/utils/show_sncakbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../../core/utils/pick_image.dart';
import '../cubits/blog_cubit.dart';
import '../widgets/blog_editor.dart';
import '../widgets/custom_dotted_border.dart';

class AddNewBlogView extends StatefulWidget {
  const AddNewBlogView({super.key});

  @override
  State<AddNewBlogView> createState() => _AddNewBlogViewState();
}

class _AddNewBlogViewState extends State<AddNewBlogView> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  List<String> selectedTags = [];
  File? image;

  void selectImage() async {
    final pickedImage = await pickImage();
    if (pickedImage != null) {
      // Handle the selected image
      setState(() {
        image = pickedImage;
      });
    } else {
      // Handle the case where no image was selected
      print('No image selected.');
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _uploadBlog() {
    if (_formKey.currentState!.validate() && selectedTags.isNotEmpty &&
        image != null) {
      // Get the actual user ID from your auth system
      final currentUser = Supabase.instance.client.auth.currentUser;
      final posterId = currentUser?.id ?? ''; // Get real user ID

      if (posterId.isEmpty) {
        showSnackBar(context, "User not authenticated");
        return;
      }

      context.read<BlogCubit>().uploadBlog(
        image: image!,
        title: _titleController.text,
        content: _descriptionController.text,
        posterId: posterId, // Pass the actual user ID
        topics: selectedTags,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        actions: [
          IconButton(
            onPressed: () {
              _uploadBlog();
            },
            icon: Icon(Icons.done_rounded),
          ),
        ],
      ),
      body: BlocConsumer<BlogCubit, BlogState>(
        listener: (context, state) {
          if (state is BlogSuccess) {
            showSnackBar(context, "Blog uploaded successfully");
            Navigator.pop(context , true);
          }
          if (state is BlogFailure) {
            showSnackBar(context, state.message);
          }
        },
        builder: (context, state) {
          if (state is BlogLoading) {
            return const Loader();
          }
          return SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.all(16.r),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    GestureDetector(
                      onTap: () {
                        selectImage();
                      },
                      child: image != null
                          ? SizedBox(
                        height: 150.h,
                        width: double.infinity,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10.r),
                          child: Image.file(image!, fit: BoxFit.cover),
                        ),
                      )
                          : CustomDottedBorder(),
                    ),
                    SizedBox(height: 16.h),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children:
                        [
                          'Technology',
                          'Business',
                          'Programming',
                          'Entertainment',
                        ]
                            .map(
                              (e) =>
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 6.r),
                                child: GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      if (selectedTags.contains(e)) {
                                        selectedTags.remove(e);
                                      } else {
                                        selectedTags.add(e);
                                      }
                                    });
                                  },
                                  child: Chip(
                                    color: selectedTags.contains(e)
                                        ? WidgetStatePropertyAll(
                                      AppColors.gradient1,
                                    )
                                        : WidgetStatePropertyAll(
                                      AppColors.backgroundColor,
                                    ),
                                    label: Text(e),
                                    side: const BorderSide(
                                      color: AppColors.borderColor,
                                      width: 1.5,
                                    ),
                                  ),
                                ),
                              ),
                        )
                            .toList(),
                      ),
                    ),
                    SizedBox(height: 16.h),
                    BlogEditor(
                      controller: _titleController,
                      hintText: "Blog Title",
                    ),
                    SizedBox(height: 12.h),
                    BlogEditor(
                      controller: _descriptionController,
                      hintText: "Blog Content",
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

