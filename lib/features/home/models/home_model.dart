// import 'package:flutter/material.dart';

// class HomModel {
//   String cardData;
//   IconData icon;
//   String result;

//   HomModel({required this.cardData  ,required this.icon ,required this.result});
//   static List<HomModel> homeModelList =[
//     HomModel(cardData: "Total Visitors", icon: Icons.person_outlined, result: "215"),
//     HomModel(cardData: "Male vs Female", icon: Icons.compare, result: "60/40"),
//     HomModel(cardData: "Peak Hour", icon: Icons.timer_outlined, result: "2-3 PM"),
//     HomModel(cardData: "Most Active", icon: Icons.location_pin, result: "Women"),

//   ];
// }
import 'package:flutter/material.dart';

class HomeModel {
  String cardData;
  IconData icon;
  String result;
  HomeModel({required this.cardData, required this.icon, required this.result});
  static List<HomeModel> homeModelList = [
    HomeModel(
      cardData: "Total Visitors",
      icon: Icons.person_outlined,
      result: "215",
    ),
    HomeModel(cardData: "Male vs Female", icon: Icons.compare, result: "60/40"),
    HomeModel(
      cardData: "Peak Hour",
      icon: Icons.timer_outlined,
      result: "2-3 PM",
    ),
    HomeModel(
      cardData: "Most Active",
      icon: Icons.location_pin,
      result: "Women",
    ),
  ];
}
