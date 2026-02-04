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
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:project/core/resourses/app_colors.dart';
import 'package:project/core/resourses/app_text_styles.dart';
import 'package:project/features/home/cubit/home_cubit.dart';
import 'package:project/features/home/models/home_model.dart';
import 'package:project/features/home/widgets/custom_home_card.dart'
    hide HomeModel;
import 'package:project/features/home/widgets/gender_distribution_card.dart';
import 'package:project/features/home/widgets/today_vs_yesterday.dart';
import 'package:project/features/home/widgets/visitor_per_houre_chart.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});
  final List homeList = HomeModel.homeModelList;
  final List compList = [
    'total_visitors',
    'section_name',
    'male_count',
    'female_count',
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: BlocProvider(
          create: (context) => AnalyticsCubit()..fetchLiveAnalytics(),
          child: BlocBuilder<AnalyticsCubit, AnalyticsState>(
            builder: (context, state) {
              if (state is AnalyticsLoading) {
                return const Center(child: CircularProgressIndicator());
              } else if (state is AnalyticsLoaded) {
                final data = state.data;
                return SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Today's Overview",
                        style: AppTextStyles.black20W500,
                      ),
                      Text(
                        "Saturday, Dec 6, 2025",
                        style: AppTextStyles.gray3E314W400,
                      ),
                      SizedBox(height: 10.h),

                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 10,
                              mainAxisSpacing: 10,
                            ),
                        itemCount: 4,
                        itemBuilder: (context, index) {
                          return CustomHomeCard(
                            text: homeList[index].cardData,
                            result: data[0][compList[index]],
                            icon: homeList[index].icon,
                          );
                        },
                      ),

                      SizedBox(height: 16.h),

                      const VisitorsPerHourChart(),
                      SizedBox(height: 16.h),
                      const GenderDistributionCard(),
                      SizedBox(height: 16.h),
                      const TodayVsYesterdayCard(),
                    ],
                  ),
                );
              } else if (state is AnalyticsError) {
                return Center(child: Text(state.message));
              }
              return const SizedBox();
            },
          ),
        ),
      ),
    );
  }
}
