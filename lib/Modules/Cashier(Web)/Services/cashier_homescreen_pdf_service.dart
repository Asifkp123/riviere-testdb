import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:universal_html/html.dart' as html;
import '../models/searchRoute_Model.dart';

class CashierHomeScreenPdfService {
  Future<void> generateCashierHomePDF({
    required List<SearchSalesmanDetailsModel> staffList,
    required String dateText,
  }) async {

    final pdf = pw.Document();
    final font = await PdfGoogleFonts.poppinsRegular();
    final boldFont = await PdfGoogleFonts.poppinsBold();

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(20),
        build: (context) {
          return [
            // Header
            pw.Header(
              level: 0,
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Row(
                    mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                    children: [
                      pw.Text('RIVIERE MINERAL WATER',
                          style: pw.TextStyle(font: boldFont, fontSize: 18)),
                    ],
                  ),
                  pw.Row(
                    mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                    children: [
                      pw.Text('Salesman List',
                          style: pw.TextStyle(font: boldFont, fontSize: 14)),
                      pw.Text('Date: $dateText',
                          style: pw.TextStyle(font: font, fontSize: 12)),
                    ],
                  ),
                  pw.SizedBox(height: 5),
                ],
              ),
            ),
            pw.SizedBox(height: 20),

            // Table
            pw.Table(
              border: pw.TableBorder.all(),
              columnWidths: {
                0: const pw.FixedColumnWidth(50), // Sl No
                1: const pw.FlexColumnWidth(), // Staff Name
              },
              children: [
                // Header Row
                pw.TableRow(
                  decoration: const pw.BoxDecoration(color: PdfColors.grey300),
                  children: [
                    _cell('Sl No', boldFont, align: pw.TextAlign.center),
                    _cell('Staff Name', boldFont, align: pw.TextAlign.center),
                  ],
                ),

                // Data Rows
                ...staffList.asMap().entries.map((entry) {
                  final index = entry.key;
                  final item = entry.value;
                  return pw.TableRow(
                    children: [
                      _cell('${index + 1}', font, align: pw.TextAlign.center),
                      _cell(item.staffName, font),
                    ],
                  );
                }).toList(),
              ],
            ),
          ];
        },
      ),
    );

    // Save/Download PDF
    final bytes = await pdf.save();

    final blob = html.Blob([bytes], 'application/pdf');
    final url = html.Url.createObjectUrlFromBlob(blob);
    final anchor = html.AnchorElement()
      ..href = url
      ..style.display = 'none'
      ..download = 'Salesman_List_${dateText.replaceAll('/', '-')}.pdf';

    html.document.body?.children.add(anchor);
    anchor.click();
    html.document.body?.children.remove(anchor);
    html.Url.revokeObjectUrl(url);
  }

  pw.Widget _cell(String text, pw.Font font,
      {pw.TextAlign align = pw.TextAlign.left}) {
    return pw.Padding(
      padding: const pw.EdgeInsets.all(5),
      child: pw.Text(
        text,
        style: pw.TextStyle(font: font, fontSize: 10),
        textAlign: align,
      ),
    );
  }
}
