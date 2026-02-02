enum AlertType {
  warning,
  success,
  info,
  reminder,
}

class AlertModel {
  final String title;
  final String description;
  final String time;
  final AlertType type;

  AlertModel({
    required this.title,
    required this.description,
    required this.time,
    required this.type,
  });
}
