import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ledgify/l10n/app_localizations.dart';
import 'package:ledgify/src/core/helper/date_helper.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class PdfTableData {
  final String? title;
  final List<String> headers;
  final List<List<String>> data;
  final Map<int, pw.Alignment>? cellAlignments;

  const PdfTableData({
    this.title,
    required this.headers,
    required this.data,
    this.cellAlignments,
  });
}

class PdfReportHelper {
  static Future<void> downloadReport(
    BuildContext context, {
    required String title,
    required List<PdfTableData> tables,
    String? subtitle,
    bool usePrintPreview = false,
  }) async {
    final now = DateTime.now();
    final dateStr = DateHelper.format(context, now);
    String generatedText = "Generated";
    try {
      generatedText = AppLocalizations.of(context)!.generated;
    } catch (_) {}

    // Load logo
    final logoData = await rootBundle.load('assets/logos/app_logo.png');
    final logoImage = pw.MemoryImage(logoData.buffer.asUint8List());

    final pdf = pw.Document();

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(32),
        header: (pw.Context ctx) => pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Row(
                  children: [
                    pw.Image(logoImage, width: 40, height: 40),
                    pw.SizedBox(width: 8),
                    pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Text(
                          'Ledgify',
                          style: pw.TextStyle(
                            fontSize: 18,
                            fontWeight: pw.FontWeight.bold,
                            color: PdfColors.blue700,
                          ),
                        ),
                        pw.Text(
                          title,
                          style: pw.TextStyle(
                            fontSize: 14,
                            fontWeight: pw.FontWeight.bold,
                            color: PdfColors.grey700,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                pw.Text(
                  '$generatedText: $dateStr',
                  style: const pw.TextStyle(
                    fontSize: 10,
                    color: PdfColors.grey600,
                  ),
                ),
              ],
            ),
            if (subtitle != null) ...[
              pw.SizedBox(height: 8),
              pw.Text(
                subtitle,
                style: const pw.TextStyle(
                  fontSize: 11,
                  color: PdfColors.grey800,
                ),
              ),
            ],
            pw.SizedBox(height: 12),
            pw.Divider(color: PdfColors.grey400),
            pw.SizedBox(height: 16),
          ],
        ),
        footer: (pw.Context ctx) => pw.Column(
          children: [
            pw.Divider(color: PdfColors.grey400),
            pw.SizedBox(height: 4),
            pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Text(
                  'Ledgify Statement',
                  style: const pw.TextStyle(
                    fontSize: 8,
                    color: PdfColors.grey600,
                  ),
                ),
                pw.Text(
                  'Page ${ctx.pageNumber} of ${ctx.pagesCount}',
                  style: const pw.TextStyle(
                    fontSize: 8,
                    color: PdfColors.grey600,
                  ),
                ),
              ],
            ),
          ],
        ),
        build: (pw.Context ctx) {
          if (tables.isEmpty) {
            return [pw.Center(child: pw.Text("No data available"))];
          }

          final widgets = <pw.Widget>[];
          for (final table in tables) {
            if (table.title != null) {
              widgets.add(
                pw.Text(
                  table.title!,
                  style: pw.TextStyle(
                    fontSize: 14,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
              );
              widgets.add(pw.SizedBox(height: 8));
            }

            if (table.data.isEmpty) {
              widgets.add(pw.Text("No records"));
              widgets.add(pw.SizedBox(height: 16));
              continue;
            }

            widgets.add(
              pw.TableHelper.fromTextArray(
                headers: table.headers,
                data: table.data,
                cellAlignments: table.cellAlignments,
                border: pw.TableBorder.all(
                  color: PdfColors.grey400,
                  width: 0.5,
                ),
                headerStyle: pw.TextStyle(
                  fontWeight: pw.FontWeight.bold,
                  fontSize: 10,
                ),
                cellStyle: const pw.TextStyle(fontSize: 9),
                headerDecoration: const pw.BoxDecoration(
                  color: PdfColors.grey200,
                ),
              ),
            );
            widgets.add(pw.SizedBox(height: 16));
          }
          return widgets;
        },
      ),
    );

    final bytes = await pdf.save();
    if (usePrintPreview) {
      await Printing.layoutPdf(
        onLayout: (_) => bytes,
        name: '${title.replaceAll(' ', '_').toLowerCase()}_$dateStr',
      );
    } else {
      await Printing.sharePdf(
        bytes: bytes,
        filename: '${title.replaceAll(' ', '_').toLowerCase()}_$dateStr.pdf',
      );
    }
  }
}
