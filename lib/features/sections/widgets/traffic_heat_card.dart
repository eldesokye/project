import 'package:flutter/material.dart';

class TrafficHeatWidget extends StatelessWidget {
  final List<HeatData> data;

  const TrafficHeatWidget({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Traffic Heat Level',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 24),
          ...data.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 20.0),
              child: TrafficIndicatorRow(item: item),
            ),
          ),
        ],
      ),
    );
  }
}

class TrafficIndicatorRow extends StatelessWidget {
  final HeatData item;

  const TrafficIndicatorRow({super.key, required this.item});

  // Helper to determine color based on percentage
  Color _getBarColor(double value) {
    if (value >= 0.8) return Colors.redAccent;
    if (value >= 0.6) return Colors.orange;
    if (value >= 0.4) return Colors.amber;
    return Colors.green;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              item.label,
              style: const TextStyle(fontSize: 16, color: Colors.blueGrey),
            ),
            Text(
              '${(item.value * 100).toInt()}%',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: LinearProgressIndicator(
            value: item.value,
            minHeight: 8,
            backgroundColor: Colors.grey.withOpacity(0.1),
            valueColor: AlwaysStoppedAnimation<Color>(_getBarColor(item.value)),
          ),
        ),
      ],
    );
  }
}

// Simple data model for the widget
class HeatData {
  final String label;
  final double value; // 0.0 to 1.0

  HeatData(this.label, this.value);
}
