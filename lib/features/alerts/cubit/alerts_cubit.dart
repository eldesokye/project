import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/alert_model.dart';
import 'alerts_state.dart';

class AlertsCubit extends Cubit<AlertsState> {
  AlertsCubit() : super(AlertsInitial());

  void loadAlerts() {
    // 🔹 Mock Data (بدل API)
    final alerts = <AlertModel>[
      AlertModel(
        title: 'Queue Alert',
        description: 'High queue detected at cashier counter 2',
        time: '5 min ago',
        type: AlertType.warning,
      ),
      AlertModel(
        title: 'Traffic Update',
        description: 'Store traffic increased by 12% today',
        time: '15 min ago',
        type: AlertType.success,
      ),
      AlertModel(
        title: 'Daily Report Ready',
        description: 'Your daily analytics report is ready to view',
        time: '1 hour ago',
        type: AlertType.info,
      ),
      AlertModel(
        title: 'System Status',
        description: 'All cameras and sensors are working normally',
        time: '2 hours ago',
        type: AlertType.success,
      ),
      AlertModel(
        title: 'Peak Hour Reminder',
        description: 'Approaching peak hours (2–4 PM)',
        time: '3 hours ago',
        type: AlertType.reminder,
      ),
    ];

    emit(AlertsLoaded(alerts));
  }
}
