

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:project/core/resourses/app_colors.dart';
import 'package:project/core/resourses/app_text_styles.dart';

class CustomElevatedButton extends StatelessWidget {
  const CustomElevatedButton({
    super.key,
    required this.text,
    required this.ontap,
    this.backgroundColor = AppColors.blue,
    this.textStyle,
    this.borderColor = AppColors.transperant,
    this.hasIcon = true,
  });
  final String text;
  final void Function() ontap;
  final Color? backgroundColor;
  final TextStyle? textStyle;
  final Color? borderColor;
  final bool hasIcon;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          padding: REdgeInsets.symmetric(vertical: 14),
          backgroundColor: backgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(12.r),
            side: BorderSide(color: borderColor!, width: 1),
          ),
        ),
        onPressed: ontap,
        child: hasIcon
            ? Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(text, style: AppTextStyles.white16W500),
                  SizedBox(width: 10.w),
                  const Icon(
                    Icons.arrow_forward_ios,
                    size: 15,
                    color: AppColors.white,
                  ),
                ],
              )
            : Text(text, style: textStyle ?? AppTextStyles.white16W500),
      ),
    );
  }
}
