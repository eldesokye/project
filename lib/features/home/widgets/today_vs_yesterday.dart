import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:project/core/resourses/app_colors.dart';
import 'package:project/core/resourses/app_text_styles.dart';

class TodayVsYesterdayCard extends StatefulWidget {
  const TodayVsYesterdayCard({super.key});

  @override
  State<TodayVsYesterdayCard> createState() => _TodayVsYesterdayCardState();
}

class _TodayVsYesterdayCardState extends State<TodayVsYesterdayCard> {
  final double percentage =0;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:  REdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18.r),
        color: AppColors.colorf5f,
       
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Today vs Yesterday",style: AppTextStyles.gray3E316W500,),
          SizedBox(height: 10.h,),
          Row(
            children:  [
             const Icon(Icons.trending_up, color: AppColors.colora2e),
              SizedBox(width: 10.w),
             Text(
                "+12%",
                style: TextStyle(color: percentage <= 0 ? AppColors.coloroob:AppColors.colorfb5),
              ),
              SizedBox(
                width: 5.w,
              ),
              Text(
                "more visitors today",
                style: AppTextStyles.gray3E314W400,
              ),
              
            
              
            ],
          ),
        ],
      ),
    );
  }
}
