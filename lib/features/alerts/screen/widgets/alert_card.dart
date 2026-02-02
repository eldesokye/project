import 'package:flutter/material.dart';
import '../../data/alert_model.dart';

class AlertCard extends StatelessWidget {
  final AlertModel alert;

  const AlertCard({super.key, required this.alert});

  IconData getIcon() {
    switch (alert.type) {
      case AlertType.warning:
        return Icons.error_outline;
      case AlertType.success:
        return Icons.trending_up;
      case AlertType.info:
        return Icons.info_outline;
      case AlertType.reminder:
        return Icons.notifications_none;
    }
  }

  Color getColor() {
    switch (alert.type) {
      case AlertType.warning:
        return Colors.red;
      case AlertType.success:
        return Colors.green;
      case AlertType.info:
        return Colors.blue;
      case AlertType.reminder:
        return Colors.purple;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: getColor().withOpacity(0.15),
            child: Icon(getIcon(), color: getColor()),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  alert.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Text(alert.description),
                const SizedBox(height: 6),
                Text(
                  alert.time,
                  style: const TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
