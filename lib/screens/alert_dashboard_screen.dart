import 'package:flutter/material.dart';

import '../data/alert_data.dart';
import '../models/emergency_alert.dart';
import '../widgets/alert_card.dart';
import 'send_alert_screen.dart';
import 'escalation_screen.dart';

class AlertDashboardScreen extends StatefulWidget {
  const AlertDashboardScreen({super.key});

  @override
  State<AlertDashboardScreen> createState() =>
      _AlertDashboardScreenState();
}

class _AlertDashboardScreenState
    extends State<AlertDashboardScreen> {

  Future<void> _sendAlert() async {
    final created = await Navigator.push<EmergencyAlert>(
      context,
      MaterialPageRoute(
        builder: (_) => const SendAlertScreen(),
      ),
    );

    if (created != null) {
      debugPrint(
        'New alert created: ${created.title}',
      );

      setState(() {
        alerts.insert(0, created);
      });

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Emergency alert broadcast successfully',
          ),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  EmergencyAlert? get mostUrgentAlert {
    if (alerts.isEmpty) {
      return null;
    }

    const severityOrder = {
      'Critical': 4,
      'High': 3,
      'Medium': 2,
      'Low': 1,
    };

    final sorted = [...alerts];

    sorted.sort(
      (a, b) =>
          (severityOrder[b.severity] ?? 0)
              .compareTo(severityOrder[a.severity] ?? 0),
    );

    return sorted.first;
  }

  @override
  Widget build(BuildContext context) {
    final urgent = mostUrgentAlert;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Alert Dashboard',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.red.shade700,
        foregroundColor: Colors.white,
      ),

      body: alerts.isEmpty
          ? const Center(
              child: Text(
                'No emergency alerts available',
              ),
            )
          : RefreshIndicator(
              onRefresh: () async {
                setState(() {});
              },
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [

                  if (urgent != null) ...[
                    const Text(
                      'MOST URGENT ALERT',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: Colors.red,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Card(
                      color: Colors.red.shade50,
                      elevation: 3,
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [

                            Row(
                              children: [
                                const Icon(
                                  Icons.emergency,
                                  color: Colors.red,
                                  size: 30,
                                ),

                                const SizedBox(width: 10),

                                Expanded(
                                  child: Text(
                                    urgent.title,
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight:
                                          FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 10),

                            Text(
                              'Location: ${urgent.location}',
                            ),

                            const SizedBox(height: 5),

                            Text(
                              'Severity: ${urgent.severity}',
                            ),

                            const SizedBox(height: 5),

                            Text(
                              'Status: ${urgent.stageLabel}',
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),
                  ],

                  Row(
                    children: [
                      const Text(
                        'Recent Alerts',
                        style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const Spacer(),

                      Text(
                        '${alerts.length} Alerts',
                        style: TextStyle(
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  ...alerts.map(
                    (alert) => AlertCard(
                      alert: alert,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                EscalationScreen(
                              alert: alert,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),

      floatingActionButton:
          FloatingActionButton.extended(
        onPressed: _sendAlert,
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add_alert),
        label: const Text('Send Alert'),
      ),
    );
  }
}