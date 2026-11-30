import 'package:fake_medicine_detection_app/core/constants/app_constants.dart';
import 'package:fake_medicine_detection_app/core/theme/app_theme.dart';
import 'package:fake_medicine_detection_app/features/scan/models/scan_result_model.dart';
import 'package:fake_medicine_detection_app/features/scan/providers/scan_provider.dart';
import 'package:fake_medicine_detection_app/features/result/screens/scan_result_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

/// ScannerScreen handles QR code and barcode scanning using the device camera.
/// MVP requirement: QR code verification and barcode verification.
class ScannerScreen extends ConsumerStatefulWidget {
  const ScannerScreen({super.key});

  @override
  ConsumerState<ScannerScreen> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends ConsumerState<ScannerScreen> {
  bool _isProcessing = false;

  void _onDetect(BarcodeCapture capture, WidgetRef ref) {
    if (_isProcessing) return;

    final barcodes = capture.barcodes;
    if (barcodes.isEmpty) return;

    final barcode = barcodes.first;
    final rawValue = barcode.rawValue;
    if (rawValue == null || rawValue.isEmpty) return;

    setState(() => _isProcessing = true);

    final scanType = barcode.format.toString().contains('QR')
        ? 'qr'
        : 'barcode';

    // Trigger verification via the scan provider
    ref.read(scanProvider.notifier).verifyCode(
          code: rawValue,
          type: scanType,
        ).then((result) {
      if (mounted) {
        setState(() => _isProcessing = false);
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => ScanResultScreen(result: result),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Scan Medicine'),
        actions: [
          IconButton(
            icon: const Icon(Icons.flash_on),
            onPressed: () {
              // Toggle torch - implemented in MobileScannerController
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            flex: 3,
            child: MobileScanner(
              onDetect: (capture) => _onDetect(capture, ref),
            ),
          ),
          Expanded(
            flex: 1,
            child: Container(
              color: AppTheme.primaryColor,
              child: const Center(
                child: Text(
                  'Point camera at QR code or barcode',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Flash/toggle camera
        },
        backgroundColor: AppTheme.primaryColor,
        child: const Icon(Icons.flash_on, color: Colors.white),
      ),
    );
  }
}

