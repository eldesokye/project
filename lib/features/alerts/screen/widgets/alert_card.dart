import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:project/core/resourses/app_colors.dart';
import '../../data/alert_model.dart';

class AlertCard extends StatelessWidget {
  final AlertModel alert;

  const AlertCard({super.key, required this.alert});

  IconData getIcon() {
    switch (alert.type) {
      case AlertType.warning:
        return Icons.error_outline;
      case AlertType.success:
        return Icons.trending_up;
      case AlertType.info:
        return Icons.info_outline;
      case AlertType.reminder:
        return Icons.notifications_none;
    }
  }

  Color getColor() {
    switch (alert.type) {
      case AlertType.warning:
        return AppColors.red;
      case AlertType.success:
        return AppColors.green;
      case AlertType.info:
        return AppColors.blue;
      case AlertType.reminder:
        return AppColors.purple;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin:  REdgeInsets.only(bottom: 16),
      padding:  REdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: getColor().withOpacity(0.15),
            child: Icon(getIcon(), color: getColor()),
          ),
           SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  alert.title,
                  style:  TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16.sp,
                  ),
                ),
                 SizedBox(height: 4.h),
                Text(alert.description),
                 SizedBox(height: 6.h),
                Text(
                  alert.time,
                  style: const TextStyle(color: AppColors.gray),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
