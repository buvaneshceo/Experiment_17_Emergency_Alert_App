import '../models/emergency_alert.dart';

final List<EmergencyAlert> alerts = [
  EmergencyAlert(
    'Water Leak - Block A',
    'Block A',
    'Medium',
    stage: AlertStage.resolved,
    acknowledgedBy: [
      'Security Team',
      'Facilities Mgr',
      'Fire Marshal',
    ],
  ),

  EmergencyAlert(
    'Power Outage - Zone 2',
    'Zone 2',
    'High',
    stage: AlertStage.dispatched,
    acknowledgedBy: [
      'Security Team',
      'Facilities Mgr',
    ],
  ),
];