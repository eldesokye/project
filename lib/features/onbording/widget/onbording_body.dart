import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:project/core/resourses/app_text_styles.dart';


class OnboardingBody extends StatelessWidget {
  const OnboardingBody({super.key,required this.title, required this.description});
  final String title;
  final String description;


 

  @override
  Widget build(BuildContext context) {
    return Column(
                children: [
                  Text(
                    title,
                    style: AppTextStyles.black20W700,
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 30.h),
                  Text(
                    description,
                    style: AppTextStyles.gray16W500,
                    textAlign: TextAlign.center,
                  ),
                ],
              );
  }
}
