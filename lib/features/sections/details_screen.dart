import 'package:flutter/material.dart';
import 'package:project/core/resourses/app_text_styles.dart';
import 'package:project/features/alerts/data/alert_model.dart';
import 'package:project/features/alerts/screen/widgets/alert_card.dart';
import 'package:project/features/home/widgets/visitor_per_houre_chart.dart';
import 'package:project/features/sections/widgets/stat_card.dart';
import 'package:project/features/sections/widgets/traffic_heat_card.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Back To Sections", style: AppTextStyles.gray3E316W500),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              const Icon(Icons.man),
              Text("Men", style: AppTextStyles.black20W500),
            ],
          ),
          Text("Detailed analytics", style: AppTextStyles.gray3E314W400),
          const Row(
            children: [
              Expanded(
                child: StatCard(
                  title: "Total Visitors",
                  value: "142",
                  icon: Icons.person_outline,
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: StatCard(
                  title: "Avg Stay Time",
                  value: "8.5 min",
                  icon: Icons.timer_outlined,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          const VisitorsPerHourChart(),
          const SizedBox(height: 12),
          TrafficHeatWidget(
            data: [
              HeatData('Entrance', 0.80),
              HeatData('Display 1', 0.65),
              HeatData('Display 2', 0.45),
              HeatData('Fitting Rooms', 0.90),
              HeatData('Checkout', 0.30),
            ],
          ),
          const SizedBox(height: 12),
          AlertCard(
            alert: AlertModel(
              title: 'AI Insight',
              description:
                  'Traffic increased 12% today compared to yesterday. Fitting rooms are experiencing high traffic.',
              time: '',
              type: AlertType.success,
            ),
          ),
        ],
      ),
    );
  }
}
