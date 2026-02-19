// ignore: avoid_web_libraries_in_flutter
import 'dart:html' as html;
import 'dart:typed_data';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

class DeliveryPdfExport {
  static const _headers = [
    'SL', 'Route', 'Total Load', 'Balance', 'Damage', 'Total Sales',
    'Sales Amt', 'Empty', 'Empty Return', 'New Agr.', 'Extra Agr.',
    'Deposit', 'Deposit Amt', 'Return Agr.', 'Dep. Return',
    'Dep. Ret. Amt', 'Cancel Agr.', 'Lost Agr.', 'Missing', 'Excess',
  ];

  // Map keys matching _headers ('' = SL, handled separately)
  static const _keys = [
    '', 'routeName', 'totalLoad', 'balance', 'damage', 'totalSales',
    'totalSalesAmount', 'empty', 'emptyUnloaded', 'newAgreements',
    'extraAgreements', 'depositCount', 'depositAmount', 'returnAgreements',
    'depositReturnCount', 'depositReturnAmount', 'cancelAgreements',
    'lostAgreements', 'missing', 'excess',
  ];

  static const _isDouble = [
    false, false, false, false, false, false,
    true,  false, false, false, false, false,
    true,  false, false, true,  false, false,
    false, false,
  ];

  static final _blue  = PdfColor.fromHex('1565C0');
  static final _grey  = PdfColor.fromHex('E0E0E0');
  static final _oddBg = PdfColor.fromHex('F5F5F5');
  static final _body  = PdfColor.fromHex('424242');

  static Future<void> download({
    required List<Map<String, dynamic>> rows,
    required DateTime from,
    required DateTime to,
    String? route,
  }) async {
    final data    = _prepare(rows, route);
    final dateFmt = DateFormat('dd MMM yyyy');
    final pdf     = pw.Document();

    pdf.addPage(pw.MultiPage(
      pageTheme: const pw.PageTheme(
        pageFormat: PdfPageFormat.a4,
        orientation: pw.PageOrientation.landscape,
        margin: pw.EdgeInsets.all(14),
      ),
      header: (_) => pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Text('Delivery Order Report',
                  style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold, color: _blue)),
              pw.Text('${dateFmt.format(from)} – ${dateFmt.format(to)}',
                  style: const pw.TextStyle(fontSize: 8, color: PdfColors.grey700)),
            ],
          ),
          if (route != null && route.isNotEmpty && route != 'No assigned routes')
            pw.Text('Route: $route',
                style: const pw.TextStyle(fontSize: 8, color: PdfColors.grey700)),
          pw.Divider(color: _blue, thickness: 0.8),
        ],
      ),
      footer: (ctx) => pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Text(DateFormat('dd MMM yyyy, hh:mm a').format(DateTime.now()),
              style: const pw.TextStyle(fontSize: 7, color: PdfColors.grey600)),
          pw.Text('Page ${ctx.pageNumber} / ${ctx.pagesCount}',
              style: const pw.TextStyle(fontSize: 7, color: PdfColors.grey600)),
        ],
      ),
      build: (_) => [
        pw.SizedBox(height: 6),
        pw.Table(
          border: pw.TableBorder.all(color: PdfColors.grey400, width: 0.4),
          columnWidths: {
            0: const pw.FixedColumnWidth(18), // SL
            1: const pw.FixedColumnWidth(44), // Route
            for (int i = 2; i < _headers.length; i++)
              i: const pw.FixedColumnWidth(34),
          },
          children: [
            pw.TableRow(children: _headers.map((h) => _cell(h, isHeader: true)).toList()),
            for (int i = 0; i < data.rows.length; i++)
              pw.TableRow(
                decoration: pw.BoxDecoration(color: i.isOdd ? _oddBg : PdfColors.white),
                children: _rowCells(data.rows[i], sl: '${i + 1}'),
              ),
            if (data.rows.isNotEmpty)
              pw.TableRow(
                decoration: pw.BoxDecoration(color: _grey),
                children: _rowCells(data.total, sl: '', bold: true),
              ),
          ],
        ),
      ],
    ));

    final bytes = await pdf.save();
    final name  = 'delivery_order_${DateFormat('yyyyMMdd').format(from)}_${DateFormat('yyyyMMdd').format(to)}.pdf';
    _triggerDownload(bytes, name, 'application/pdf');
  }

  // ── Helpers ─────────────────────────────────────────────────────────────────

  static List<pw.Widget> _rowCells(Map<String, dynamic> row,
      {required String sl, bool bold = false}) {
    return List.generate(_keys.length, (i) {
      final text = i == 0
          ? sl
          : _isDouble[i]
          ? (row[_keys[i]] as double? ?? 0.0).toStringAsFixed(2)
          : row[_keys[i]]?.toString() ?? '0';
      return _cell(text, bold: bold);
    });
  }

  static pw.Widget _cell(String text, {bool isHeader = false, bool bold = false}) =>
      pw.Container(
        padding: const pw.EdgeInsets.symmetric(horizontal: 2, vertical: 3),
        color: isHeader ? _blue : null,
        alignment: pw.Alignment.center,
        child: pw.Text(
          text,
          textAlign: pw.TextAlign.center,
          style: pw.TextStyle(
            fontSize: 6.5,
            fontWeight: (isHeader || bold) ? pw.FontWeight.bold : pw.FontWeight.normal,
            color: isHeader ? PdfColors.white : (bold ? PdfColors.black : _body),
          ),
        ),
      );

  static ({List<Map<String, dynamic>> rows, Map<String, dynamic> total}) _prepare(
      List<Map<String, dynamic>> rows, String? route) {
    final filtered = (route == null || route.isEmpty || route == 'No assigned routes')
        ? rows
        : rows.where((r) => r['routeName']?.toString() == route).toList();

    final total = <String, dynamic>{'routeName': 'Total'};
    for (int i = 1; i < _keys.length; i++) {
      final k = _keys[i];
      total[k] = _isDouble[i]
          ? filtered.fold<double>(0.0, (s, r) => s + (r[k] as double? ?? 0.0))
          : filtered.fold<int>(0, (s, r) {
        final v = r[k];
        return s + (v is int ? v : v is double ? v.toInt() : 0);
      });
    }
    return (rows: filtered, total: total);
  }

  static void _triggerDownload(Uint8List bytes, String name, String mime) {
    final url = html.Url.createObjectUrlFromBlob(html.Blob([bytes], mime));
    html.AnchorElement(href: url)..setAttribute('download', name)..click();
    html.Url.revokeObjectUrl(url);
  }
}