import 'package:fake_medicine_detection_app/core/constants/app_constants.dart';
import 'package:fake_medicine_detection_app/features/scan/models/scan_result_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// ScanProvider handles medicine verification logic using a rule-based engine.
/// MVP: Simple rule-based risk calculation (0-100 score).
/// LATER: Will add AI predictions to the score.
class ScanProvider extends StateNotifier<AsyncValue<void>> {
  ScanProvider() : super(const AsyncValue.data(null));

  /// Verify a QR code or barcode against trusted records.
  /// MVP: Uses curated mock data. In production, this calls the backend API.
  Future<ScanResultModel> verifyCode({
    required String code,
    required String type, // 'qr' or 'barcode'
  }) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    // MVP: Curated medicine database (mock data for demonstration)
    // In production, this data comes from DRAP, manufacturers, and verified sources
    final _medicineDatabase = {
      'QR123456789': _createPanadolResult(),
      'QR987654321': _createAmoxicillinResult(),
      'BARCODE123456': _createPanadolResult(barcode: 'BARCODE123456'),
      'UNKNOWNQR999': ScanResultModel.unknown(code: 'UNKNOWNQR999', scanType: type),
    };

    final result = _medicineDatabase[code.toUpperCase()];

    if (result == null) {
      return ScanResultModel.unknown(code: code, scanType: type);
    }

    return result;
  }

  ScanResultModel _createPanadolResult({String? barcode}) {
    return ScanResultModel.verified(
      medicineName: 'Paracetamol',
      brandName: 'Panadol',
      manufacturer: 'GSK Consumer Healthcare',
      registrationNumber: 'DRAP-REG-001234',
      batchNumber: 'BATCH-2024-001',
      scanType: barcode != null ? 'barcode' : 'qr',
      riskScore: 15,
      riskLevel: AppConstants.riskLow,
      checksPassed: [
        'QR/Barcode format valid',
        'Manufacturer matches trusted records',
        'Registration number found in database',
        'No recall alerts for this batch',
      ],
      checksFailed: [],
      missingInformation: ['Batch expiry date not scanned'],
      reasons: [
        'Medicine is registered with DRAP.',
        'Manufacturer details match official records.',
        'No safety alerts found for this batch.',
      ],
      recommendedAction:
          'Medicine appears genuine. Always check expiry date before use.',
      dataSource: AppConstants.sourceOfficial,
      lastUpdateDate: '2024-01-15',
    );
  }

  ScanResultModel _createAmoxicillinResult() {
    return ScanResultModel.verified(
      medicineName: 'Amoxicillin',
      brandName: 'Amoxil',
      manufacturer: 'PharmaCo Ltd',
      registrationNumber: 'DRAP-REG-005678',
      batchNumber: 'BATCH-2024-015',
      scanType: 'qr',
      riskScore: 45,
      riskLevel: AppConstants.riskMedium,
      checksPassed: [
        'QR code format valid',
        'Manufacturer is registered',
      ],
      checksFailed: [
        'Batch number not found in manufacturer records',
        'Registration number format inconsistent',
      ],
      missingInformation: [
        'Batch number verification',
        'Expiry date confirmation',
      ],
      reasons: [
        'Manufacturer is registered but batch data is incomplete.',
        'Registration number format does not match expected pattern.',
        'Medium risk due to missing batch verification.',
      ],
      recommendedAction:
          'Consult a pharmacist before use. Verify batch number with manufacturer.',
      dataSource: AppConstants.sourceManufacturer,
      lastUpdateDate: '2024-01-10',
    );
  }
}

/// Provider instance for ScanProvider
final scanProvider = StateNotifierProvider<ScanProvider, AsyncValue<void>>(
  (ref) => ScanProvider(),
);