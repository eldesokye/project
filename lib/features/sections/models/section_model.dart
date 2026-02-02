
import 'package:flutter/material.dart';
import 'package:project/core/resourses/app_colors.dart';

class SectionModel {
  IconData icon;
  Color primaryCardColor;
  Color containerColor;
  String text;
  SectionModel({required this.containerColor,required this.icon ,required this.primaryCardColor ,required this.text });
  static List<SectionModel> sectionModelList =[
    SectionModel(containerColor: AppColors.coloreff, icon: Icons.man_3_outlined, primaryCardColor: AppColors.blue, text: "Men"),
    SectionModel(containerColor: AppColors.colorfdf, icon: Icons.woman_2_outlined, primaryCardColor: AppColors.colorf6a, text: "Women"),
    SectionModel(containerColor: AppColors.colorf0f, icon: Icons.boy_outlined, primaryCardColor: AppColors.coloroob, text: "Kids Boys"),
    SectionModel(containerColor: AppColors.colorf5f, icon: Icons.girl_outlined, primaryCardColor: AppColors.color8e5, text: "Kids Girls"),


  ];
}