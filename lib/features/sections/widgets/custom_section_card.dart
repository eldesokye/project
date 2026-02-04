import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:project/core/resourses/app_colors.dart';
import 'package:project/core/resourses/app_routes.dart';
import 'package:project/core/resourses/app_text_styles.dart';
import 'package:project/core/widgets/custom_elevated_button.dart';

class CustomSectionCard extends StatelessWidget {
  const CustomSectionCard({
    super.key,
    required this.cardName,
    required this.primaryCardColor,
    required this.containerColor,
    required this.icon,
    
  });
  final String cardName;
  final Color primaryCardColor;
  final Color containerColor;
  final IconData icon;
  final double percentage = 0;
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      margin: REdgeInsets.symmetric(vertical: 10),
      color: AppColors.white,
      child: Column(
        children: [
          Row(
            children: [
              Container(
                margin: REdgeInsets.all(20),
                padding: REdgeInsets.all(10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: containerColor,
                ),
                child: Icon(icon, color: primaryCardColor),
              ),
              Column(
                children: [
                  Text(cardName, style: AppTextStyles.gray3E316W500),
                  Row(
                    children: [
                      Icon(Icons.trending_up, color: percentage >= 0 ? AppColors.coloroob:AppColors.colorfb5) ,
                      SizedBox(width: 10.w),
                      Text("+15%", style: TextStyle(color: percentage <= 0 ? AppColors.coloroob:AppColors.colorfb5)),
                    ],
                  ),
                ],
              ),
            ],
          ),
          Row(
            children: [
              Padding(
                padding: REdgeInsets.only(left: 20, right: 120, bottom: 5),
                child: Text("Visitors", style: AppTextStyles.gray3E314W400),
              ),
              Text("Avg Stay", style: AppTextStyles.gray3E314W400),
            ],
          ),
          Row(
            children: [
              Padding(
                padding: REdgeInsets.only(left: 20, right: 142, bottom: 5),
                child: Text("89", style: AppTextStyles.black20W500),
              ),
              const Row(
                children: [
                  Icon(Icons.timer_outlined, size: 21),
                  Text("8.5 min"),
                ],
              ),
            ],
          ),
          CustomElevatedButton(
            ontap: (){
              Navigator.pushNamed(context, AppRoutes.details);
            },
            text: "View Details",
            backgroundColor: primaryCardColor,
          ),
        ],
      ),
    );
  }
}
