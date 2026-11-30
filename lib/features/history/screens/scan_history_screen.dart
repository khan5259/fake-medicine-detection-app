import 'package:fake_medicine_detection_app/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

/// ScanHistoryScreen shows the user's scan history.
/// MVP: Guest history stored locally; registered users get cross-device history.
class ScanHistoryScreen extends StatefulWidget {
  const ScanHistoryScreen({super.key});

  @override
  State<ScanHistoryScreen> createState() => _ScanHistoryScreenState();
}

class _ScanHistoryScreenState extends State<ScanHistoryScreen> {
  // MVP: Mock history data - in production this comes from local storage or backend
  final List<Map<String, String>> _history = [
    {
      'medicine': 'Panadol',
      'brand': 'Paracetamol',
      'risk': 'Low',
      'date': 'Today, 10:30 AM',
      'type': 'QR',
    },
    {
      'medicine': 'Amoxil',
      'brand': 'Amoxicillin',
      'risk': 'Medium',
      'date': 'Yesterday, 3:15 PM',
      'type': 'Barcode',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Scan History'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () {
              setState(() => _history.clear());
            },
          ),
        ],
      ),
      body: _history.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.history, size: 64, color: AppTheme.textSecondary),
                  SizedBox(height: 16),
                  Text('No scan history', style: TextStyle(fontSize: 18, color: AppTheme.textSecondary)),
                  Text('Your scans will appear here.', style: TextStyle(fontSize: 14, color: AppTheme.textSecondary)),
                ],
              ),
            )
          : ListView.builder(
              itemCount: _history.length,
              itemBuilder: (context, index) {
                final item = _history[index];
                return ListTile(
                  leading: const Icon(Icons.medication, color: AppTheme.primaryColor),
                  title: Text(
                    '${item['medicine']} (${item['brand']})',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text(
                    '${item['type']} scan • ${item['date']}',
                  ),
                  trailing: Chip(
                    label: Text(item['risk']!),
                    backgroundColor: item['risk'] == 'Low'
                        ? AppTheme.riskLowColor.withValues(alpha: 0.2)
                        : AppTheme.riskMediumColor.withValues(alpha: 0.2),
                  ),
                  onTap: () {
                    // Open scan result detail
                  },
                );
              },
            ),
    );
  }
}