import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:universal_html/html.dart' as html;

class RegionSalesReportPdfService {
  Future<void> generateRegionSalesReportPDF({
    required String dateText,
    required List<String> priceHeaders,
    required List<String> couponHeaders,
    required List<String> couponBookHeaders,
    required List<String> focHeaders,
    required List<Map<String, dynamic>> dataRows,
    required Map<String, double> columnTotals,
  }) async {
    final pdf = pw.Document();
    final font = pw.Font.helvetica();
    final boldFont = pw.Font.helveticaBold();

    // Define Fixed Column Widths
    const double colWidthSl = 20;
    const double colWidthRoute = 80;
    const double colWidthPrice = 22;

    final double colWidth5GallonSection = priceHeaders.length * colWidthPrice;
    final double colWidthCouponSection = couponHeaders.length * colWidthPrice;
    final double colWidthCouponBookSection =
        couponBookHeaders.length * colWidthPrice;
    final double colWidthFocSection = focHeaders.length * colWidthPrice;
    final double colWidthDepositSection = 2 * colWidthPrice;
    final double colWidthLossSection = 2 * colWidthPrice;
    final double colWidthCoolerSection = 2 * colWidthPrice;
    final double colWidthSingle = colWidthPrice;
    final double colWidthTotalSales = 35;

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4.landscape,
        margin: const pw.EdgeInsets.all(5),
        build: (context) {
          return [
            // Report Header
            pw.Header(
              level: 0,
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Container(
                    width: double.infinity,
                    height: 30,
                    padding: const pw.EdgeInsets.symmetric(horizontal: 5),
                    decoration: pw.BoxDecoration(border: pw.Border.all()),
                    child: pw.Row(
                      children: [
                        pw.Expanded(
                          child: pw.Center(
                            child: pw.Text(
                              'REGION SALES REPORT',
                              style: pw.TextStyle(font: boldFont, fontSize: 14),
                            ),
                          ),
                        ),
                        pw.Text(
                          'Date: $dateText',
                          style: pw.TextStyle(font: font, fontSize: 8),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),

            // Table Header
            pw.Table(
              tableWidth: pw.TableWidth.min,
              border: pw.TableBorder.all(),
              columnWidths: {
                0: const pw.FixedColumnWidth(colWidthSl),
                1: const pw.FixedColumnWidth(colWidthRoute),
                2: pw.FixedColumnWidth(colWidth5GallonSection),
                3: pw.FixedColumnWidth(colWidthCouponSection),
                4: pw.FixedColumnWidth(colWidthFocSection),
                5: pw.FixedColumnWidth(colWidthCouponBookSection),
                6: pw.FixedColumnWidth(colWidthDepositSection),
                7: pw.FixedColumnWidth(colWidthLossSection),
                8: pw.FixedColumnWidth(colWidthCoolerSection),
                9: pw.FixedColumnWidth(colWidthSingle), // Pump
                10: pw.FixedColumnWidth(colWidthSingle), // Dispenser
                11: pw.FixedColumnWidth(colWidthSingle), // Pet & Tissue
                12: pw.FixedColumnWidth(colWidthTotalSales), // Total Sales
              },
              children: [
                pw.TableRow(children: [
                  // SL NO
                  pw.Container(
                    height: 40,
                    color: PdfColors.grey300,
                    alignment: pw.Alignment.center,
                    child: pw.Text('SL NO',
                        style: pw.TextStyle(font: boldFont, fontSize: 6),
                        textAlign: pw.TextAlign.center),
                  ),
                  // Route Number
                  pw.Container(
                    height: 40,
                    color: PdfColors.green50,
                    alignment: pw.Alignment.center,
                    child: pw.Text('Route Number',
                        style: pw.TextStyle(font: boldFont, fontSize: 6),
                        textAlign: pw.TextAlign.center),
                  ),
                  // 5 GALLON SALES
                  _buildHeaderSection(
                      '5 GALLON SALES',
                      priceHeaders,
                      colWidthPrice,
                      PdfColors.blue100,
                      PdfColors.blue50,
                      boldFont),
                  // SALES BY COUPON LEAVES
                  _buildHeaderSection(
                      'SALES BY COUPON LEAVES',
                      couponHeaders,
                      colWidthPrice,
                      PdfColors.orange100,
                      PdfColors.orange50,
                      boldFont,
                      useFirstLetter: true),
                  // SALES BY FOC
                  _buildHeaderSection('SALES BY FOC', focHeaders, colWidthPrice,
                      PdfColors.grey300, PdfColors.grey200, boldFont),
                  // COUPON BOOK
                  _buildHeaderSection(
                      'COUPON BOOK',
                      couponBookHeaders,
                      colWidthPrice,
                      PdfColors.purple100,
                      PdfColors.purple50,
                      boldFont),
                  // BOTTLE DEPOSIT
                  _buildSubHeaderSection(
                      'BOTTLE\nDEPOSIT',
                      ['QTY', 'AMNT'],
                      colWidthPrice,
                      PdfColors.green100,
                      PdfColors.green50,
                      boldFont),
                  // LOSS CHARGES
                  _buildSubHeaderSection(
                      'LOSS CHARGES',
                      ['QTY', 'AMNT'],
                      colWidthPrice,
                      PdfColors.red100,
                      PdfColors.red50,
                      boldFont),
                  // COOLER SALE
                  _buildSubHeaderSection(
                      'COOLER SALE',
                      ['QTY', 'AMNT'],
                      colWidthPrice,
                      PdfColors.blueGrey100,
                      PdfColors.blueGrey50,
                      boldFont),
                  // PUMP
                  _buildSingleHeader('PUMP', PdfColors.yellow100, boldFont),
                  // DISPENSER
                  _buildSingleHeader('DISPENSER', PdfColors.green100, boldFont),
                  // PET & TISSUE
                  _buildSingleHeader(
                      'PETBOTTLE\n& TISSUE', PdfColors.orange100, boldFont),
                  // TOTAL SALES
                  _buildSingleHeader(
                      'TOTAL\nSALES', PdfColors.yellow, boldFont),
                ])
              ],
            ),

            // Data Table
            pw.Table(
              tableWidth: pw.TableWidth.min,
              border: pw.TableBorder.all(),
              columnWidths: {
                0: const pw.FixedColumnWidth(colWidthSl),
                1: const pw.FixedColumnWidth(colWidthRoute),
                ...Map.fromEntries(List.generate(
                    priceHeaders.length,
                    (index) => MapEntry(
                        index + 2, pw.FixedColumnWidth(colWidthPrice)))),
                ...Map.fromEntries(List.generate(
                    couponHeaders.length,
                    (index) => MapEntry(index + 2 + priceHeaders.length,
                        pw.FixedColumnWidth(colWidthPrice)))),
                ...Map.fromEntries(List.generate(
                    focHeaders.length,
                    (index) => MapEntry(
                        index + 2 + priceHeaders.length + couponHeaders.length,
                        pw.FixedColumnWidth(colWidthPrice)))),
                ...Map.fromEntries(List.generate(
                    couponBookHeaders.length,
                    (index) => MapEntry(
                        index +
                            2 +
                            priceHeaders.length +
                            couponHeaders.length +
                            focHeaders.length,
                        pw.FixedColumnWidth(colWidthPrice)))),
                (2 +
                        priceHeaders.length +
                        couponHeaders.length +
                        focHeaders.length +
                        couponBookHeaders.length):
                    pw.FixedColumnWidth(colWidthPrice),
                (3 +
                        priceHeaders.length +
                        couponHeaders.length +
                        focHeaders.length +
                        couponBookHeaders.length):
                    pw.FixedColumnWidth(colWidthPrice),
                (4 +
                        priceHeaders.length +
                        couponHeaders.length +
                        focHeaders.length +
                        couponBookHeaders.length):
                    pw.FixedColumnWidth(colWidthPrice),
                (5 +
                        priceHeaders.length +
                        couponHeaders.length +
                        focHeaders.length +
                        couponBookHeaders.length):
                    pw.FixedColumnWidth(colWidthPrice),
                (6 +
                        priceHeaders.length +
                        couponHeaders.length +
                        focHeaders.length +
                        couponBookHeaders.length):
                    pw.FixedColumnWidth(colWidthPrice),
                (7 +
                        priceHeaders.length +
                        couponHeaders.length +
                        focHeaders.length +
                        couponBookHeaders.length):
                    pw.FixedColumnWidth(colWidthPrice),
                (8 +
                        priceHeaders.length +
                        couponHeaders.length +
                        focHeaders.length +
                        couponBookHeaders.length):
                    pw.FixedColumnWidth(colWidthPrice),
                (9 +
                        priceHeaders.length +
                        couponHeaders.length +
                        focHeaders.length +
                        couponBookHeaders.length):
                    pw.FixedColumnWidth(colWidthPrice),
                (10 +
                        priceHeaders.length +
                        couponHeaders.length +
                        focHeaders.length +
                        couponBookHeaders.length):
                    pw.FixedColumnWidth(colWidthPrice),
                (11 +
                        priceHeaders.length +
                        couponHeaders.length +
                        focHeaders.length +
                        couponBookHeaders.length):
                    pw.FixedColumnWidth(colWidthTotalSales),
              },
              children: [
                ...() {
                  int globalSlNo = 1;
                  final List<pw.TableRow> rows = [];

                  // 1. Route Rows
                  for (var row in dataRows) {
                    rows.add(
                      pw.TableRow(
                        children: [
                          _cell(globalSlNo.toString(), font,
                              align: pw.TextAlign.center),
                          _cell(row['routeNumber']?.toString() ?? '', font,
                              align: pw.TextAlign.center),
                          ...priceHeaders
                              .map((h) => _cell(_formatVal(row[h]), font)),
                          ...couponHeaders
                              .map((h) => _cell(_formatVal(row[h]), font)),
                          ...focHeaders.map((h) => _cell(_formatVal(row[h]), font)),
                          ...couponBookHeaders
                              .map((h) => _cell(_formatVal(row[h]), font)),
                          _cell(_formatVal(row['DEPOSIT_QTY']), font),
                          _cell(_formatVal(row['DEPOSIT_AMNT']), font),
                          _cell(_formatVal(row['LOSS_QTY']), font),
                          _cell(_formatVal(row['LOSS_AMNT']), font),
                          _cell(_formatVal(row['COOLER_QTY']), font),
                          _cell(_formatVal(row['COOLER_AMNT']), font),
                          _cell(_formatVal(row['PUMP_AMNT']), font),
                          _cell(_formatVal(row['DISPENSER_AMNT']), font),
                          _cell(_formatVal(row['PET_TISSUE_AMNT']), font),
                          _cell(_formatVal(row['TOTAL_SALES']), font, isBold: true),
                        ],
                      ),
                    );
                    globalSlNo++;
                  }

                  // 2. Executive Rows with aggregated data
                  final Map<String, Map<String, dynamic>> executiveAggregates = {};
                  for (var row in dataRows) {
                    final String name = row['name']?.toString().trim() ?? '';
                    if (name.isEmpty) continue;
                    if (!executiveAggregates.containsKey(name)) {
                      executiveAggregates[name] = {
                        'name': name,
                        'DEPOSIT_QTY': 0.0,
                        'DEPOSIT_AMNT': 0.0,
                        'LOSS_QTY': 0.0,
                        'LOSS_AMNT': 0.0,
                        'COOLER_QTY': 0.0,
                        'COOLER_AMNT': 0.0,
                        'PUMP_AMNT': 0.0,
                        'DISPENSER_AMNT': 0.0,
                        'PET_TISSUE_AMNT': 0.0,
                        'TOTAL_SALES': 0.0,
                      };
                      for (var h in priceHeaders) executiveAggregates[name]![h] = 0.0;
                      for (var h in couponHeaders) executiveAggregates[name]![h] = 0.0;
                      for (var h in focHeaders) executiveAggregates[name]![h] = 0.0;
                      for (var h in couponBookHeaders) executiveAggregates[name]![h] = 0.0;
                    }
                    final agg = executiveAggregates[name]!;

                    // Aggregate dynamic header values
                    for (var h in priceHeaders) {
                      agg[h] = (agg[h] as double) + ((row[h] ?? 0.0) as num).toDouble();
                    }
                    for (var h in couponHeaders) {
                      agg[h] = (agg[h] as double) + ((row[h] ?? 0.0) as num).toDouble();
                    }
                    for (var h in focHeaders) {
                      agg[h] = (agg[h] as double) + ((row[h] ?? 0.0) as num).toDouble();
                    }
                    for (var h in couponBookHeaders) {
                      agg[h] = (agg[h] as double) + ((row[h] ?? 0.0) as num).toDouble();
                    }

                    // Aggregate fixed keys
                    final fixedKeys = [
                      'DEPOSIT_QTY', 'DEPOSIT_AMNT', 'LOSS_QTY', 'LOSS_AMNT',
                      'COOLER_QTY', 'COOLER_AMNT', 'PUMP_AMNT', 'DISPENSER_AMNT',
                      'PET_TISSUE_AMNT', 'TOTAL_SALES'
                    ];
                    for (var key in fixedKeys) {
                      agg[key] = (agg[key] as double) + ((row[key] ?? 0.0) as num).toDouble();
                    }
                  }

                  final List<String> sortedExecutiveNames = executiveAggregates.keys.toList()..sort();
                  for (var name in sortedExecutiveNames) {
                    final agg = executiveAggregates[name]!;
                    rows.add(
                      pw.TableRow(
                        children: [
                          _cell(globalSlNo.toString(), font,
                              align: pw.TextAlign.center),
                          _cell(name, font, align: pw.TextAlign.center),
                          ...priceHeaders
                              .map((h) => _cell(_formatVal(agg[h]), font)),
                          ...couponHeaders
                              .map((h) => _cell(_formatVal(agg[h]), font)),
                          ...focHeaders.map((h) => _cell(_formatVal(agg[h]), font)),
                          ...couponBookHeaders
                              .map((h) => _cell(_formatVal(agg[h]), font)),
                          _cell(_formatVal(agg['DEPOSIT_QTY']), font),
                          _cell(_formatVal(agg['DEPOSIT_AMNT']), font),
                          _cell(_formatVal(agg['LOSS_QTY']), font),
                          _cell(_formatVal(agg['LOSS_AMNT']), font),
                          _cell(_formatVal(agg['COOLER_QTY']), font),
                          _cell(_formatVal(agg['COOLER_AMNT']), font),
                          _cell(_formatVal(agg['PUMP_AMNT']), font),
                          _cell(_formatVal(agg['DISPENSER_AMNT']), font),
                          _cell(_formatVal(agg['PET_TISSUE_AMNT']), font),
                          _cell(_formatVal(agg['TOTAL_SALES']), font, isBold: true),
                        ],
                      ),
                    );
                    globalSlNo++;
                  }
                  return rows;
                }(),
                // Total Row
                pw.TableRow(
                  decoration: const pw.BoxDecoration(color: PdfColors.grey200),
                  children: [
                    pw.Container(),
                    _cell('Total', boldFont, align: pw.TextAlign.center),
                    ...priceHeaders.map(
                        (h) => _cell(_formatVal(columnTotals[h]), boldFont)),
                    ...couponHeaders.map(
                        (h) => _cell(_formatVal(columnTotals[h]), boldFont)),
                    ...focHeaders.map(
                        (h) => _cell(_formatVal(columnTotals[h]), boldFont)),
                    ...couponBookHeaders.map(
                        (h) => _cell(_formatVal(columnTotals[h]), boldFont)),
                    _cell(_formatVal(columnTotals['DEPOSIT_QTY']), boldFont),
                    _cell(_formatVal(columnTotals['DEPOSIT_AMNT']), boldFont),
                    _cell(_formatVal(columnTotals['LOSS_QTY']), boldFont),
                    _cell(_formatVal(columnTotals['LOSS_AMNT']), boldFont),
                    _cell(_formatVal(columnTotals['COOLER_QTY']), boldFont),
                    _cell(_formatVal(columnTotals['COOLER_AMNT']), boldFont),
                    _cell(_formatVal(columnTotals['PUMP_AMNT']), boldFont),
                    _cell(_formatVal(columnTotals['DISPENSER_AMNT']), boldFont),
                    _cell(
                        _formatVal(columnTotals['PET_TISSUE_AMNT']), boldFont),
                    _cell(_formatVal(columnTotals['TOTAL_SALES']), boldFont),
                  ],
                ),
              ],
            ),
          ];
        },
      ),
    );

    final bytes = await pdf.save();
    final blob = html.Blob([bytes], 'application/pdf');
    final url = html.Url.createObjectUrlFromBlob(blob);
    html.AnchorElement()
      ..href = url
      ..setAttribute("download",
          "Region_Sales_Report_${dateText.replaceAll('/', '-')}.pdf")
      ..click();
    html.Url.revokeObjectUrl(url);
  }

  pw.Widget _buildHeaderSection(String title, List<String> headers,
      double colWidth, PdfColor titleColor, PdfColor headerColor, pw.Font font,
      {bool useFirstLetter = false}) {
    return pw.Column(children: [
      pw.Container(
        height: 20,
        alignment: pw.Alignment.center,
        width: headers.length * colWidth,
        decoration: pw.BoxDecoration(
            color: titleColor,
            border: const pw.Border(bottom: pw.BorderSide())),
        child: pw.Text(title,
            style: pw.TextStyle(font: font, fontSize: 6),
            textAlign: pw.TextAlign.center),
      ),
      pw.Row(children: [
        ...headers.map((h) => pw.Container(
              width: colWidth,
              height: 20,
              alignment: pw.Alignment.center,
              decoration: pw.BoxDecoration(
                  color: headerColor,
                  border: pw.Border(
                      right: h != headers.last
                          ? const pw.BorderSide()
                          : pw.BorderSide.none)),
              child: pw.Text(
                  useFirstLetter ? (h.isNotEmpty ? h[0].toUpperCase() : '') : h,
                  style: pw.TextStyle(font: font, fontSize: 6),
                  textAlign: pw.TextAlign.center),
            )),
      ])
    ]);
  }

  pw.Widget _buildSubHeaderSection(String title, List<String> subs,
      double colWidth, PdfColor titleColor, PdfColor subColor, pw.Font font) {
    return pw.Column(children: [
      pw.Container(
        height: 20,
        alignment: pw.Alignment.center,
        width: subs.length * colWidth,
        decoration: pw.BoxDecoration(
            color: titleColor,
            border: const pw.Border(bottom: pw.BorderSide())),
        child: pw.Text(title,
            style: pw.TextStyle(font: font, fontSize: 6),
            textAlign: pw.TextAlign.center),
      ),
      pw.Row(children: [
        ...subs.map((s) => pw.Container(
              width: colWidth,
              height: 20,
              alignment: pw.Alignment.center,
              decoration: pw.BoxDecoration(
                  color: subColor,
                  border: pw.Border(
                      right: s != subs.last
                          ? const pw.BorderSide()
                          : pw.BorderSide.none)),
              child: pw.Text(s,
                  style: pw.TextStyle(font: font, fontSize: 6),
                  textAlign: pw.TextAlign.center),
            )),
      ])
    ]);
  }

  pw.Widget _buildSingleHeader(String title, PdfColor color, pw.Font font) {
    return pw.Container(
      height: 40,
      alignment: pw.Alignment.center,
      color: color,
      child: pw.Text(title,
          style: pw.TextStyle(font: font, fontSize: 6),
          textAlign: pw.TextAlign.center),
    );
  }

  pw.Widget _cell(String text, pw.Font font,
      {pw.TextAlign align = pw.TextAlign.center, bool isBold = false}) {
    return pw.Container(
      alignment: align == pw.TextAlign.left
          ? pw.Alignment.centerLeft
          : pw.Alignment.center,
      padding: const pw.EdgeInsets.all(2),
      child: pw.Text(text,
          style: pw.TextStyle(font: font, fontSize: 6), textAlign: align),
    );
  }

  String _formatVal(num? val) {
    if (val == null || val == 0) return '';
    return val % 1 == 0 ? val.toInt().toString() : val.toStringAsFixed(2);
  }
}
