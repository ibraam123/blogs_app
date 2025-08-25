import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/colors.dart';
import '../../../../core/utils/calculate_reading_time.dart';
import '../../domain/entities/blog_entity.dart';
import '../views/blog_details_view.dart';

class BlogCard extends StatelessWidget {
  const BlogCard({
    super.key,
    required this.color,
    required this.blog,
  });
  final Blog blog;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) {
              return BlogDetailsView(
                blog: blog,
              );
            },
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        margin: const EdgeInsets.only(bottom: 16),
        height: 150.h,
        width: double.infinity,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: blog.topics
                        .map(
                          (e) => Padding(
                            padding: const EdgeInsets.only(right: 6),
                            child: Chip(
                              color: WidgetStatePropertyAll(
                                AppColors.backgroundColor,
                              ),
                              label: Text(e),
                              side: const BorderSide(
                                color: AppColors.borderColor,
                                width: 1.5,
                              ),
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ),
                Text(
                  blog.title,
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            Text(
              "${calculateReadingTime(blog.content)} min read",
              style: TextStyle(fontSize: 12.sp, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}
