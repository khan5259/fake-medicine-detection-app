import 'package:fake_medicine_detection_app/core/constants/app_constants.dart';
import 'package:fake_medicine_detection_app/core/theme/app_theme.dart';
import 'package:fake_medicine_detection_app/features/scan/models/scan_result_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ScanResultScreen extends ConsumerStatefulWidget {
  final ScanResultModel result;
  const ScanResultScreen({super.key, required this.result});

  @override
  ConsumerState<ScanResultScreen> createState() => _ScanResultScreenState();
}

class _ScanResultScreenState extends ConsumerState<ScanResultScreen> {
  @override
  Widget build(BuildContext context) {
    final riskColor = AppTheme.riskColor(widget.result.riskLevel);
    final riskIcon = AppTheme.riskIcon(widget.result.riskLevel);

    return Scaffold(
      appBar: AppBar(title: const Text('Verification Result')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(widget.result.medicineName, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppTheme.textPrimary), textAlign: TextAlign.center),
            const SizedBox(height: 8),
            Text('Brand: ${widget.result.brandName}', style: const TextStyle(fontSize: 16, color: AppTheme.textSecondary), textAlign: TextAlign.center),
            const SizedBox(height: 8),
            Text('Manufacturer: ${widget.result.manufacturer}', style: const TextStyle(fontSize: 16, color: AppTheme.textSecondary), textAlign: TextAlign.center),
            const SizedBox(height: 24),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(color: riskColor.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(16), border: Border.all(color: riskColor, width: 2)),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(riskIcon, color: riskColor, size: 32),
                      const SizedBox(width: 12),
                      Text('Risk Level: ${widget.result.riskLevel}', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: riskColor)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text('Score: ${widget.result.riskScore} / 100', style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: AppTheme.textPrimary)),
                  const SizedBox(height: 8),
                  Text(_riskDesc(widget.result.riskLevel), style: TextStyle(fontSize: 14, color: riskColor, fontWeight: FontWeight.w500), textAlign: TextAlign.center),
                ],
              ),
            ),
            if (widget.result.isRecalled) ...[
              const SizedBox(height: 24),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppTheme.errorColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppTheme.errorColor),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.warning, color: AppTheme.errorColor),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'RECALL ALERT',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: AppTheme.errorColor,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            widget.result.recallReason ??
                                'This batch is recalled.',
                            style: const TextStyle(fontSize: 14),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 24),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Medicine Details',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 12),
                    if (widget.result.registrationNumber != null)
                      _row('Registration No.', widget.result.registrationNumber!),
                    if (widget.result.batchNumber != null)
                      _row('Batch No.', widget.result.batchNumber!),
                    _row('Data Source', widget.result.dataSource),
                    _row('Last Updated', widget.result.lastUpdateDate),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            if (widget.result.checksPassed.isNotEmpty)
              _sec('Checks Passed', AppTheme.successColor,
                  Icons.check_circle, widget.result.checksPassed),
            const SizedBox(height: 16),
            if (widget.result.checksFailed.isNotEmpty)
              _sec('Checks Failed', AppTheme.errorColor,
                  Icons.error, widget.result.checksFailed),
            const SizedBox(height: 16),
            if (widget.result.missingInformation.isNotEmpty)
              _sec('Missing Information', AppTheme.accentColor,
                  Icons.info, widget.result.missingInformation),
            const SizedBox(height: 16),
            _sec('Reasons', AppTheme.primaryColor,
                Icons.info, widget.result.reasons),
            const SizedBox(height: 24),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppTheme.primaryColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AppTheme.primaryColor.withValues(alpha: 0.3),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Recommended Action',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.result.recommendedAction,
                    style: const TextStyle(fontSize: 14),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppTheme.textSecondary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                'Data Source: ${widget.result.dataSource} | Updated: ${widget.result.lastUpdateDate}',
                style: const TextStyle(
                  fontSize: 12,
                  color: AppTheme.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Report Ref: ${widget.result.reportReferenceNumber}',
              style: const TextStyle(
                fontSize: 12,
                color: AppTheme.textSecondary,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _riskDesc(String level) {
    switch (level) {
      case AppConstants.riskLow:
        return 'Low risk - Medicine appears genuine';
      case AppConstants.riskMedium:
        return 'Medium risk - Consult a pharmacist';
      case AppConstants.riskHigh:
        return 'High risk - Do not use';
      case AppConstants.riskUnknown:
        return 'Unknown - Insufficient information';
      default:
        return 'Unknown risk level';
    }
  }

  Widget _row(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 110,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 14,
                color: AppTheme.textSecondary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 14, color: AppTheme.textPrimary),
            ),
          ),
        ],
      ),
    );
  }

  Widget _sec(
      String title, Color color, IconData iconData, List<String> items) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(iconData, color: color),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: color,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ...items.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '\u2022 ',
                      style: TextStyle(color: AppTheme.textSecondary),
                    ),
                    Expanded(
                      child: Text(
                        item,
                        style: const TextStyle(fontSize: 14),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}