

import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:project/core/resourses/app_colors.dart';

abstract class AppTextStyles {
  static final TextStyle black20W700 = TextStyle(color: AppColors.black,fontSize: 20.sp,fontWeight: FontWeight.w700);
  static final TextStyle black20W500 = TextStyle(color: AppColors.black,fontSize: 20.sp,fontWeight: FontWeight.w500);
  static final TextStyle black16W500 = TextStyle(color: AppColors.black,fontSize: 16.sp,fontWeight: FontWeight.w500);
  static final TextStyle gray16W500 = TextStyle(color: AppColors.gray,fontSize: 16.sp,fontWeight: FontWeight.w500);
  static final TextStyle gray3E316W500 = TextStyle(color: AppColors.gray3E3,fontSize: 16.sp,fontWeight: FontWeight.w500);
  static final TextStyle white20W500 = TextStyle(color: AppColors.white,fontSize: 20.sp,fontWeight: FontWeight.w500);
  static final TextStyle white16W500 = TextStyle(color: AppColors.white,fontSize: 16.sp,fontWeight: FontWeight.w500);
  static final TextStyle gray3E314W400 = TextStyle(color: AppColors.gray3E3,fontSize: 14.sp,fontWeight: FontWeight.w400);
  static final TextStyle blue16W500italic = TextStyle(color: AppColors.blue,fontSize: 16.sp,fontWeight: FontWeight.w500,fontStyle: FontStyle.italic);
  static final TextStyle blue16W500 = TextStyle(color: AppColors.blue,fontSize: 16.sp,fontWeight: FontWeight.w500,);
 
}