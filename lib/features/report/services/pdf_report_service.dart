import 'package:fake_medicine_detection_app/features/scan/models/scan_result_model.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

/// PdfReportService generates downloadable PDF verification reports.
/// MVP: Creates a PDF after every scan with medicine details, risk score,
/// checks, and report reference number.
/// Note: This is a digital verification report, NOT an official government certificate.
class PdfReportService {
  /// Generate a PDF report for the given scan result.
  Future<void> generateReport(ScanResultModel result) async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        build: (context) => pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text(
              'Verification Report',
              style: const pw.TextStyle(fontSize: 24, fontWeight: pw.FontWeight.bold),
            ),
            pw.SizedBox(height: 16),
            pw.Text('Medicine: ${result.medicineName}'),
            pw.Text('Brand: ${result.brandName}'),
            pw.Text('Manufacturer: ${result.manufacturer}'),
            if (result.registrationNumber != null)
              pw.Text('Registration No: ${result.registrationNumber}'),
            if (result.batchNumber != null)
              pw.Text('Batch No: ${result.batchNumber}'),
            pw.Text('Risk Level: ${result.riskLevel}'),
            pw.Text('Risk Score: ${result.riskScore} / 100'),
            pw.Text('Data Source: ${result.dataSource}'),
            pw.Text('Last Updated: ${result.lastUpdateDate}'),
            pw.Text('Scan Date: ${result.scanDateTime.toString()}'),
            pw.Text('Report Reference: ${result.reportReferenceNumber}'),
            pw.SizedBox(height: 16),
            pw.Text(
              'Checks Passed: ${result.checksPassed.join(', ')}',
            ),
            pw.Text(
              'Checks Failed: ${result.checksFailed.join(', ')}',
            ),
            pw.SizedBox(height: 16),
            pw.Text(
              'Recommended Action: ${result.recommendedAction}',
            ),
            pw.SizedBox(height: 24),
            pw.Text(
              'This is a digital verification report, not an official government certificate.',
              style: const pw.TextStyle(fontSize: 10, fontStyle: pw.FontStyle.italic),
            ),
          ],
        ),
      ),
    );

    // In a real implementation, this would save/share the PDF
    // For MVP, we use the printing package to preview/share
    await Printing.layoutPdf(
      onLayout: (format) async => pdf.save(),
    );
  }
}