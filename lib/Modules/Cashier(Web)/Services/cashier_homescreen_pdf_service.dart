import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:universal_html/html.dart' as html;
import '../models/searchRoute_Model.dart';

class CashierHomeScreenPdfService {
  Future<void> generateCashierHomePDF({
    required String dateText,
    required List<String> priceHeaders,
    required List<String> couponHeaders,
    required List<String> couponBookHeaders,
    required List<String> focHeaders,
    required List<Map<String, dynamic>> dataRows,
    required Map<String, double> columnTotals,
    String? staffName,
    String? fromWhere,
  }) async {
    final pdf = pw.Document();
    // Use standard fonts to avoid asset loading issues for now
    final font = pw.Font.helvetica();
    final boldFont = pw.Font.helveticaBold();

    // Define Fixed Column Widths
    const double colWidthSl = 20;
    const double colWidthRoute = 100; // Increased for names
    const double colWidthPrice = 22;

    // Calculate total width of 5 Gallon Sales section
    final double colWidth5GallonSection = priceHeaders.length * colWidthPrice;

    // Calculate total width of Coupon Sales section
    final double colWidthCouponSection = couponHeaders.length * colWidthPrice;

    // Calculate total width of Coupon Book Sales section
    final double colWidthCouponBookSection =
        couponBookHeaders.length * colWidthPrice;

    // Calculate total width of Foc Sales section
    final double colWidthFocSection = focHeaders.length * colWidthPrice;

    // Calculate total width of Bottle Deposit section
    final double colWidthDepositSection = 2 * colWidthPrice;

    // Calculate width of Loss Charges section
    final double colWidthLossSection = 2 * colWidthPrice;

    // Calculate width of Cooler Sale section
    final double colWidthCoolerSection = 2 * colWidthPrice;

    // Calculate width of Single Column sections
    final double colWidthSingle = colWidthPrice;
    final double colWidthTotalSales = 35;

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4.landscape,
        margin: const pw.EdgeInsets.all(5), // Reduced margin for more space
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
                    padding: const pw.EdgeInsets.symmetric(horizontal: 8),
                    decoration: pw.BoxDecoration(
                      border: pw.Border.all(),
                    ),
                    child: pw.Row(
                      crossAxisAlignment: pw.CrossAxisAlignment.center,
                      children: [
                        /// LEFT STAFF NAME (if from SALES_EXECUTIVE)
                        pw.Expanded(
                          child: pw.Align(
                            alignment: pw.Alignment.centerLeft,
                            child: fromWhere == "SALES_EXECUTIVE" &&
                                    staffName != null
                                ? pw.Text(
                                    'Sales Executive : $staffName',
                                    style: pw.TextStyle(
                                      font: boldFont,
                                      fontSize: 8,
                                    ),
                                  )
                                : pw.Container(),
                          ),
                        ),

                        /// CENTER TITLE
                        pw.Expanded(
                          flex: 2,
                          child: pw.Center(
                            child: pw.Text(
                              'RIVIERE MINERAL WATER',
                              style: pw.TextStyle(
                                font: boldFont,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ),

                        /// RIGHT DATE
                        pw.Expanded(
                          child: pw.Align(
                            alignment: pw.Alignment.centerRight,
                            child: pw.Text(
                              'Date: $dateText',
                              style: pw.TextStyle(
                                font: font,
                                fontSize: 8,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Custom Complex Table Header
            pw.Table(
              tableWidth:
                  pw.TableWidth.min, // Add Min Width to match Data Table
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
                    height: 40, // Increased height for 3 rows
                    color: PdfColors.grey300,
                    alignment: pw.Alignment.center,
                    child: pw.Text('SL\nNO',
                        style: pw.TextStyle(font: boldFont, fontSize: 6),
                        textAlign: pw.TextAlign.center),
                  ),
                  // Salesman
                  pw.Container(
                    height: 40, // Increased height for 3 rows
                    color: PdfColors.green50,
                    alignment: pw.Alignment.center,
                    child: pw.Text('Salesman',
                        style: pw.TextStyle(font: boldFont, fontSize: 6),
                        textAlign: pw.TextAlign.center),
                  ),
                  // 5 GALLON SALES Combined Section
                  pw.Column(children: [
                    // Main Title
                    pw.Container(
                      height: 20,
                      alignment: pw.Alignment.center,
                      width: double.infinity, // Fill the cell
                      decoration: const pw.BoxDecoration(
                        color: PdfColors.blue100, // Moved inside
                        border: pw.Border(
                            bottom: pw.BorderSide()), // Replaced Divider
                      ),
                      child: pw.Text('5 GALLON SALES',
                          style: pw.TextStyle(font: boldFont, fontSize: 6),
                          textAlign: pw.TextAlign.center),
                    ),
                    // Sub Headers Row
                    pw.Row(children: [
                      ...priceHeaders.asMap().entries.map((entry) {
                        final index = entry.key;
                        final h = entry.value;
                        return pw.Container(
                          width: colWidthPrice,
                          height: 20,
                          alignment: pw.Alignment.center,
                          decoration: pw.BoxDecoration(
                            border: index < priceHeaders.length - 1
                                ? const pw.Border(right: pw.BorderSide())
                                : null,
                            color: PdfColors.blue50,
                          ),
                          child: pw.Text(h,
                              style: pw.TextStyle(font: boldFont, fontSize: 6),
                              textAlign: pw.TextAlign.center),
                        );
                      }),
                    ])
                  ]),

                  // SALES BY COUPON LEAVES Combined Section
                  pw.Column(children: [
                    // Main Title
                    pw.Container(
                      height: 20,
                      alignment: pw.Alignment.center,
                      width: double.infinity, // Fill the cell
                      decoration: const pw.BoxDecoration(
                        color: PdfColors.orange100,
                        border: pw.Border(bottom: pw.BorderSide()),
                      ),
                      child: pw.Text('SALES BY COUPON LEAVES',
                          style: pw.TextStyle(font: boldFont, fontSize: 6),
                          textAlign: pw.TextAlign.center),
                    ),
                    // Sub Headers Row (First Letter)
                    pw.Row(children: [
                      ...couponHeaders.asMap().entries.map((entry) {
                        final index = entry.key;
                        final h = entry.value;
                        // Display First Letter, handle empty strings safely
                        final displayHeader =
                            h.isNotEmpty ? h[0].toUpperCase() : '';

                        return pw.Container(
                          width: colWidthPrice,
                          height: 20,
                          alignment: pw.Alignment.center,
                          decoration: pw.BoxDecoration(
                            border: index < couponHeaders.length - 1
                                ? const pw.Border(right: pw.BorderSide())
                                : null,
                            color: PdfColors.orange50,
                          ),
                          child: pw.Text(displayHeader,
                              style: pw.TextStyle(font: boldFont, fontSize: 6),
                              textAlign: pw.TextAlign.center),
                        );
                      }),
                    ])
                  ]),

                  // SALES BY FOC Combined Section
                  pw.Column(children: [
                    // Main Title
                    pw.Container(
                      height: 20,
                      alignment: pw.Alignment.center,
                      width: double.infinity, // Fill the cell
                      decoration: const pw.BoxDecoration(
                        color: PdfColors.grey300,
                        border: pw.Border(bottom: pw.BorderSide()),
                      ),
                      child: pw.Text('SALES BY FOC',
                          style: pw.TextStyle(font: boldFont, fontSize: 6),
                          textAlign: pw.TextAlign.center),
                    ),
                    // Sub Headers Row
                    pw.Row(children: [
                      ...focHeaders.asMap().entries.map((entry) {
                        final index = entry.key;
                        final h = entry.value;
                        // For FOC headers, handle specific display names if needed (e.g. split into lines)
                        // 'OTHER FOC', 'M-FOC'
                        String displayHeader = h;

                        return pw.Container(
                          width: colWidthPrice,
                          height: 20,
                          alignment: pw.Alignment.center,
                          decoration: pw.BoxDecoration(
                            border: index < focHeaders.length - 1
                                ? const pw.Border(right: pw.BorderSide())
                                : null,
                            color: PdfColors.grey200,
                          ),
                          child: pw.Text(displayHeader,
                              style: pw.TextStyle(
                                  font: boldFont,
                                  fontSize: 6), // Smaller font for longer text
                              textAlign: pw.TextAlign.center),
                        );
                      }),
                    ])
                  ]),

                  // SALES BY COUPON BOOK (New Section - Moved to End)
                  pw.Column(children: [
                    // Main Title (Empty/Colored)
                    pw.Container(
                      height: 20,
                      alignment: pw.Alignment.center,
                      width: double.infinity,
                      decoration: const pw.BoxDecoration(
                        color: PdfColors.purple100,
                        border: pw.Border(bottom: pw.BorderSide()),
                      ),
                      child: pw.Text('', // Empty as requested
                          style: pw.TextStyle(font: boldFont, fontSize: 6),
                          textAlign: pw.TextAlign.center),
                    ),
                    // Sub Headers Row
                    pw.Row(children: [
                      ...couponBookHeaders.asMap().entries.map((entry) {
                        final index = entry.key;
                        final h = entry.value;
                        return pw.Container(
                          width: colWidthPrice,
                          height: 20,
                          alignment: pw.Alignment.center,
                          decoration: pw.BoxDecoration(
                            border: index < couponBookHeaders.length - 1
                                ? const pw.Border(right: pw.BorderSide())
                                : null,
                            color: PdfColors.purple50,
                          ),
                          child: pw.Text(h,
                              style: pw.TextStyle(font: boldFont, fontSize: 6),
                              textAlign: pw.TextAlign.center),
                        );
                      }),
                    ])
                  ]),

                  // BOTTLE DEPOSIT Section
                  pw.Column(children: [
                    // Main Title
                    pw.Container(
                      height: 20,
                      alignment: pw.Alignment.center,
                      width: double.infinity,
                      decoration: const pw.BoxDecoration(
                        color: PdfColors.green100,
                        border: pw.Border(bottom: pw.BorderSide()),
                      ),
                      child: pw.Text('BOTTLE\nDEPOSIT',
                          style: pw.TextStyle(font: boldFont, fontSize: 6),
                          textAlign: pw.TextAlign.center),
                    ),
                    // Sub Headers Row
                    pw.Row(children: [
                      // QTY
                      pw.Container(
                        width: colWidthPrice,
                        height: 20,
                        alignment: pw.Alignment.center,
                        decoration: const pw.BoxDecoration(
                          border: pw.Border(right: pw.BorderSide()),
                          color: PdfColors.green50,
                        ),
                        child: pw.Text('QTY',
                            style: pw.TextStyle(font: boldFont, fontSize: 6),
                            textAlign: pw.TextAlign.center),
                      ),
                      // AMNT
                      pw.Container(
                        width: colWidthPrice,
                        height: 20,
                        alignment: pw.Alignment.center,
                        decoration: const pw.BoxDecoration(
                          color: PdfColors.green50,
                        ),
                        child: pw.Text('AMNT',
                            style: pw.TextStyle(font: boldFont, fontSize: 6),
                            textAlign: pw.TextAlign.center),
                      ),
                    ])
                  ]),

                  // LOSS CHARGES Section
                  pw.Column(children: [
                    pw.Container(
                      height: 20,
                      alignment: pw.Alignment.center,
                      width: double.infinity,
                      decoration: const pw.BoxDecoration(
                        color: PdfColors.red100,
                        border: pw.Border(bottom: pw.BorderSide()),
                      ),
                      child: pw.Text('LOSS CHARGES',
                          style: pw.TextStyle(font: boldFont, fontSize: 6),
                          textAlign: pw.TextAlign.center),
                    ),
                    pw.Row(children: [
                      pw.Container(
                        width: colWidthPrice,
                        height: 20,
                        alignment: pw.Alignment.center,
                        decoration: const pw.BoxDecoration(
                          border: pw.Border(right: pw.BorderSide()),
                          color: PdfColors.red50,
                        ),
                        child: pw.Text('QTY',
                            style: pw.TextStyle(font: boldFont, fontSize: 6),
                            textAlign: pw.TextAlign.center),
                      ),
                      pw.Container(
                        width: colWidthPrice,
                        height: 20,
                        alignment: pw.Alignment.center,
                        decoration:
                            const pw.BoxDecoration(color: PdfColors.red50),
                        child: pw.Text('AMNT',
                            style: pw.TextStyle(font: boldFont, fontSize: 6),
                            textAlign: pw.TextAlign.center),
                      ),
                    ])
                  ]),

                  // COOLER SALE Section
                  pw.Column(children: [
                    pw.Container(
                      height: 20,
                      alignment: pw.Alignment.center,
                      width: double.infinity,
                      decoration: const pw.BoxDecoration(
                        color: PdfColors.blueGrey100,
                        border: pw.Border(bottom: pw.BorderSide()),
                      ),
                      child: pw.Text('COOLER SALE',
                          style: pw.TextStyle(font: boldFont, fontSize: 6),
                          textAlign: pw.TextAlign.center),
                    ),
                    pw.Row(children: [
                      pw.Container(
                        width: colWidthPrice,
                        height: 20,
                        alignment: pw.Alignment.center,
                        decoration: const pw.BoxDecoration(
                          border: pw.Border(right: pw.BorderSide()),
                          color: PdfColors.blueGrey50,
                        ),
                        child: pw.Text('QTY',
                            style: pw.TextStyle(font: boldFont, fontSize: 6),
                            textAlign: pw.TextAlign.center),
                      ),
                      pw.Container(
                        width: colWidthPrice,
                        height: 20,
                        alignment: pw.Alignment.center,
                        decoration:
                            const pw.BoxDecoration(color: PdfColors.blueGrey50),
                        child: pw.Text('AMNT',
                            style: pw.TextStyle(font: boldFont, fontSize: 6),
                            textAlign: pw.TextAlign.center),
                      ),
                    ])
                  ]),

                  // PUMP Section
                  pw.Container(
                    height: 40,
                    alignment: pw.Alignment.center,
                    width: double.infinity,
                    color: PdfColors.yellow100,
                    child: pw.Text('PUMP',
                        style: pw.TextStyle(font: boldFont, fontSize: 6),
                        textAlign: pw.TextAlign.center),
                  ),

                  // DISPENSER Section
                  pw.Container(
                    height: 40,
                    alignment: pw.Alignment.center,
                    width: double.infinity,
                    color: PdfColors.green100,
                    child: pw.Text('DISPENSER',
                        style: pw.TextStyle(font: boldFont, fontSize: 6),
                        textAlign: pw.TextAlign.center),
                  ),

                  // PETBOTTLE & TISSUE Section
                  pw.Container(
                    height: 40,
                    alignment: pw.Alignment.center,
                    width: double.infinity,
                    color: PdfColors.orange100,
                    child: pw.Text('PETBOTTLE\n& TISSUE',
                        style: pw.TextStyle(font: boldFont, fontSize: 6),
                        textAlign: pw.TextAlign.center),
                  ),

                  // TOTAL SALES Section
                  pw.Container(
                    height: 40,
                    alignment: pw.Alignment.center,
                    width: double.infinity,
                    color: PdfColors.yellow,
                    child: pw.Text('TOTAL\nSALES',
                        style: pw.TextStyle(font: boldFont, fontSize: 6),
                        textAlign: pw.TextAlign.center),
                  ),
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
                // FOC Columns
                ...Map.fromEntries(List.generate(
                    focHeaders.length,
                    (index) => MapEntry(
                        index + 2 + priceHeaders.length + couponHeaders.length,
                        pw.FixedColumnWidth(colWidthPrice)))),
                // Coupon Book Columns
                ...Map.fromEntries(List.generate(
                    couponBookHeaders.length,
                    (index) => MapEntry(
                        index +
                            2 +
                            priceHeaders.length +
                            couponHeaders.length +
                            focHeaders.length,
                        pw.FixedColumnWidth(colWidthPrice)))),

                // Deposit Columns
                (2 +
                        priceHeaders.length +
                        couponHeaders.length +
                        focHeaders.length +
                        couponBookHeaders.length):
                    pw.FixedColumnWidth(colWidthPrice),
                (2 +
                    priceHeaders.length +
                    couponHeaders.length +
                    focHeaders.length +
                    couponBookHeaders.length +
                    1): pw.FixedColumnWidth(colWidthPrice),
                // Loss Charges
                (2 +
                    priceHeaders.length +
                    couponHeaders.length +
                    focHeaders.length +
                    couponBookHeaders.length +
                    2): pw.FixedColumnWidth(colWidthPrice),
                (2 +
                    priceHeaders.length +
                    couponHeaders.length +
                    focHeaders.length +
                    couponBookHeaders.length +
                    3): pw.FixedColumnWidth(colWidthPrice),
                // Cooler
                (2 +
                    priceHeaders.length +
                    couponHeaders.length +
                    focHeaders.length +
                    couponBookHeaders.length +
                    4): pw.FixedColumnWidth(colWidthPrice),
                (2 +
                    priceHeaders.length +
                    couponHeaders.length +
                    focHeaders.length +
                    couponBookHeaders.length +
                    5): pw.FixedColumnWidth(colWidthPrice),
                // Pump
                (2 +
                    priceHeaders.length +
                    couponHeaders.length +
                    focHeaders.length +
                    couponBookHeaders.length +
                    6): pw.FixedColumnWidth(colWidthSingle),
                // Dispenser
                (2 +
                    priceHeaders.length +
                    couponHeaders.length +
                    focHeaders.length +
                    couponBookHeaders.length +
                    7): pw.FixedColumnWidth(colWidthSingle),
                // Pet & Tissue
                (2 +
                    priceHeaders.length +
                    couponHeaders.length +
                    focHeaders.length +
                    couponBookHeaders.length +
                    8): pw.FixedColumnWidth(colWidthSingle),
                // Total Sales
                (2 +
                    priceHeaders.length +
                    couponHeaders.length +
                    focHeaders.length +
                    couponBookHeaders.length +
                    9): pw.FixedColumnWidth(colWidthTotalSales),
              },
              children: [
                // Data Rows
                ...dataRows.asMap().entries.map((entry) {
                  final index = entry.key;
                  final row = entry.value;
                  return pw.TableRow(
                    children: [
                      pw.Container(
                          width: colWidthSl,
                          padding: pw.EdgeInsets.all(8),
                          alignment: pw.Alignment.center,
                          child: pw.Text('${index + 1}',
                              style: pw.TextStyle(font: font, fontSize: 6),
                              textAlign: pw.TextAlign.center)),

                      pw.Container(
                          width: colWidthRoute,
                          alignment: pw.Alignment.centerLeft,
                          padding: pw.EdgeInsets.all(4),
                          child: pw.Text(row['staffName'].toString(),
                              style: pw.TextStyle(font: font, fontSize: 6),
                              textAlign: pw.TextAlign.left)),

                      // 5 Gallon Sales Data
                      ...priceHeaders.map((h) {
                        final val = row[h] ?? 0;
                        return pw.Container(
                            padding: pw.EdgeInsets.all(4),
                            width: colWidthPrice,
                            alignment: pw.Alignment.center,
                            child: pw.Text(
                                val == 0 ? '' : val.toStringAsFixed(0),
                                style: pw.TextStyle(font: font, fontSize: 6),
                                textAlign: pw.TextAlign.center));
                      }),

                      // Coupon Sales Data
                      ...couponHeaders.map((h) {
                        final val = row[h] ?? 0;
                        return pw.Container(
                            padding: pw.EdgeInsets.all(4),
                            width: colWidthPrice,
                            alignment: pw.Alignment.center,
                            child: pw.Text(
                                val == 0 ? '' : val.toStringAsFixed(0),
                                style: pw.TextStyle(font: font, fontSize: 6),
                                textAlign: pw.TextAlign.center));
                      }),

                      // FOC Sales Data
                      ...focHeaders.map((h) {
                        final val = row[h] ?? 0;
                        return pw.Container(
                            padding: pw.EdgeInsets.all(4),
                            width: colWidthPrice,
                            alignment: pw.Alignment.center,
                            child: pw.Text(
                                val == 0 ? '' : val.toStringAsFixed(0),
                                style: pw.TextStyle(font: font, fontSize: 6),
                                textAlign: pw.TextAlign.center));
                      }),

                      // Coupon Book Sales Data (Moved to End)
                      ...couponBookHeaders.map((h) {
                        final val = row[h] ?? 0;
                        return pw.Container(
                            padding: pw.EdgeInsets.all(4),
                            width: colWidthPrice,
                            alignment: pw.Alignment.center,
                            child: pw.Text(
                                val == 0 ? '' : val.toStringAsFixed(0),
                                style: pw.TextStyle(font: font, fontSize: 6),
                                textAlign: pw.TextAlign.center));
                      }),

                      // Deposit QTY
                      pw.Container(
                          padding: pw.EdgeInsets.all(4),
                          width: colWidthPrice,
                          alignment: pw.Alignment.center,
                          child: pw.Text(
                              (row['DEPOSIT_QTY'] ?? 0) == 0
                                  ? ''
                                  : (row['DEPOSIT_QTY'] as double)
                                      .toStringAsFixed(0),
                              style: pw.TextStyle(font: font, fontSize: 6),
                              textAlign: pw.TextAlign.center)),
                      // Deposit AMNT
                      _cell(
                          (row['DEPOSIT_AMNT'] ?? 0) == 0
                              ? ''
                              : (row['DEPOSIT_AMNT'] as double)
                                  .toStringAsFixed(0),
                          font,
                          align: pw.TextAlign.center),

                      // LOSS QTY
                      _cell(
                          (row['LOSS_QTY'] ?? 0) == 0
                              ? ''
                              : (row['LOSS_QTY'] as double).toStringAsFixed(0),
                          font,
                          align: pw.TextAlign.center),
                      // LOSS AMNT
                      _cell(
                          (row['LOSS_AMNT'] ?? 0) == 0
                              ? ''
                              : (row['LOSS_AMNT'] as double).toStringAsFixed(0),
                          font,
                          align: pw.TextAlign.center),

                      // COOLER QTY
                      _cell(
                          (row['COOLER_QTY'] ?? 0) == 0
                              ? ''
                              : (row['COOLER_QTY'] as double)
                                  .toStringAsFixed(0),
                          font,
                          align: pw.TextAlign.center),
                      // COOLER AMNT
                      _cell(
                          (row['COOLER_AMNT'] ?? 0) == 0
                              ? ''
                              : (row['COOLER_AMNT'] as double)
                                  .toStringAsFixed(0),
                          font,
                          align: pw.TextAlign.center),

                      // PUMP
                      _cell(
                          (row['PUMP_AMNT'] ?? 0) == 0
                              ? ''
                              : (row['PUMP_AMNT'] as double).toStringAsFixed(0),
                          font,
                          align: pw.TextAlign.center),

                      // DISPENSER
                      _cell(
                          (row['DISPENSER_AMNT'] ?? 0) == 0
                              ? ''
                              : (row['DISPENSER_AMNT'] as double)
                                  .toStringAsFixed(0),
                          font,
                          align: pw.TextAlign.center),

                      // PET & TISSUE
                      _cell(
                          (row['PET_TISSUE_AMNT'] ?? 0) == 0
                              ? ''
                              : (row['PET_TISSUE_AMNT'] as double)
                                  .toStringAsFixed(0),
                          font,
                          align: pw.TextAlign.center),

                      // TOTAL SALES
                      _cell(
                          (row['TOTAL_SALES'] ?? 0) == 0
                              ? ''
                              : (row['TOTAL_SALES'] as double)
                                  .toStringAsFixed(0),
                          font,
                          align: pw.TextAlign.center),
                    ],
                  );
                }).toList(),

                // Total Row
                pw.TableRow(
                  decoration: const pw.BoxDecoration(color: PdfColors.grey200),
                  children: [
                    pw.Container(width: colWidthSl),
                    pw.Container(
                        padding: pw.EdgeInsets.all(4),
                        width: colWidthRoute,
                        alignment: pw.Alignment.center,
                        child: pw.Text('Total',
                            style: pw.TextStyle(font: boldFont, fontSize: 6),
                            textAlign: pw.TextAlign.center)),

                    // 5 Gallon Totals
                    ...priceHeaders.map((h) {
                      final val = columnTotals[h] ?? 0;
                      return pw.Container(
                          padding: pw.EdgeInsets.all(4),
                          width: colWidthPrice,
                          alignment: pw.Alignment.center,
                          child: pw.Text(val == 0 ? '' : val.toStringAsFixed(0),
                              style: pw.TextStyle(font: boldFont, fontSize: 6),
                              textAlign: pw.TextAlign.center));
                    }),

                    // Coupon Totals
                    ...couponHeaders.map((h) {
                      final val = columnTotals[h] ?? 0;
                      return pw.Container(
                          padding: pw.EdgeInsets.all(4),
                          width: colWidthPrice,
                          alignment: pw.Alignment.center,
                          child: pw.Text(val == 0 ? '' : val.toStringAsFixed(0),
                              style: pw.TextStyle(font: boldFont, fontSize: 6),
                              textAlign: pw.TextAlign.center));
                    }),

                    // FOC Totals
                    ...focHeaders.map((h) {
                      final val = columnTotals[h] ?? 0;
                      return pw.Container(
                          padding: pw.EdgeInsets.all(4),
                          width: colWidthPrice,
                          alignment: pw.Alignment.center,
                          child: pw.Text(val == 0 ? '' : val.toStringAsFixed(0),
                              style: pw.TextStyle(font: boldFont, fontSize: 6),
                              textAlign: pw.TextAlign.center));
                    }),

                    // Coupon Book Totals (Moved to End)
                    ...couponBookHeaders.map((h) {
                      final val = columnTotals[h] ?? 0;
                      return pw.Container(
                          padding: pw.EdgeInsets.all(4),
                          width: colWidthPrice,
                          alignment: pw.Alignment.center,
                          child: pw.Text(val == 0 ? '' : val.toStringAsFixed(0),
                              style: pw.TextStyle(font: boldFont, fontSize: 6),
                              textAlign: pw.TextAlign.center));
                    }),

                    // Deposit Totals
                    // QTY
                    pw.Container(
                        width: colWidthPrice,
                        padding: pw.EdgeInsets.all(4),
                        alignment: pw.Alignment.center,
                        child: pw.Text(
                            (columnTotals['DEPOSIT_QTY'] ?? 0) == 0
                                ? ''
                                : (columnTotals['DEPOSIT_QTY']!)
                                    .toStringAsFixed(0),
                            style: pw.TextStyle(font: boldFont, fontSize: 6),
                            textAlign: pw.TextAlign.center)),
                    // AMNT
                    _cell(
                        (columnTotals['DEPOSIT_AMNT'] ?? 0) == 0
                            ? ''
                            : (columnTotals['DEPOSIT_AMNT']!)
                                .toStringAsFixed(0),
                        boldFont,
                        align: pw.TextAlign.center),

                    // LOSS Totals
                    _cell(
                        (columnTotals['LOSS_QTY'] ?? 0) == 0
                            ? ''
                            : (columnTotals['LOSS_QTY']!).toStringAsFixed(0),
                        boldFont,
                        align: pw.TextAlign.center),
                    _cell(
                        (columnTotals['LOSS_AMNT'] ?? 0) == 0
                            ? ''
                            : (columnTotals['LOSS_AMNT']!).toStringAsFixed(0),
                        boldFont,
                        align: pw.TextAlign.center),

                    // COOLER Totals
                    _cell(
                        (columnTotals['COOLER_QTY'] ?? 0) == 0
                            ? ''
                            : (columnTotals['COOLER_QTY']!).toStringAsFixed(0),
                        boldFont,
                        align: pw.TextAlign.center),
                    _cell(
                        (columnTotals['COOLER_AMNT'] ?? 0) == 0
                            ? ''
                            : (columnTotals['COOLER_AMNT']!).toStringAsFixed(0),
                        boldFont,
                        align: pw.TextAlign.center),

                    // Other Totals
                    _cell(
                        (columnTotals['PUMP_AMNT'] ?? 0) == 0
                            ? ''
                            : (columnTotals['PUMP_AMNT']!).toStringAsFixed(0),
                        boldFont,
                        align: pw.TextAlign.center),
                    _cell(
                        (columnTotals['DISPENSER_AMNT'] ?? 0) == 0
                            ? ''
                            : (columnTotals['DISPENSER_AMNT']!)
                                .toStringAsFixed(0),
                        boldFont,
                        align: pw.TextAlign.center),
                    _cell(
                        (columnTotals['PET_TISSUE_AMNT'] ?? 0) == 0
                            ? ''
                            : (columnTotals['PET_TISSUE_AMNT']!)
                                .toStringAsFixed(0),
                        boldFont,
                        align: pw.TextAlign.center),

                    // TOTAL SALES
                    _cell(
                        (columnTotals['TOTAL_SALES'] ?? 0) == 0
                            ? ''
                            : (columnTotals['TOTAL_SALES']!).toStringAsFixed(0),
                        boldFont,
                        align: pw.TextAlign.center),
                  ],
                ),
              ],
            ),
            pw.SizedBox(height: 10),
          ];
        },
      ),
    );

    final bytes = await pdf.save();
    final blob = html.Blob([bytes], 'application/pdf');
    final url = html.Url.createObjectUrlFromBlob(blob);
    final anchor = html.AnchorElement()
      ..href = url
      ..style.display = 'none'
      ..download = 'Cashier_Report_${dateText.replaceAll('/', '-')}.pdf';

    html.document.body?.children.add(anchor);
    anchor.click();
    html.document.body?.children.remove(anchor);
    html.Url.revokeObjectUrl(url);
  }

  pw.Widget _cell(String text, pw.Font font,
      {pw.TextAlign align = pw.TextAlign.left}) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(top: 8),
      child: pw.Text(
        text,
        style: pw.TextStyle(font: font, fontSize: 6),
        textAlign: align,
      ),
    );
  }
}
