import 'package:cupertino_onboarding/cupertino_onboarding.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:project/core/resourses/app_assets.dart';
import 'package:project/core/resourses/app_colors.dart';
import 'package:project/core/resourses/app_routes.dart';

import 'package:project/core/resourses/app_text_styles.dart';
import 'package:project/features/onbording/widget/onbording_body.dart';

class OnbordingScreen extends StatefulWidget {
  const OnbordingScreen({super.key});


  @override
  State<OnbordingScreen> createState() => _OnbordingScreenState();
}

class _OnbordingScreenState extends State<OnbordingScreen> {
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: REdgeInsets.only(top: 50),
        child: CupertinoOnboarding(
        
          bottomButtonColor: AppColors.blue,
          
          
          bottomButtonChild: Row(
            children: [
              Text("Next", style: AppTextStyles.white16W500),
              SizedBox(width: 15.w),
              Icon(Icons.arrow_forward_ios, color: AppColors.white, size: 15.h),
            ],
          ),
          onPressedOnLastPage: () {
            
           
            Navigator.pushReplacementNamed(context, AppRoutes.login);
            

          } ,
          pages: [
            
            CupertinoOnboardingPage(
              title: Image.asset(AppAssets.onbording1),
              body: const OnboardingBody(
                title: "Understand your customers easily",
                description:
                    "Track customer behavior and patterns in your store with simple AI-powered analytics",
              ),
            ),
            CupertinoOnboardingPage(
              title: Image.asset(AppAssets.onbording2),
              body: const OnboardingBody(
                title: "Monitor your store performance",
                description:
                    "Get real-time insights about store traffic, popular sections, and peak hours",
              ),
            ),
            CupertinoOnboardingPage(
              title: Image.asset(AppAssets.onbording3),
              body: const OnboardingBody(
                title: "Make better decisions with AI insights",
                description:
                    "Receive smart recommendations to optimize your store operations",
              ),
            ),
          ],
        ),
      ),
    );
  }
}
