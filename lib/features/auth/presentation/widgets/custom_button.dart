import 'package:blogs_app/core/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.text,
    this.onTap,
    this.isLoading = false,
  });
  final String text;
  final VoidCallback? onTap;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
          width: double.infinity,
          height: 50.h,
          decoration: BoxDecoration(
            color: AppColors.whiteColor,
            borderRadius: BorderRadius.circular(10.r),
          ),
          child: Center(child: isLoading ? SizedBox(
            height: 24.h,
            width: 24.w,
            child: CircularProgressIndicator(
              color: AppColors.backgroundColor,
            ),
          ) :
          Text(
            text,
            style: TextStyle(
              color: AppColors.backgroundColor,
              fontSize: 20.sp,
              fontWeight: FontWeight.bold,
            ),
          ))),
    );
  }
}
