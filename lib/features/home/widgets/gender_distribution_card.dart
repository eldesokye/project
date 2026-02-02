import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:project/core/resourses/app_colors.dart';
import 'package:project/core/resourses/app_text_styles.dart';

class GenderDistributionCard extends StatelessWidget {
  const GenderDistributionCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:  REdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18.r),
        color: AppColors.white,
        boxShadow:   [
          BoxShadow(
            color: AppColors.gray,
            blurRadius: .2.r,
            offset:const Offset(0, 1),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
           Text(
            "Gender Distribution",
            style: AppTextStyles.gray3E316W500,
          ),
           SizedBox(height: 20.h),
          Row(
            children: [
              SizedBox(
                width: 120,
                height: 120,
                child: PieChart(
                  PieChartData(
                    centerSpaceRadius: 40.r,
                    sectionsSpace: 3,
                    sections: [
                      PieChartSectionData(
                        value: 60,
                        color: Colors.blue,
                        radius: 25.r,
                      ),
                      PieChartSectionData(
                        value: 40,
                        color: AppColors.colorf6a,
                        radius: 25.r,
                      ),
                    ],
                  ),
                ),
              ),
               SizedBox(width: 20.w),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GenderItem(color: AppColors.blue, text: "Male", percent: "60%"),
                  SizedBox(height: 10),
                  GenderItem(color: AppColors.colorf6a, text: "Female", percent: "40%"),
                ],
              )
            ],
          )
        ],
      ),
    );
  }
}

class GenderItem extends StatelessWidget {
  final Color color;
  final String text;
  final String percent;

  const GenderItem({super.key, 
    required this.color,
    required this.text,
    required this.percent,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(width: 12, height: 12, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
        const SizedBox(width: 8),
        Text(text),
        const SizedBox(width: 8),
        Text(percent, style: const TextStyle(fontWeight: FontWeight.bold)),
      ],
    );
  }
}
