// // import 'package:flutter/material.dart';
// // import 'package:project/core/resourses/app_colors.dart';
// // import 'package:project/core/resourses/app_text_styles.dart';
// // import 'package:project/features/home/models/home_model.dart';
// // import 'package:project/features/home/widgets/gender_distribution_card.dart';
// // import 'package:project/features/home/widgets/today_vs_yesterday.dart';
// // import 'package:project/features/home/widgets/visitor_per_houre_chart.dart';

// // class HomeScreen extends StatelessWidget {
// //    HomeScreen({super.key});
// //   final List homeList = HomeModel.homeModelList;

// //   @override
// //   Widget build(BuildContext context) {
// //     return SafeArea(
// //       child: Scaffold(
// //         backgroundColor: AppColors.white,
// //         body: Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             Text("Today's Overview", style: AppTextStyles.black20W500),
// //             Text("Saturday, Dec 6, 2025", style: AppTextStyles.gray3E314W400),
// //             Expanded(
// //               child: GridView.builder(
// //                 gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
// //                   crossAxisCount: 2,
// //                   crossAxisSpacing: 10,

// //                 ),
// //                 itemCount: 4,
// //                 itemBuilder: (context, index) {
// //                   return CustomHomeCard(
// //                     text: homeList[index].cardData,
// //                      result: homeList[index].result,
// //                       icon: homeList[index].icon,);
// //                 },
// //               ),
// //             ),
// //              Expanded(
// //                child: ListView(
// //                        padding: const EdgeInsets.all(16),
// //                        children: const [
// //                          VisitorsPerHourChart(),
// //                          SizedBox(height: 16),
// //                          GenderDistributionCard(),
// //                          SizedBox(height: 16),
// //                          TodayVsYesterdayCard(),
// //                        ],
// //                      ),
// //              ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:project/core/resourses/app_colors.dart';
// import 'package:project/core/resourses/app_text_styles.dart';
// import 'package:project/features/home/models/home_model.dart';
// import 'package:project/features/home/widgets/custom_home_card.dart' hide HomeModel;
// import 'package:project/features/home/widgets/gender_distribution_card.dart';
// import 'package:project/features/home/widgets/today_vs_yesterday.dart';
// import 'package:project/features/home/widgets/visitor_per_houre_chart.dart';

// class HomeScreen extends StatelessWidget {
//   HomeScreen({super.key});
//   final List homeList = HomeModel.homeModelList;
//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Scaffold(
//         backgroundColor: AppColors.white,
//         body: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text("Today's Overview", style: AppTextStyles.black20W500),
//             Text("Saturday, Dec 6, 2025", style: AppTextStyles.gray3E314W400),
//             SizedBox(height: 10.h,),
//             Expanded(
//               child: GridView.builder(
//                 gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                   crossAxisCount: 2,
//                   crossAxisSpacing: 10,
//                 ),
//                 itemCount: 4,
//                 itemBuilder: (context, index) {
//                   return CustomHomeCard(
//                     text: homeList[index].cardData,
//                     result: homeList[index].result,
//                     icon: homeList[index].icon,
//                   );
//                 },
//               ),
//             ),
//             Expanded(
//               child: ListView(
//                 padding: const EdgeInsets.all(16),
//                 children: const [
//                   VisitorsPerHourChart(),
//                   SizedBox(height: 16),
//                   GenderDistributionCard(),
//                   SizedBox(height: 16),
//                   TodayVsYesterdayCard(),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:project/core/resourses/app_colors.dart';
import 'package:project/core/resourses/app_text_styles.dart';
import 'package:project/features/home/models/home_model.dart';
import 'package:project/features/home/widgets/custom_home_card.dart' hide HomeModel;
import 'package:project/features/home/widgets/gender_distribution_card.dart';
import 'package:project/features/home/widgets/today_vs_yesterday.dart';
import 'package:project/features/home/widgets/visitor_per_houre_chart.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});
  final List homeList = HomeModel.homeModelList;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Today's Overview", style: AppTextStyles.black20W500),
              Text("Saturday, Dec 6, 2025", style: AppTextStyles.gray3E314W400),
              SizedBox(height: 10.h),
              
              // Grid of cards
              GridView.builder(
                shrinkWrap: true, // مهم جداً عشان GridView جوه ScrollView
                physics: const NeverScrollableScrollPhysics(), // عشان ميعملش scroll مستقل
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemCount: 4,
                itemBuilder: (context, index) {
                  return CustomHomeCard(
                    text: homeList[index].cardData,
                    result: homeList[index].result,
                    icon: homeList[index].icon,
                  );
                },
              ),

              SizedBox(height: 16.h),

              // باقي الكروت والـcharts
              VisitorsPerHourChart(),
              SizedBox(height: 16.h),
              GenderDistributionCard(),
              SizedBox(height: 16.h),
              TodayVsYesterdayCard(),
            ],
          ),
        ),
      ),
    );
  }
}
