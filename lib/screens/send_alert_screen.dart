import 'package:flutter/material.dart';

import '../models/emergency_alert.dart';

class SendAlertScreen extends StatefulWidget {
  const SendAlertScreen({super.key});

  @override
  State<SendAlertScreen> createState() =>
      _SendAlertScreenState();
}

class _SendAlertScreenState
    extends State<SendAlertScreen> {

  final GlobalKey<FormState> _formKey =
      GlobalKey<FormState>();

  final TextEditingController _titleController =
      TextEditingController();

  final TextEditingController _locationController =
      TextEditingController();

  String severity = 'Medium';

  @override
  void dispose() {
    _titleController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  void _broadcastAlert() {
    final isValid =
        _formKey.currentState!.validate();

    if (!isValid) {
      debugPrint(
        'Alert form validation failed',
      );

      return;
    }

    final title =
        _titleController.text.trim();

    final location =
        _locationController.text.trim();

    final EmergencyAlert newAlert =
        EmergencyAlert(
      title,
      location,
      severity,
    );

    debugPrint(
      'Broadcasting alert: ${newAlert.title}',
    );

    Navigator.pop(
      context,
      newAlert,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Send Alert',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.red.shade700,
        foregroundColor: Colors.white,
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.red.shade50,
                    borderRadius:
                        BorderRadius.circular(12),
                    border: Border.all(
                      color: Colors.red.shade100,
                    ),
                  ),
                  child: const Row(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.warning_amber,
                        color: Colors.red,
                        size: 30,
                      ),

                      SizedBox(width: 12),

                      Expanded(
                        child: Text(
                          'Broadcast an emergency alert to the response team.',
                          style: TextStyle(
                            fontWeight:
                                FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                const Text(
                  'Alert Information',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 18),

                TextFormField(
                  controller: _titleController,
                  textInputAction:
                      TextInputAction.next,
                  decoration:
                      const InputDecoration(
                    labelText: 'Alert Title',
                    hintText:
                        'Example: Fire reported in Block A',
                    prefixIcon:
                        Icon(Icons.warning),
                    border:
                        OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null ||
                        value.trim().isEmpty) {
                      return 'Required';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 18),

                TextFormField(
                  controller: _locationController,
                  textInputAction:
                      TextInputAction.done,
                  decoration:
                      const InputDecoration(
                    labelText:
                        'Affected Location',
                    hintText:
                        'Example: Block A - Ground Floor',
                    prefixIcon:
                        Icon(Icons.location_on),
                    border:
                        OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null ||
                        value.trim().isEmpty) {
                      return 'Required';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 18),

                DropdownButtonFormField<String>(
                  value: severity,

                  decoration:
                      const InputDecoration(
                    labelText: 'Severity',
                    prefixIcon:
                        Icon(Icons.priority_high),
                    border:
                        OutlineInputBorder(),
                  ),

                  items: const [
                    DropdownMenuItem(
                      value: 'Low',
                      child: Text('Low'),
                    ),

                    DropdownMenuItem(
                      value: 'Medium',
                      child: Text('Medium'),
                    ),

                    DropdownMenuItem(
                      value: 'High',
                      child: Text('High'),
                    ),

                    DropdownMenuItem(
                      value: 'Critical',
                      child: Text('Critical'),
                    ),
                  ],

                  onChanged: (value) {
                    if (value == null) {
                      return;
                    }

                    setState(() {
                      severity = value;
                    });
                  },
                ),

                const SizedBox(height: 30),

                SizedBox(
                  width: double.infinity,
                  height: 54,
                  child: ElevatedButton.icon(
                    onPressed: _broadcastAlert,

                    style:
                        ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor:
                          Colors.white,
                      shape:
                          RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(10),
                      ),
                    ),

                    icon: const Icon(
                      Icons.campaign,
                    ),

                    label: const Text(
                      'Broadcast Alert',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                const Center(
                  child: Text(
                    'Offline demonstration - no real notification is sent.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}