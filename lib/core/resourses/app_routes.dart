import 'package:flutter/material.dart';
import 'package:project/features/auth/forgetpassword/forgetpassword_screen.dart';
import 'package:project/features/home/home_screen.dart';
import 'package:project/features/auth/login/login_screen.dart';
import 'package:project/features/main_layout/main_layout_screen.dart';
import 'package:project/features/onbording/onbording_screen.dart';
import 'package:project/features/auth/register/register_screen.dart';
import 'package:project/features/sections/details_screen.dart';
import 'package:project/features/splash/splash_screen.dart';


abstract class AppRoutes {
  static String splash = "Splash";
  static String home = "Home";
  static String login = "Login";
  static String register = "Register";
  static String onbording = "Onbording";
  static String mainLayout = "MainLayout";
  static String forgetPassword = "ForgetPassword";
  static String details = "Details";
  
  


 static Map<String , WidgetBuilder> router ={
    "Splash": (context)=>const SplashScreen(),
    "Home" : (context)=>  HomeScreen(),
    "Login" : (context)=> const LoginScreen(),
    "Register" : (context)=> const RegisterScreen(),
    "Onbording" : (context)=> const OnbordingScreen(),
    "MainLayout" : (context)=> const MainLayoutScreen(),
    "ForgetPassword" : (context)=> const ForgetpasswordScreen(),
    "Details" : (context)=> const DetailsScreen(),
    
    

  };
}