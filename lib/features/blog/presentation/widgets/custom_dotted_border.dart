import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/colors.dart';

class CustomDottedBorder extends StatelessWidget {
  const CustomDottedBorder({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return DottedBorder(
      options: RectDottedBorderOptions(
        color: AppColors.borderColor,
        dashPattern: [20, 10],
        strokeWidth: 1.5,
        padding: EdgeInsets.all(16.r),
      ),
      child: SizedBox(
        height: 150.h,
        width: double.infinity,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.folder_open, size: 50.r),
              Text(
                "Select your image",
                style: TextStyle(fontSize: 20.sp),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
