import 'package:fake_medicine_detection_app/core/constants/app_constants.dart';

/// ScanResultModel represents the result of a medicine verification scan.
/// MVP requirement: Show risk score, level, reasons, passed/failed checks,
/// missing information, and recommended next action.

class ScanResultModel {
  final String id;
  final String medicineName;
  final String brandName;
  final String manufacturer;
  final String? registrationNumber;
  final String? batchNumber;
  final String? serialNumber;
  final String? barcode;
  final String? qrData;
  final String scanType;
  final int riskScore;
  final String riskLevel;
  final List<String> checksPassed;
  final List<String> checksFailed;
  final List<String> missingInformation;
  final List<String> reasons;
  final String recommendedAction;
  final bool isRecalled;
  final String? recallReason;
  final DateTime scanDateTime;
  final String dataSource;
  final String lastUpdateDate;
  final String reportReferenceNumber;

  ScanResultModel({
    required this.id,
    required this.medicineName,
    required this.brandName,
    required this.manufacturer,
    this.registrationNumber,
    this.batchNumber,
    this.serialNumber,
    this.barcode,
    this.qrData,
    required this.scanType,
    required this.riskScore,
    required this.riskLevel,
    required this.checksPassed,
    required this.checksFailed,
    required this.missingInformation,
    required this.reasons,
    required this.recommendedAction,
    this.isRecalled = false,
    this.recallReason,
    required this.scanDateTime,
    required this.dataSource,
    required this.lastUpdateDate,
    required this.reportReferenceNumber,
  });

  /// Create a result for an unknown/unregistered medicine
  factory ScanResultModel.unknown({
    required String code,
    required String scanType,
  }) {
    return ScanResultModel(
      id: code,
      medicineName: 'Not Found',
      brandName: 'Not Found',
      manufacturer: 'Not Found',
      scanType: scanType,
      riskScore: 0,
      riskLevel: AppConstants.riskUnknown,
      checksPassed: [],
      checksFailed: ['Database lookup'],
      missingInformation: [
        'Medicine name',
        'Brand name',
        'Manufacturer',
        'Registration number',
      ],
      reasons: [
        'This medicine is not registered in our database.',
        'Cannot verify authenticity without registered records.',
      ],
      recommendedAction:
          'Do not use this medicine until you verify it with a pharmacist or '
          'the manufacturer. Show the packaging to a qualified professional.',
      dataSource: AppConstants.sourceOfficial,
      lastUpdateDate: 'N/A',
      reportReferenceNumber: 'RPT-${DateTime.now().millisecondsSinceEpoch}',
      scanDateTime: DateTime.now(),
    );
  }

  /// Create a successful verification result
  factory ScanResultModel.verified({
    required String medicineName,
    required String brandName,
    required String manufacturer,
    required String scanType,
    required int riskScore,
    required String riskLevel,
    required List<String> checksPassed,
    required List<String> checksFailed,
    required List<String> missingInformation,
    required List<String> reasons,
    required String recommendedAction,
    String? registrationNumber,
    String? batchNumber,
    bool isRecalled = false,
    String? recallReason,
    String dataSource = AppConstants.sourceOfficial,
    String lastUpdateDate = 'Today',
  }) {
    return ScanResultModel(
      id: '${DateTime.now().millisecondsSinceEpoch}',
      medicineName: medicineName,
      brandName: brandName,
      manufacturer: manufacturer,
      registrationNumber: registrationNumber,
      batchNumber: batchNumber,
      scanType: scanType,
      riskScore: riskScore.clamp(0, 100),
      riskLevel: riskLevel,
      checksPassed: checksPassed,
      checksFailed: checksFailed,
      missingInformation: missingInformation,
      reasons: reasons,
      recommendedAction: recommendedAction,
      isRecalled: isRecalled,
      recallReason: recallReason,
      dataSource: dataSource,
      lastUpdateDate: lastUpdateDate,
      reportReferenceNumber: 'RPT-${DateTime.now().millisecondsSinceEpoch}',
      scanDateTime: DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'medicineName': medicineName,
        'brandName': brandName,
        'manufacturer': manufacturer,
        'registrationNumber': registrationNumber,
        'batchNumber': batchNumber,
        'serialNumber': serialNumber,
        'barcode': barcode,
        'qrData': qrData,
        'scanType': scanType,
        'riskScore': riskScore,
        'riskLevel': riskLevel,
        'checksPassed': checksPassed,
        'checksFailed': checksFailed,
        'missingInformation': missingInformation,
        'reasons': reasons,
        'recommendedAction': recommendedAction,
        'isRecalled': isRecalled,
        'recallReason': recallReason,
        'scanDateTime': scanDateTime.toIso8601String(),
        'dataSource': dataSource,
        'lastUpdateDate': lastUpdateDate,
        'reportReferenceNumber': reportReferenceNumber,
      };

  factory ScanResultModel.fromJson(Map<String, dynamic> json) => ScanResultModel(
        id: json['id'],
        medicineName: json['medicineName'],
        brandName: json['brandName'],
        manufacturer: json['manufacturer'],
        registrationNumber: json['registrationNumber'],
        batchNumber: json['batchNumber'],
        serialNumber: json['serialNumber'],
        barcode: json['barcode'],
        qrData: json['qrData'],
        scanType: json['scanType'],
        riskScore: json['riskScore'],
        riskLevel: json['riskLevel'],
        checksPassed: List<String>.from(json['checksPassed'] ?? []),
        checksFailed: List<String>.from(json['checksFailed'] ?? []),
        missingInformation: List<String>.from(json['missingInformation'] ?? []),
        reasons: List<String>.from(json['reasons'] ?? []),
        recommendedAction: json['recommendedAction'],
        isRecalled: json['isRecalled'] ?? false,
        recallReason: json['recallReason'],
        scanDateTime: DateTime.parse(json['scanDateTime']),
        dataSource: json['dataSource'],
        lastUpdateDate: json['lastUpdateDate'],
        reportReferenceNumber: json['reportReferenceNumber'],
      );
}