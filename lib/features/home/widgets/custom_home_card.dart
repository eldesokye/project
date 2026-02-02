

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:project/core/resourses/app_colors.dart';
import 'package:project/core/resourses/app_text_styles.dart';
class CustomHomeCard extends StatelessWidget {
  const CustomHomeCard({super.key,required this.text,required this.result,required this.icon});
final  IconData icon;
  final String text;
  final String result;

  @override
  Widget build(BuildContext context) {
    return  Card(
     
      
      color: AppColors.white,
     
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: EdgeInsets.all(5),
            decoration: BoxDecoration(
    
              borderRadius: BorderRadius.circular(8.r,),
              color: AppColors.blue,
            ),
            child:Icon(icon,color: AppColors.white,) ,
          ),
          SizedBox(height: 12.h,),
          Text(text,style: AppTextStyles.black16W500),
          SizedBox(height: 5.h,),
    
          Text(result,style: AppTextStyles.gray16W500),
        
    
        
         
        ],
        
      ),
    
    );
  }
}

class HomeModel {
  final String title;
  final IconData icon;

  // data خام (اللي جاية من API)
  final int totalVisitors;
  final int maleVisitors;
  final int femaleVisitors;
  final String peakHour;
  final String mostActiveSection;

  HomeModel({
    required this.title,
    required this.icon,
    required this.totalVisitors,
    required this.maleVisitors,
    required this.femaleVisitors,
    required this.peakHour,
    required this.mostActiveSection,
  });

  /// Static data مؤقتة لحد ما الـ API يخلص
  static HomeModel mockData = HomeModel(
    title: "Visitors Overview",
    icon: Icons.person_outline,
    totalVisitors: 215,
    maleVisitors: 129,
    femaleVisitors: 86,
    peakHour: "2 - 3 PM",
    mostActiveSection: "Women",
  );
}
