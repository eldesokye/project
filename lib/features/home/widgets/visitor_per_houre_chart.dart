import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:project/core/resourses/app_colors.dart';
import 'package:project/core/resourses/app_text_styles.dart';

class VisitorsPerHourChart extends StatelessWidget {
  const VisitorsPerHourChart({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:  REdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18.r),
        color: AppColors.white,
        boxShadow: const [
          BoxShadow(
            color:AppColors.gray,
            blurRadius: .2,
            offset: Offset(0, 1),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
           Text(
            "Visitors per Hour",
            style: AppTextStyles.gray3E316W500,
          ),
           SizedBox(height: 20.h),
          SizedBox(
            height: 200.h,
            child: BarChart(
              BarChartData(
                borderData: FlBorderData(show: false),
                gridData:const FlGridData(show: false),
                titlesData: FlTitlesData(
                  rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        const data = ["9AM", "11AM", "1PM", "3PM", "5PM", "7PM"];
                        return Padding(
                          padding:  REdgeInsets.only(top: 8.0),
                          child: Text(
                            data[value.toInt()],
                            style:  TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w500),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                barGroups: [
                  _bar(x: 0, y: 8),
                  _bar(x: 1, y: 15),
                  _bar(x: 2, y: 22),
                  _bar(x: 3, y: 27),
                  _bar(x: 4, y: 18),
                  _bar(x: 5, y: 10),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  BarChartGroupData _bar({required int x, required double y}) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: y,
          width: 35.w,
          color: AppColors.blue,
          borderRadius: BorderRadius.circular(6.r),
        ),
      ],
    );
  }
}
