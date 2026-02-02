import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:project/core/resourses/app_colors.dart';
import 'package:project/core/resourses/app_text_styles.dart';

class StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  

  const StatCard({super.key, required this.title, required this.value,required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:  REdgeInsets.all(16),
      decoration:BoxDecoration(
    color: AppColors.white,
    borderRadius: BorderRadius.circular(16.r),
  ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon),
              Text(title, style:AppTextStyles.black16W500),
            ],
          ),
           SizedBox(height: 10.h),
          Text(value,
              style:
                  AppTextStyles.gray3E314W400),
        ],
      ),
    );
  }
}