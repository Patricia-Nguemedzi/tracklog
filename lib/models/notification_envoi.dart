/// Une notification affichée dans l'écran Notifications.
class NotificationEnvoi {
  NotificationEnvoi({
    required this.message,
    required this.date,
    this.lue = false,
  });

  final String message;
  final DateTime date;
  bool lue;
}