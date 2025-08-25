import 'package:flutter/material.dart';

import '../../../../core/colors.dart';
import '../../domain/entities/blog_entity.dart';


class CustomNetworkImage extends StatelessWidget {
  const CustomNetworkImage({
    super.key,
    required this.blog,
  });

  final Blog blog;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12.0),
      child: Image.network(
        blog.imageUrl,
        width: double.infinity,
        height: 250,
        fit: BoxFit.cover,
        loadingBuilder: (BuildContext context, Widget child, ImageChunkEvent? loadingProgress) {
          if (loadingProgress == null) {
            return child; // Return the image if it's fully loaded
          }
          return SizedBox( // Show a loading indicator while the image is loading
            width: double.infinity,
            height: 250,
            child: const Center(child: CircularProgressIndicator(color: AppColors.gradient1,)),
          );
        },
        errorBuilder: (context, error, stackTrace) {
          return Container(
            width: double.infinity,
            height: 250,
            color: AppColors.borderColor,
            child: const Icon(
              Icons.broken_image,
              size: 50,
              color: Colors.grey,
            ),
          );
        },
      ),
    );
  }
}
