import 'package:flutter/material.dart';

import '../models/emergency_alert.dart';
import 'status_badge.dart';

class AlertCard extends StatelessWidget {
  final EmergencyAlert alert;
  final VoidCallback onTap;

  const AlertCard({
    super.key,
    required this.alert,
    required this.onTap,
  });

  Color getSeverityColor() {
    switch (alert.severity) {
      case 'Low':
        return Colors.green;

      case 'Medium':
        return Colors.orange;

      case 'High':
        return Colors.deepOrange;

      case 'Critical':
        return Colors.red;

      default:
        return Colors.grey;
    }
  }

  IconData getSeverityIcon() {
    switch (alert.severity) {
      case 'Low':
        return Icons.info_outline;

      case 'Medium':
        return Icons.warning_amber;

      case 'High':
        return Icons.warning;

      case 'Critical':
        return Icons.error;

      default:
        return Icons.info;
    }
  }

  @override
  Widget build(BuildContext context) {
    final severityColor = getSeverityColor();

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor:
                        severityColor.withOpacity(0.12),
                    child: Icon(
                      getSeverityIcon(),
                      color: severityColor,
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: Text(
                      alert.title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  StatusBadge(
                    text: alert.severity,
                    color: severityColor,
                  ),
                ],
              ),

              const SizedBox(height: 12),

              Row(
                children: [
                  const Icon(
                    Icons.location_on_outlined,
                    size: 18,
                    color: Colors.grey,
                  ),

                  const SizedBox(width: 5),

                  Expanded(
                    child: Text(
                      alert.location,
                      style: TextStyle(
                        color: Colors.grey.shade700,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              Row(
                children: [
                  const Icon(
                    Icons.track_changes,
                    size: 18,
                  ),

                  const SizedBox(width: 5),

                  Text(
                    alert.stageLabel,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const Spacer(),

                  const Icon(
                    Icons.arrow_forward_ios,
                    size: 14,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}