import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:project/core/resourses/app_assets.dart';
import 'package:project/core/resourses/app_colors.dart';
import 'package:project/core/resourses/app_routes.dart';
import 'package:project/core/resourses/app_text_styles.dart';
import 'package:project/core/widgets/custom_elevated_button.dart';
import 'package:project/features/auth/widgets/custom_text_form_field.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  bool showPassword = true;
  bool showRePassword = true;
  TextEditingController nameController =TextEditingController();
  TextEditingController emailController =TextEditingController();
  TextEditingController passwordController =TextEditingController();
  TextEditingController rePasswordController =TextEditingController();
  GlobalKey<FormState> formKey =GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Form(
          key: formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(AppAssets.logo,scale: 3,),
              SizedBox(height: 24.h),
              CustomTextFormField(
          
                 keyboardType: TextInputType.name,
                controller: nameController,
                validator: (name){
                  if(name ==null || name.trim().isEmpty){
                    return "please enter your name";
                  }
                  return null;
                },
                
                label: "Name",
                prefixIcon: const Icon(Icons.person, color: AppColors.gray),
              ),
              SizedBox(height: 16.h),
              CustomTextFormField(
                keyboardType: TextInputType.emailAddress,
                controller: emailController,
                validator: (email){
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
                obscuringCharacter: "*",
                obscureText: showPassword,
                keyboardType: TextInputType.phone,
                controller: passwordController,
                validator: (password){
                   if (password == null || password.trim().isEmpty) {
                          return "please enter password";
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
                      ? const Icon(Icons.visibility_off, color: AppColors.gray)
                      : const Icon(Icons.visibility, color: AppColors.gray),
                ),
              ),
              SizedBox(height: 16.h),
              CustomTextFormField(
                
                validator: (repassword){
                  if(repassword ==null || repassword.trim().isEmpty){
                    return "please confirm your password";
                  }
                   if( repassword.length < 6 ){
                          return "password should be at least 6 chars";
                        }
                        if(passwordController.text != rePasswordController.text){
                          return "Re-Password must match password";
                        }
                  return null;
                },
                
                controller:rePasswordController ,
                obscureText: showRePassword,
                keyboardType: TextInputType.phone,
                obscuringCharacter: "*",
                
                label: "RePassword",
                prefixIcon:const Icon(Icons.password),
                suffixIcon: IconButton(
                  onPressed: () {
                    showRePassword = !showRePassword;
                    setState(() {});
                  },
                  icon: showRePassword
                      ? const Icon(Icons.visibility_off, color: AppColors.gray)
                      : const Icon(Icons.visibility, color: AppColors.gray),
                ),
              ),
              SizedBox(height: 16.h),
              SizedBox(
                width: double.infinity,
                child: CustomElevatedButton(
                  text: "Create Account",
                  ontap: () {
                    if(formKey.currentState!.validate()){
                      Navigator.pushReplacementNamed(context,AppRoutes.login );
                    }
                  },
                ),
              ),
              SizedBox(height: 16.h,),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                
                children: [
                  Text(
                    "alreadyHaveAccount ",
                    style: AppTextStyles.black16W500,
                  ),
                  InkWell(
                    onTap: (){
                       Navigator.pushReplacementNamed(context,AppRoutes.login );
                    },
                    child: Text(
                      "login",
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
    );
  }
}