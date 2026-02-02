import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:project/core/resourses/app_assets.dart';
import 'package:project/core/resourses/app_colors.dart';
import 'package:project/core/resourses/app_text_styles.dart';
import 'package:project/core/widgets/custom_elevated_button.dart';
import 'package:project/features/auth/widgets/custom_text_form_field.dart';

class ForgetpasswordScreen extends StatefulWidget {
  const ForgetpasswordScreen({super.key});

  @override
  State<ForgetpasswordScreen> createState() => _ForgetpasswordScreenState();
}

class _ForgetpasswordScreenState extends State<ForgetpasswordScreen> {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),


      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        child: Form(
          key: formKey,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,

              children: [
                Image.asset(AppAssets.logo, scale: 3),
                Padding(
                  padding: REdgeInsets.symmetric(vertical: 8),
                  child: Text(
                    "Forgot Password?",
                    style: AppTextStyles.black20W500,
                  ),
                ),
                Text(
                  "Enter your email to receive password reset\n instructions.",
                  style: AppTextStyles.gray3E314W400,
                  textAlign: TextAlign.center,
                ),
                Padding(
                  padding: REdgeInsets.symmetric(vertical: 16),
                  child: CustomTextFormField(
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,

                    validator: (email) {
                      if (email == null || email.trim().isEmpty) {
                        return "please enter email";
                      }
                      if (!RegExp(
                        r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
                      ).hasMatch(email)) {
                        return "please enter valid email";
                      }
                      return null;
                    },
                    label: "Email",
                    prefixIcon: const Icon(Icons.email, color: AppColors.gray),
                  ),
                ),
                CustomElevatedButton(
                  hasIcon: false,
                  text: "Reset Password",
                  ontap: () {
                    if (formKey.currentState!.validate()) {}
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
