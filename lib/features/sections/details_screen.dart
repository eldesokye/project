import 'package:flutter/material.dart';
import 'package:project/core/resourses/app_text_styles.dart';
import 'package:project/features/sections/widgets/stat_card.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Back To Sections",style: AppTextStyles.gray3E316W500,),
        
      ),
      body: ListView(
        children: [
          Row(
            children: [
            const  Icon(Icons.man),
              Text("Men",style: AppTextStyles.black20W500,),
              
            ],
          ),
          Text("Detailed analytics",style: AppTextStyles.gray3E314W400,),
          const Row(
      children:  [
        Expanded(
          child: StatCard(title: "Total Visitors", value: "142",icon: Icons.person_outline,),
        ),
        SizedBox(width: 12),
        Expanded(
          child: StatCard(title: "Avg Stay Time", value: "8.5 min",icon: Icons.timer_outlined,),
        ),
      ],
    ),
   


        ],
      ),
    );
  }
}