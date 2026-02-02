
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:project/core/resourses/app_assets.dart';
import 'package:project/core/resourses/app_colors.dart';
import 'package:project/core/resourses/app_routes.dart';
import 'package:project/core/resourses/app_text_styles.dart';



class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}


class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    Timer(const Duration( seconds: 2), (){
      Navigator.pushReplacementNamed(context, AppRoutes.onbording);
    });
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
            colors: [
            AppColors.blue,
            
            AppColors.color00b2,

          ])
        ),
        child: Padding(
          padding:  EdgeInsets.symmetric(vertical: 24.h),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
            
            Image.asset(AppAssets.splash),
            SizedBox(height: 20.h,),
            Text("StoreVision AI", style: AppTextStyles.white16W500,textScaler:const TextScaler.linear(1.5), ),
          ]),
        ),
      ),
    );
  }
}