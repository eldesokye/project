import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:project/core/resourses/app_assets.dart';
import 'package:project/core/resourses/app_colors.dart';
import 'package:project/core/resourses/app_routes.dart';
import 'package:project/core/resourses/app_text_styles.dart';
import 'package:project/core/widgets/custom_elevated_button.dart';
import 'package:project/features/auth/widgets/custom_text_form_field.dart';

// ignore: must_be_immutable
class LoginScreen extends StatefulWidget {
   const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool showPassword = true;

  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  TextEditingController emailController =TextEditingController();

  TextEditingController passwordController =TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w,vertical: 16.h),
          child: Form(
            key: formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(AppAssets.logo,scale: 3,),
                SizedBox(height: 24.h),
            
                CustomTextFormField(
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  
                  validator: (email) {
                    if (email == null || email.trim().isEmpty) {
                      return "please enter email";
                    }
                    if (!RegExp(
                      r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
                    ).hasMatch(email)){
                      return "please enter valid email";
                    }
                      return null;
                  },
                  label: "Email",
                  prefixIcon: const Icon(Icons.email, color: AppColors.gray),
                ),
                SizedBox(height: 16.h),
                CustomTextFormField(
                  controller: passwordController,
                  obscuringCharacter: "*",
                   keyboardType: TextInputType.phone,
                  obscureText: showPassword,
                  validator: (password) {
                    if (password == null || password.trim().isEmpty) {
                      return "Please enter password";
                    }
                    if( password.length < 6 ){
                      return "password should be at least 6 chars";
                    }
                    //  if (!RegExp(r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{8,}$').hasMatch(email)){
                    //   return "please enter valid password";
                    // }
                    return null;
                  },
                  label: "Password",
                  prefixIcon:const Icon(Icons.password),
                  suffixIcon: IconButton(
                    onPressed: () {
                      showPassword = !showPassword;
                      setState(() {});
                    },
                    icon: showPassword
                        ? const Icon(
                            Icons.visibility_off,
                            color: AppColors.gray,
                          )
                        : const Icon(Icons.visibility, color: AppColors.gray),
                  ),
                ),
                SizedBox(height: 4.h),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {
                      Navigator.pushNamed(context, AppRoutes.forgetPassword);
                    },
                    child: Text(
                     "Forget Password?",
                      style: AppTextStyles.blue16W500.copyWith(
                        decoration: TextDecoration.underline,
                        decorationColor: AppColors.blue,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 8.h),
                CustomElevatedButton(
                  hasIcon: false,
                 
                  text: "login",
                  ontap: () {
                     if(formKey.currentState!.validate())
                  {
                      Navigator.pushReplacementNamed(context, AppRoutes.mainLayout);
                  }
                  },
                ),
                SizedBox(height: 16.h,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Don’t Have Account ?  ",
                      style: AppTextStyles.black16W500,
                    ),
                    InkWell(
                      onTap: () {
                        Navigator.pushReplacementNamed(
                          context,
                          AppRoutes.register,
                        );
                      },
                      child: Text(
                        "Sign Up",
                        style: AppTextStyles.blue16W500italic.copyWith(
                          decoration: TextDecoration.underline,
                          decorationColor: AppColors.blue,
                        ),
                      ),
                    ),
                  ],
                ),
               
              ],
            ),
          ),
        ),
      ),
    );
  }
}