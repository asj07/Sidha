import 'dart:io';
import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:csv/csv.dart';
import 'package:path_provider/path_provider.dart';
import 'package:siddha_diagnostic_app/models/diagnostic_result.dart';
import 'package:siddha_diagnostic_app/models/dosha_type.dart';
import 'package:siddha_diagnostic_app/models/dosha_scores.dart';

/// Export Service - PDF and CSV export functionality
class ExportService {
  /// Export diagnostic result to PDF
  static Future<void> exportToPDF(
    BuildContext context,
    DiagnosticResult result,
  ) async {
    try {
      final pdf = pw.Document();

      pdf.addPage(
        pw.MultiPage(
          pageFormat: PdfPageFormat.a4,
          margin: const pw.EdgeInsets.all(40),
          build: (pw.Context context) {
            return [
              // Header
              pw.Header(
                level: 0,
                child: pw.Text(
                  'Siddha Diagnostic Report',
                  style: pw.Theme.of(context).defaultTextStyle.copyWith(
                        fontSize: 24,
                        fontWeight: pw.FontWeight.bold,
                      ),
                ),
              ),
              pw.SizedBox(height: 20),

              // Disclaimer
              pw.Container(
                padding: const pw.EdgeInsets.all(12),
                decoration: pw.BoxDecoration(
                  border: pw.Border.all(color: PdfColors.grey),
                  borderRadius: pw.BorderRadius.circular(4),
                ),
                child: pw.Text(
                  'This tool supports Siddha assessment and does not replace a licensed physician.',
                  style: const pw.TextStyle(fontSize: 10, fontStyle: pw.FontStyle.italic),
                ),
              ),
              pw.SizedBox(height: 20),

              // Diagnosis Summary
              pw.Text(
                'Diagnosis Summary',
                style: pw.Theme.of(context).defaultTextStyle.copyWith(
                      fontSize: 18,
                      fontWeight: pw.FontWeight.bold,
                    ),
              ),
              pw.SizedBox(height: 12),
              pw.Text('Date: ${_formatDate(result.timestamp)}'),
              pw.SizedBox(height: 8),
              pw.Text('Dominant Dosha: ${result.dominantDosha.name}'),
              if (result.secondaryDosha != null)
                pw.Text('Secondary Dosha: ${result.secondaryDosha!.name}'),
              pw.Text('Imbalance Level: ${result.imbalanceLevel.name}'),
              pw.SizedBox(height: 20),

              // Dosha Scores
              pw.Text(
                'Dosha Scores',
                style: pw.Theme.of(context).defaultTextStyle.copyWith(
                      fontSize: 18,
                      fontWeight: pw.FontWeight.bold,
                    ),
              ),
              pw.SizedBox(height: 12),
              pw.Text('Vatham: ${result.scores.vatham.toStringAsFixed(1)}%'),
              pw.Text('Pitham: ${result.scores.pitham.toStringAsFixed(1)}%'),
              pw.Text('Kapham: ${result.scores.kapham.toStringAsFixed(1)}%'),
              pw.SizedBox(height: 20),

              // Notes
              if (result.notes != null && result.notes!.isNotEmpty) ...[
                pw.Text(
                  'Notes',
                  style: pw.Theme.of(context).defaultTextStyle.copyWith(
                        fontSize: 18,
                        fontWeight: pw.FontWeight.bold,
                      ),
                ),
                pw.SizedBox(height: 12),
                pw.Text(result.notes!),
              ],
            ];
          },
        ),
      );

      await Printing.layoutPdf(
        onLayout: (PdfPageFormat format) async => pdf.save(),
      );
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error exporting PDF: $e')),
        );
      }
    }
  }

  /// Export diagnostic result to CSV
  static Future<void> exportToCSV(
    BuildContext context,
    DiagnosticResult result,
  ) async {
    try {
      final csvData = [
        ['Field', 'Value'],
        ['Date', _formatDate(result.timestamp)],
        ['Dominant Dosha', result.dominantDosha.name],
        ['Secondary Dosha', result.secondaryDosha?.name ?? 'N/A'],
        ['Imbalance Level', result.imbalanceLevel.name],
        ['Vatham Score', result.scores.vatham.toStringAsFixed(1)],
        ['Pitham Score', result.scores.pitham.toStringAsFixed(1)],
        ['Kapham Score', result.scores.kapham.toStringAsFixed(1)],
        ['Notes', result.notes ?? ''],
      ];

      final csv = const ListToCsvConverter().convert(csvData);

      if (Platform.isAndroid || Platform.isIOS) {
        // For mobile, save to documents directory
        final directory = await getApplicationDocumentsDirectory();
        final file = File('${directory.path}/siddha_diagnostic_${result.id}.csv');
        await file.writeAsString(csv);

        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('CSV saved to: ${file.path}')),
          );
        }
      } else {
        // For web/desktop, download directly
        // Implementation depends on platform
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('CSV export not available on this platform')),
          );
        }
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error exporting CSV: $e')),
        );
      }
    }
  }

  static String _formatDate(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')} ${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
  }
}
