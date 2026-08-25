import 'package:flutter/material.dart';

import '../models/emergency_alert.dart';

class AcknowledgementScreen
    extends StatelessWidget {

  final EmergencyAlert alert;

  const AcknowledgementScreen({
    super.key,
    required this.alert,
  });

  static const responders = [
    'Security Team',
    'Facilities Mgr',
    'Fire Marshal',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Acknowledgements',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.red.shade700,
        foregroundColor: Colors.white,
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [

          Card(
            color: Colors.red.shade50,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [

                  const Text(
                    'Alert',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    alert.title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    alert.location,
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),

          const Text(
            'Response Team',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          ...List.generate(
            responders.length,
            (index) {

              final responder =
                  responders[index];

              final acked =
                  alert.acknowledgedBy
                      .contains(responder);

              return Card(
                margin:
                    const EdgeInsets.only(
                  bottom: 10,
                ),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: acked
                        ? Colors.green.shade100
                        : Colors.orange.shade100,
                    child: Icon(
                      acked
                          ? Icons.check_circle
                          : Icons.hourglass_bottom,
                      color: acked
                          ? Colors.green
                          : Colors.orange,
                    ),
                  ),

                  title: Text(
                    responder,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  subtitle: Text(
                    acked
                        ? 'Alert acknowledged'
                        : 'Waiting for acknowledgement',
                  ),

                  trailing: Text(
                    acked ? 'ACK' : 'PENDING',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: acked
                          ? Colors.green
                          : Colors.orange,
                    ),
                  ),
                ),
              );
            },
          ),

          const SizedBox(height: 20),

          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  const Icon(
                    Icons.fact_check,
                    color: Colors.green,
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: Text(
                      '${alert.acknowledgedBy.length} of '
                      '${responders.length} responders acknowledged this alert.',
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}