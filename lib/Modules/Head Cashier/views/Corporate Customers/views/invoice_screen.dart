import 'dart:io';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:provider/provider.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Constants/my_functions.dart';
import '../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Sales Executive/models/customerDetailsModel.dart';
import '../../../../SalesManager/modalClass/coupenModel.dart';
import '../../../../Salesman/controllers/salesManProvider.dart';
import '../../../../Salesman/models/salesDetailsModel.dart';
// import 'dart:html' as html;

import '../../../../Salesman/views/homeScreen/views/InvoiceScreen.dart'; // for web download (only when building web)

class CorporateCustomerInvoiceScreen extends StatelessWidget {
  final CustomerDetailsModel customerData;
  final List<SummaryDetailsModel> summaryData;
  final String billId;

  const CorporateCustomerInvoiceScreen({
    super.key,
    required this.customerData,
    required this.billId,
    required this.summaryData,
  });


  @override
  Widget build(BuildContext context) {
    // constrain width on larger screens for a paper-like look
    const double maxContentWidth = 900;

    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: "Tax Invoice",
        fontSize: 16,
        fontWeight: wt500,
        onBackPressed: () {
          Navigator.pop(context);
        },
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: maxContentWidth),
              child: Container(
                width: double.infinity,
                padding:
                    const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
                decoration: const BoxDecoration(
                  color: Colors.white, // Background color of the container
                  boxShadow: [
                    BoxShadow(
                      color: Color(0x1A000000), // Matches #0000001A
                      offset: Offset(0, 0),
                      blurRadius: 6, // Creates a 6px blur
                      spreadRadius: 0, // No spread
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // Header with title and action buttons
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Text(
                            "Tax Invoice",
                            style: GoogleFonts.inter(
                              fontSize: 18,
                              color: Colors.black,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Image.asset(
                              "assets/images/Logo.png",
                              scale: 4,
                            ),
                            const SizedBox(
                              height: 2,
                            ),
                            Text(
                              "Mineral-Water",
                              style: GoogleFonts.inter(
                                fontSize: 10,
                                color: Colors.black,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Text(
                              "Desalination & Filling Factory ",
                              style: GoogleFonts.inter(
                                fontSize: 10,
                                color: Colors.black,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            Text(
                              "Toll Free 800 50005",
                              style: GoogleFonts.inter(
                                fontSize: 10,
                                color: Colors.black,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            Text(
                              "E-mail: info@rivierewater.com",
                              style: GoogleFonts.inter(
                                fontSize: 10,
                                color: Colors.black,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            Text(
                              'TRN: 100264623800003',
                              style: GoogleFonts.inter(
                                fontSize: 10,
                                color: Colors.black,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),

                    sizedBoxHT3,
                    Divider(
                      color: grey9B9B.withOpacity(0.5),
                    ),
                    sizedBoxHT5,

                    // Bill to and invoice details
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 3,
                          child: Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(6),
                              border: Border.all(
                                color: grey9B9B.withOpacity(0.3),
                                width: 1,
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Bill to:",
                                  style: GoogleFonts.inter(
                                    fontSize: 11,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                sizedBoxHT3,
                                Consumer<SalesManProvider>(
                                    builder: (context34, salesmanPro, child) {
                                      return Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            customerData.customerName,
                                            style: GoogleFonts.inter(
                                              fontSize: 11,
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                          Text(
                                            "${customerData.buildingName}, ${customerData.buildingNumber}",
                                            style: GoogleFonts.inter(
                                              fontSize: 11,
                                              color: Colors.black,
                                              fontWeight: FontWeight.w400,
                                            ),
                                          ),
                                          Text(
                                            "TEL: ${customerData.customerPhone}",
                                            style: GoogleFonts.inter(
                                              fontSize: 11,
                                              color: Colors.black,
                                              fontWeight: FontWeight.w400,
                                            ),
                                          ),
                                          Text(
                                            "${customerData.region}, ${customerData.route}",
                                            style: GoogleFonts.inter(
                                              fontSize: 11,
                                              color: Colors.black,
                                              fontWeight: FontWeight.w400,
                                            ),
                                          ),
                                          Text(
                                            "${customerData.location}, ${customerData.mainRoad}",
                                            style: GoogleFonts.inter(
                                              fontSize: 11,
                                              color: Colors.black,
                                              fontWeight: FontWeight.w400,
                                            ),
                                          ),
                                          Text(
                                            "TRN : ${customerData.trnNumber}",
                                            style: GoogleFonts.inter(
                                              fontSize: 11,
                                              color: Colors.black,
                                              fontWeight: FontWeight.w400,
                                            ),
                                          ),
                                        ],
                                      );
                                    }),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(width: 10),

                        Expanded(
                          flex: 2,
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(6),
                              border: Border.all(
                                color: grey9B9B.withOpacity(0.3),
                                width: 1,
                              ),
                            ),
                            child: Column(
                              children: [
                                // Header row
                                Container(
                                  padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
                                  decoration: BoxDecoration(
                                    color: grey9B9B.withOpacity(0.1),
                                    borderRadius: const BorderRadius.only(
                                      topLeft: Radius.circular(5),
                                      topRight: Radius.circular(5),
                                    ),
                                  ),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          "Date",
                                          style: GoogleFonts.inter(
                                            fontSize: 10,
                                            color: Colors.black,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                      Expanded(
                                        child: Text(
                                          "Invoice Number",
                                          textAlign: TextAlign.right,
                                          style: GoogleFonts.inter(
                                            fontSize: 10,
                                            color: Colors.black,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                // Value row
                                Container(
                                  padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          outputDateFormat.format(DateTime.now()),
                                          style: GoogleFonts.inter(
                                            fontSize: 10,
                                            color: Colors.black,
                                            fontWeight: FontWeight.w400,
                                          ),
                                        ),
                                      ),
                                      Expanded(
                                        child: Text(
                                          '${customerData.route}_$billId',
                                          textAlign: TextAlign.right,
                                          style: GoogleFonts.inter(
                                            fontSize: 10,
                                            color: Colors.black,
                                            fontWeight: FontWeight.w400,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),

                    sizedBoxHT10,

                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(1),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5),
                          border:Border.all(color: grey.shade300)
                      ),
                      child: _buildInvoiceTable(context),
                    ),

                    const SizedBox(height: 18),

                    // Totals and footer row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            _totalRow("Subtotal",
                                _calculateSubtotal().toStringAsFixed(2)),
                            const SizedBox(height: 6),
                            const SizedBox(height: 8),
                            _totalRow(
                              "Total",
                              _calculateGrandTotal().toStringAsFixed(2),
                              isBold: true,
                            ),
                          ],
                        ),
                      ],
                    ),

                    const SizedBox(height: 30),

                    Center(
                      child: Text("Thank you",
                          style: GoogleFonts.inter(
                              fontSize: 12, fontWeight: FontWeight.w600)),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
  Future<void> generateInvoicePdf({
    required CustomerDetailsModel customerData,
    required String billId,
    required List<SalesTableItem> invoiceItems,
  }) async {
    final pdf = pw.Document();

    final font = await PdfGoogleFonts.interRegular();
    final boldFont = await PdfGoogleFonts.interBold();

    // Load logo image
    final logoBytes = await rootBundle.load("assets/images/Logo.png");
    final logoImage = pw.MemoryImage(logoBytes.buffer.asUint8List());

    pdf.addPage(
      pw.MultiPage(
        pageTheme: pw.PageTheme(
          margin: const pw.EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          textStyle: pw.TextStyle(font: font, fontSize: 10),
        ),
        build: (context) => [
          // Header Row
          pw.Row(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Expanded(
                child: pw.Text(
                  "Tax Invoice",
                  style: pw.TextStyle(
                    font: boldFont,
                    fontSize: 18,
                  ),
                ),
              ),
              pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.end,
                children: [
                  pw.Image(logoImage, width: 60),
                  pw.SizedBox(height: 4),
                  pw.Text("Mineral-Water", style: pw.TextStyle(font: boldFont)),
                  pw.Text("Desalination & Filling Factory"),
                  pw.Text("Toll Free 800 50005"),
                  pw.Text("E-mail: info@rivierewater.com"),
                  pw.Text("TRN: 100264623800003"),
                ],
              ),
            ],
          ),
          pw.Divider(thickness: 0.5),

          pw.SizedBox(height: 8),

          // Bill To + Invoice Info
          pw.Row(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Expanded(
                flex: 3,
                child: pw.Container(
                  padding: const pw.EdgeInsets.all(8),
                  decoration: pw.BoxDecoration(
                    border: pw.Border.all(color: pw.Colors.white24),
                    borderRadius: pw.BorderRadius.circular(6),
                  ),
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text("Bill to:",
                          style: pw.TextStyle(font: boldFont, fontSize: 11)),
                      pw.SizedBox(height: 4),
                      pw.Text(customerData.customerName),
                      pw.Text(
                          "${customerData.buildingName}, ${customerData.buildingNumber}"),
                      pw.Text("TEL: ${customerData.customerPhone}"),
                      pw.Text("${customerData.region}, ${customerData.route}"),
                      pw.Text(
                          "${customerData.location}, ${customerData.mainRoad}"),
                      pw.Text("TRN : ${customerData.trnNumber}"),
                    ],
                  ),
                ),
              ),
              pw.SizedBox(width: 10),
              pw.Expanded(
                flex: 2,
                child: pw.Container(
                  decoration: pw.BoxDecoration(
                    borderRadius: pw.BorderRadius.circular(6),
                    // border: pw.Border.all(color: PdfColors.grey300),
                  ),
                  child: pw.Column(
                    children: [
                      // Header
                      pw.Container(
                        padding: const pw.EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        // color: PdfColors.grey100,
                        child: pw.Row(
                          children: [
                            pw.Expanded(
                                child: pw.Text("Date",
                                    style: pw.TextStyle(font: boldFont))),
                            pw.Expanded(
                                child: pw.Text("Invoice Number",
                                    textAlign: pw.TextAlign.right,
                                    style: pw.TextStyle(font: boldFont))),
                          ],
                        ),
                      ),
                      // Values
                      pw.Container(
                        padding: const pw.EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        child: pw.Row(
                          children: [
                            pw.Expanded(
                              child: pw.Text(
                                DateTime.now()
                                    .toString()
                                    .split(" ")
                                    .first, // today's date
                              ),
                            ),
                            pw.Expanded(
                              child: pw.Text(
                                "${customerData.route}_$billId",
                                textAlign: pw.TextAlign.right,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          pw.SizedBox(height: 12),

          // Table Section
          _buildInvoicePdfTable(invoiceItems, font, boldFont),

          pw.SizedBox(height: 18),

          // Totals
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.end,
            children: [
              pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.end,
                children: [
                  _totalPdfRow("Subtotal", _calculateSubtotal(), font),
                  pw.SizedBox(height: 6),
                  _totalPdfRow("Total", _calculateSubtotal(), boldFont,
                      isBold: true),
                ],
              ),
            ],
          ),

          pw.SizedBox(height: 24),
          pw.Center(
            child: pw.Text("Thank you",
                style: pw.TextStyle(font: boldFont, fontSize: 12)),
          ),
        ],
      ),
    );

    // Save the PDF to a local file
    final output = await getApplicationDocumentsDirectory();
    final file = File("${output.path}/Invoice_$billId.pdf");
    await file.writeAsBytes(await pdf.save());

    print("✅ PDF generated successfully: ${file.path}");
  }

  pw.Widget _buildInvoicePdfTable(
      List<SalesTableItem> items, pw.Font font, pw.Font boldFont) {
    return pw.Table.fromTextArray(
      // border: pw.TableBorder.all(color: PdfColors.grey300, width: 0.6),
      // headerDecoration: pw.BoxDecoration(color: PdfColors.grey200),
      headerStyle: pw.TextStyle(font: boldFont, fontSize: 10),
      cellStyle: pw.TextStyle(font: font, fontSize: 9),
      headers: ["Sl No", "Description", "Qty", "Unit Price", "Amount"],
      data: List.generate(items.length, (index) {
        final item = items[index];
        return [
          (index + 1).toString(),
          item.itemName,
          item.quantity.toString(),
          item.price.toStringAsFixed(2),
          (item.price * item.quantity).toStringAsFixed(2),
        ];
      }),
    );
  }

  pw.Widget _totalPdfRow(String label, double amount, pw.Font font,
      {bool isBold = false}) {
    return pw.Row(
      children: [
        pw.Text(
          "$label: ",
          style: pw.TextStyle(
            font: font,
            fontSize: 10,
            fontWeight: isBold ? pw.FontWeight.bold : pw.FontWeight.normal,
          ),
        ),
        pw.SizedBox(width: 8),
        pw.Text(
          amount.toStringAsFixed(2),
          style: pw.TextStyle(
            font: font,
            fontSize: 10,
            fontWeight: isBold ? pw.FontWeight.bold : pw.FontWeight.normal,
          ),
        ),
      ],
    );
  }
  // Small helper to build the info boxes at right side
  Widget _infoBox({
    required String titleLeft,
    required String titleRight,
    required String valueLeft,
    required String valueRight,
  }) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: grey9B9B.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
            decoration: BoxDecoration(
              color: grey9B9B.withOpacity(0.08),
              borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(6), topRight: Radius.circular(6)),
            ),
            child: Row(
              children: [
                Expanded(
                    child: Text(titleLeft,
                        style: GoogleFonts.inter(
                            fontSize: 9, fontWeight: FontWeight.w600))),
                Expanded(
                    child: Text(titleRight,
                        textAlign: TextAlign.right,
                        style: GoogleFonts.inter(
                            fontSize: 9, fontWeight: FontWeight.w600))),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
            child: Row(
              children: [
                Expanded(
                    child:
                        Text(valueLeft, style: GoogleFonts.inter(fontSize: 9))),
                Expanded(
                    child: Text(valueRight,
                        textAlign: TextAlign.right,
                        style: GoogleFonts.inter(fontSize: 9))),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInvoiceTable(BuildContext context) {
    if (summaryData.isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(8.0),
        child: Text(
          "No invoice data available",
          style: GoogleFonts.inter(fontSize: 12),
        ),
      );
    }

    List<SalesTableItem> tableItems = [];
    int serial = 1;

    for (var data in summaryData) {
      // 🚫 Skip all RETURN type agreements
      if (data.agreementType == "RETURN") continue;

      // 1️⃣ Add Water
      if (data.filledfivegallonbottle != 0) {
        tableItems.add(
          SalesTableItem(
            slNo: "$serial",
            itemName: "Water",
            saleType: data.agreementType,
            price: data.customerPrice,
            quantity: data.filledfivegallonbottle,
            amount: data.totalBillAmount,
              deliveryDate: data.addedDate
          ),
        );
      }

      // 2️⃣ Five Gallon Deposit or Lost
      if ((data.fiveGallonBottle != null &&
              data.fiveGallonBottle.deposit != 0) ||
          (data.agreementType == "LOST" &&
              data.fiveGallonBottle.facility != 0)) {
        tableItems.add(
          SalesTableItem(
            slNo: '',
            itemName: (data.agreementType == "LOST" &&
                    data.fiveGallonBottle.facility != 0)
                ? "Bottle Lost"
                : "Five Gallon - Deposit",
            saleType: (data.agreementType == "LOST" &&
                    data.fiveGallonBottle.facility != 0)
                ? "Bottle Lost"
                : "Five Gallon - Deposit",
            price: data.fiveGallonBottle.depositPrice,
            quantity: (data.agreementType == "LOST" &&
                    data.fiveGallonBottle.facility != 0)
                ? data.fiveGallonBottle.facility
                : data.fiveGallonBottle.deposit,
            amount: (data.agreementType == "LOST" &&
                    data.fiveGallonBottle.facility != 0)
                ? (data.fiveGallonBottle.facility *
                    data.fiveGallonBottle.totalPrice)
                : (data.fiveGallonBottle.deposit *
                    data.fiveGallonBottle.totalPrice),
              deliveryDate: data.addedDate
          ),
        );
      }

      // 3️⃣ Products
      if (data.products != null && data.products.isNotEmpty) {
        data.products.forEach((key, val) {
          try {
            String name = '';
            double price = 0;
            int qty = 1;
            String plan = '';

            if (val is Map<String, dynamic>) {
              name = val['NAME']?.toString() ?? val['name']?.toString() ?? '';
              plan = val['PLAN']?.toString() ?? val['plans']?.toString() ?? '';
              price = (val['PRICE'] ?? val['price'] ?? 0).toDouble();
              qty = (val['QUANTITY'] ?? val['quantity'] ?? 1).toInt();
            } else if (val is ProductsModel) {
              name = val.productName;
              price = val.price;
              qty = val.quantity;
              plan = val.plans;
            } else {
              try {
                final map = val.toMap();
                name = map['NAME']?.toString() ?? map['name']?.toString() ?? '';
                price = (map['PRICE'] ?? map['price'] ?? 0).toDouble();
                qty = (map['QUANTITY'] ?? map['quantity'] ?? 1).toInt();
                plan =
                    map['PLAN']?.toString() ?? map['plans']?.toString() ?? '';
              } catch (_) {
                name = '';
                price = 0;
                qty = 1;
                plan = '';
              }
            }

            final amount = qty * price;

            tableItems.add(
              SalesTableItem(
                slNo: data.filledfivegallonbottle == 0 ? "$serial" : "",
                itemName: name,
                saleType: 'Product',
                price: (data.agreementType != "LOST" && plan == "Facility")
                    ? 0.0
                    : price,
                quantity: qty,
                amount: (data.agreementType != "LOST" && plan == "Facility")
                    ? 0.0
                    : amount,
                  deliveryDate: data.addedDate
              ),
            );
          } catch (e) {
            debugPrint('Error processing product: $e');
          }
        });
      }

      // 4️⃣ Coupons
      if (data.couponDataList.isNotEmpty) {
        data.couponDataList.forEach((key, val) {
          try {
            String name = key.toString();
            double price = 0;
            int qty = 1;

            if (val is Map<String, dynamic>) {
              name = val['NAME']?.toString() ?? key.toString();
              price = (val['PRICE'] ?? 0).toDouble();
              qty = (val['QUANTITY'] ?? 1).toInt();
            } else if (val is CouponModel) {
              name = val.name;
              price = (val.toJson()['PRICE'] ?? 0).toDouble();
              qty = (val.toJson()['QUANTITY'] ?? 1).toInt();
            }

            double amount = price * qty;

            tableItems.add(
              SalesTableItem(
                slNo: "",
                itemName: name,
                saleType: 'Coupon',
                price: price,
                quantity: qty,
                amount: amount,
                deliveryDate: data.addedDate
              ),
            );
          } catch (e) {
            debugPrint('❌ Error processing coupon $key: $e');
          }
        });
      }

      serial++;
    }

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minWidth: 700),
        child: DataTable(
          columnSpacing: 30,
          horizontalMargin: 3,
          dataRowMinHeight: 20,
          dataRowMaxHeight: 30,

          headingRowColor: MaterialStateColor.resolveWith(
                (states) => whiteFFFF,
          ),
          dividerThickness: 1.01,
          showBottomBorder: true,
          headingRowHeight: 30,

          columns: [
            DataColumn(
                label: Text("Sl No",
                    style: GoogleFonts.inter(
                        fontSize: 11, fontWeight: FontWeight.w600))),
            DataColumn(
                label: Text("D.O Date",
                    style: GoogleFonts.inter(
                        fontSize: 11, fontWeight: FontWeight.w600))),
            DataColumn(
                label: Text("Description",
                    style: GoogleFonts.inter(
                        fontSize: 11, fontWeight: FontWeight.w600))),
            DataColumn(
                label: Text("Quantity",
                    style: GoogleFonts.inter(
                        fontSize: 11, fontWeight: FontWeight.w600))),
            DataColumn(
                label: Text("Unit Price",
                    style: GoogleFonts.inter(
                        fontSize: 11, fontWeight: FontWeight.w600))),
            DataColumn(
                label: Text("Gross Amt.",
                    style: GoogleFonts.inter(
                        fontSize: 11, fontWeight: FontWeight.w600))),
            DataColumn(
                label: Text("VAT",
                    style: GoogleFonts.inter(
                        fontSize: 11, fontWeight: FontWeight.w600))),
            DataColumn(
                label: Text("VAT Amt.",
                    style: GoogleFonts.inter(
                        fontSize: 11, fontWeight: FontWeight.w600))),
            DataColumn(
                label: Text("Net Amount",
                    style: GoogleFonts.inter(
                        fontSize: 11, fontWeight: FontWeight.w600))),
          ],
          rows: tableItems.map((it) {
            double qty = it.quantity.toDouble();
            double rate = it.price;
            double vatPercentage =
                it.saleType == "Five Gallon - Deposit" ? 0.0 : 5.0;

            double unitPrice = customerData.customerTaxCategory == "INCLUDING"
                ? (it.saleType == "Five Gallon - Deposit" ? rate : rate / 1.05)
                : rate;

            double grossAmt = qty * unitPrice;
            double vatAmt = grossAmt * (vatPercentage / 100);
            double netAmt = grossAmt + vatAmt;

            return DataRow(cells: [
              DataCell(Text(it.slNo, style: GoogleFonts.inter(fontSize: 11))),
              DataCell(Text(DateFormat("dd/MM/yyyy").format(it.deliveryDate), style: GoogleFonts.inter(fontSize: 11))),
              DataCell(Text('${it.itemName} (${it.saleType})',
                  style: GoogleFonts.inter(fontSize: 11))),
              DataCell(Text('${it.quantity}',
                  style: GoogleFonts.inter(fontSize: 11))),
              DataCell(Text(rate.toStringAsFixed(2),
                  style: GoogleFonts.inter(fontSize: 11))),
              DataCell(Text(grossAmt.toStringAsFixed(2),
                  style: GoogleFonts.inter(fontSize: 11))),
              DataCell(Text('${vatPercentage.toStringAsFixed(1)}%',
                  style: GoogleFonts.inter(fontSize: 11))),
              DataCell(Text(vatAmt.toStringAsFixed(2),
                  style: GoogleFonts.inter(fontSize: 11))),
              DataCell(Text(netAmt.toStringAsFixed(2),
                  style: GoogleFonts.inter(fontSize: 11))),
            ]);
          }).toList(),

        ),
      ),
    );
  }

  // Totals calculations derived from summaryData
  double _calculateSubtotal() {
    double subtotal = 0.0;
    for (var s in summaryData) {
      subtotal += s.totalBillAmount;
    }
    return subtotal;
  }

  double _calculateGrandTotal() {
    return _calculateSubtotal();
  }

  // small widget for displaying totals
  Widget _totalRow(String label, String value, {bool isBold = false}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(label,
            style: GoogleFonts.inter(
                fontSize: 11,
                fontWeight: isBold ? FontWeight.w700 : FontWeight.w500)),
        const SizedBox(width: 12),
        Text(value,
            style: GoogleFonts.inter(
                fontSize: 12,
                fontWeight: isBold ? FontWeight.w800 : FontWeight.w600)),
      ],
    );
  }
}

class SalesTableItem {
  final String slNo;
  final String itemName;
  final String saleType; // Sale, Facility, Return, etc.
  final double price;
  final int quantity;
  final double amount;
  final DateTime deliveryDate;

  SalesTableItem({
    required this.slNo,
    required this.itemName,
    required this.saleType,
    required this.price,
    required this.quantity,
    required this.amount,
    required this.deliveryDate,
  });
}
