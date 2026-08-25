enum AlertStage {
  sent,
  teamNotified,
  dispatched,
  resolved,
}

class EmergencyAlert {
  final String title;
  final String location;
  final String severity;

  AlertStage stage;

  final List<String> acknowledgedBy;

  EmergencyAlert(
    this.title,
    this.location,
    this.severity, {
    this.stage = AlertStage.sent,
    List<String>? acknowledgedBy,
  }) : acknowledgedBy = acknowledgedBy ?? [];

  String get stageLabel {
    switch (stage) {
      case AlertStage.sent:
        return 'Alert Sent';
      case AlertStage.teamNotified:
        return 'Team Notified';
      case AlertStage.dispatched:
        return 'Response Dispatched';
      case AlertStage.resolved:
        return 'Resolved';
    }
  }
}