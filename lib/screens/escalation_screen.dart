import 'package:flutter/material.dart';

import '../models/emergency_alert.dart';
import 'acknowledgement_screen.dart';

class EscalationScreen extends StatelessWidget {
  final EmergencyAlert alert;

  const EscalationScreen({
    super.key,
    required this.alert,
  });

  static const stages = [
    'Alert Sent',
    'Team Notified',
    'Response Dispatched',
    'Resolved',
  ];

  @override
  Widget build(BuildContext context) {
    final current = alert.stage.index;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Escalation Tracking',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.red.shade700,
        foregroundColor: Colors.white,
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [

          Card(
            elevation: 2,
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [

                  Text(
                    alert.title,
                    style: const TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Row(
                    children: [
                      const Icon(
                        Icons.location_on,
                        size: 18,
                      ),

                      const SizedBox(width: 5),

                      Text(alert.location),
                    ],
                  ),

                  const SizedBox(height: 8),

                  Text(
                    'Severity: ${alert.severity}',
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 30),

          const Text(
            'Emergency Lifecycle',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          ...List.generate(
            stages.length,
            (index) {
              final completed =
                  index <= current;

              final isCurrent =
                  index == current;

              return Row(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [

                  Column(
                    children: [
                      CircleAvatar(
                        radius: 18,
                        backgroundColor:
                            completed
                                ? Colors.green
                                : Colors.grey.shade300,
                        child: Icon(
                          completed
                              ? Icons.check
                              : Icons.circle,
                          size: 16,
                          color: completed
                              ? Colors.white
                              : Colors.grey,
                        ),
                      ),

                      if (index <
                          stages.length - 1)
                        Container(
                          width: 2,
                          height: 55,
                          color: index < current
                              ? Colors.green
                              : Colors.grey.shade300,
                        ),
                    ],
                  ),

                  const SizedBox(width: 16),

                  Expanded(
                    child: Container(
                      margin:
                          const EdgeInsets.only(
                        bottom: 20,
                      ),
                      padding:
                          const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: isCurrent
                            ? Colors.green.shade50
                            : Colors.grey.shade50,
                        borderRadius:
                            BorderRadius.circular(10),
                        border: Border.all(
                          color: isCurrent
                              ? Colors.green
                              : Colors.grey.shade300,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          Text(
                            stages[index],
                            style: TextStyle(
                              fontWeight:
                                  FontWeight.bold,
                              color: isCurrent
                                  ? Colors.green.shade800
                                  : Colors.black87,
                            ),
                          ),

                          if (isCurrent) ...[
                            const SizedBox(height: 5),

                            const Text(
                              'Current Status',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.green,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),

      floatingActionButton:
          FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
                  AcknowledgementScreen(
                alert: alert,
              ),
            ),
          );
        },
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.fact_check),
        label: const Text(
          'Acknowledgements',
        ),
      ),
    );
  }
}