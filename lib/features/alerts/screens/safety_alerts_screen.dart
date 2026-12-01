import 'package:fake_medicine_detection_app/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

/// SafetyAlertsScreen shows critical warnings and recall information.
/// MVP: Show critical warnings when an affected medicine is scanned.
class SafetyAlertsScreen extends StatefulWidget {
  const SafetyAlertsScreen({super.key});

  @override
  State<SafetyAlertsScreen> createState() => _SafetyAlertsScreenState();
}

class _SafetyAlertsScreenState extends State<SafetyAlertsScreen> {
  // MVP: Curated mock recall data - in production comes from DRAP/official sources
  final List<Map<String, String>> _alerts = [
    {
      'medicine': 'Batch X Medicine',
      'brand': 'Example Brand',
      'alert': 'Recalled due to contamination concerns',
      'authority': 'DRAP',
      'date': '2024-01-10',
      'severity': 'High',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Safety Alerts')),
      body: _alerts.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.notifications_none, size: 64, color: AppTheme.textSecondary),
                  SizedBox(height: 16),
                  Text('No active safety alerts', style: TextStyle(fontSize: 18, color: AppTheme.textSecondary)),
                  Text('Check back for updates from official sources.', style: TextStyle(fontSize: 14, color: AppTheme.textSecondary)),
                ],
              ),
            )
          : ListView.builder(
              itemCount: _alerts.length,
              itemBuilder: (context, index) {
                final a = _alerts[index];
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.warning, color: AppTheme.errorColor),
                            const SizedBox(width: 8),
                            const Expanded(
                              child: Text(
                                'SAFETY ALERT',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: AppTheme.errorColor,
                                ),
                              ),
                            ),
                            Chip(
                              label: Text(a['severity']!),
                              backgroundColor: AppTheme.errorColor.withValues(alpha: 0.2),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          '${a['medicine']} (${a['brand']})',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(a['alert']!),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            const Icon(Icons.person, size: 16, color: AppTheme.textSecondary),
                            const SizedBox(width: 4),
                            Text(
                              'Issued by: ${a['authority']}',
                              style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary),
                            ),
                            const SizedBox(width: 16),
                            const Icon(Icons.calendar_today, size: 16, color: AppTheme.textSecondary),
                            const SizedBox(width: 4),
                            Text(
                              a['date']!,
                              style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}