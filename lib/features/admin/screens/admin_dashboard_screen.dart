import 'package:fake_medicine_detection_app/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

/// AdminDashboardScreen is the minimal web admin panel for MVP.
/// MVP: Manage medicines, manufacturers, recalls, and data sources.
class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Admin Dashboard')),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.admin_panel_settings, size: 64, color: AppTheme.textSecondary),
            SizedBox(height: 16),
            Text('Admin Panel', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text('Manage medicines, manufacturers, recalls, and data sources.',
                style: TextStyle(fontSize: 14, color: AppTheme.textSecondary)),
            SizedBox(height: 24),
            Text('Full admin dashboard coming in a future update.',
                style: TextStyle(fontSize: 14, color: AppTheme.textSecondary)),
          ],
        ),
      ),
    );
  }
}