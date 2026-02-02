import 'package:project/features/alerts/data/alert_model.dart';

abstract class AlertsState {}

class AlertsInitial extends AlertsState {}

class AlertsLoaded extends AlertsState {
  final List<AlertModel> alerts;

  AlertsLoaded(this.alerts);
}
