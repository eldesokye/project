
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:project/core/resourses/app_colors.dart';
import 'package:project/core/resourses/app_text_styles.dart';
typedef Validate = String? Function(String?)?;

class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({
    super.key,
    this.borderColor = AppColors.gray,
    this.hint,
    this.hintStyle,
    this.label,
    this.labelStyle,
    this.prefixIcon,
    this.suffixIcon,
    this.validator,
    this.keyboardType = TextInputType.text,
    this.obscureText =false,
    this.obscuringCharacter = ".",
     this.controller,
  });
  final Color borderColor;
  final String? hint;
  final TextStyle? hintStyle;
  final String? label;
  final TextStyle? labelStyle;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final Validate validator;
  final TextInputType? keyboardType;
  final bool obscureText;
  final String obscuringCharacter;
  final TextEditingController? controller ;
  

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscuringCharacter: obscuringCharacter,
      obscureText: obscureText ,
      keyboardType: keyboardType,
      validator: validator,
      decoration: InputDecoration(
        enabledBorder: textFormFieldDecoration(borderColor: borderColor),
        focusedBorder: textFormFieldDecoration(borderColor: borderColor),
        errorBorder: textFormFieldDecoration(borderColor: AppColors.red),
        focusedErrorBorder: textFormFieldDecoration(borderColor: AppColors.red),
        hintText: hint,
        hintStyle: hintStyle ?? AppTextStyles.gray16W500,
        labelText: label,
        labelStyle: labelStyle ?? AppTextStyles.gray16W500,
        prefixIcon: prefixIcon,

        suffixIcon: suffixIcon,
      ),
    );
  }
}

OutlineInputBorder textFormFieldDecoration({required Color borderColor}) {
  return OutlineInputBorder(
    borderRadius: BorderRadius.circular(16.r),
    borderSide: BorderSide(width: 1, color: borderColor),
  );
}
