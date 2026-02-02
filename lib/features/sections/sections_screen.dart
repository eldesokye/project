import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:project/core/resourses/app_colors.dart';
import 'package:project/core/resourses/app_text_styles.dart';
import 'package:project/features/sections/models/section_model.dart';
import 'package:project/features/sections/widgets/custom_section_card.dart';


class SectionsScreen extends StatelessWidget {
   SectionsScreen({super.key , });
  final List sectionList =SectionModel.sectionModelList;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: Padding(
          padding:  REdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
               Text("Store Section", style: AppTextStyles.black20W500),
              Text("Analytics by department", style: AppTextStyles.gray3E314W400),
              Expanded(
                child: ListView.separated(
                itemCount: SectionModel.sectionModelList.length,
                itemBuilder:(context, index) {
                  return
                  CustomSectionCard(
                    cardName: sectionList[index].text, 
                    primaryCardColor:sectionList[index].primaryCardColor, 
                    containerColor:sectionList[index].containerColor , 
                    icon: sectionList[index].icon);
                
                  
                }    ,
                separatorBuilder: (context, index) => SizedBox(height: 5.h,),
                
                          
                           
                 
                
                 
                
                          ),
              ),
            ],
            
                ),
        ),
          ),
    );
  }
}
