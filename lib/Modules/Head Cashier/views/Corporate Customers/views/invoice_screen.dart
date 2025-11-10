import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Constants/my_functions.dart';
import '../../../../Sales Executive/models/customerDetailsModel.dart';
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

  // Simple print helper that calls the browser print dialog on web,
  // or the system print on other platforms if implemented elsewhere.
  // void _handlePrint(BuildContext context) {
  //   if (kIsWeb) {
  //     html.window.print();
  //     return;
  //   }
  //   // For mobile/desktop you can integrate a proper printing/pdf plugin.
  //   ScaffoldMessenger.of(context).showSnackBar(
  //     const SnackBar(content: Text('Print is supported on web in this demo.')),
  //   );
  // }

  // Placeholder download that creates a simple text blob for web.
  // In real app, generate PDF bytes and create downloadable blob.
  // void _handleDownloadWebPdf() {
  //   if (!kIsWeb) return;
  //   final bytes = Uri.encodeComponent('Invoice ${customerData.customerName} - $billId');
  //   final anchor = html.AnchorElement(href: 'data:application/octet-stream;charset=utf-8,$bytes')
  //     ..setAttribute('download', 'invoice_${billId}.txt')
  //     ..click();
  // }

  @override
  Widget build(BuildContext context) {
    // constrain width on larger screens for a paper-like look
    const double maxContentWidth = 900;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: maxContentWidth),
              child: Card(
                elevation: 6,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
                  child: Column(
                    children: [
                      // Header with title and action buttons
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Text(
                              "Delivery Note",
                              style: GoogleFonts.inter(
                                fontSize: 18,
                                color: Colors.black,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),

                          // Action buttons (Print / Download)
                          Row(
                            children: [
                              ElevatedButton.icon(
                                onPressed: () {},
                                icon: const Icon(Icons.print, size: 16),
                                label: const Text('Print'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.blue,
                                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                                  textStyle: const TextStyle(fontFamily: 'Poppins'),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                ),
                              ),
                              const SizedBox(width: 10),
                              ElevatedButton.icon(
                                onPressed : () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text('Download PDF not implemented for this platform in demo.')),
                                  );
                                },
                                icon: const Icon(Icons.download, size: 16),
                                label: const Text('Download'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.blue,
                                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                                  textStyle: const TextStyle(fontFamily: 'Poppins'),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                ),
                              ),
                              const SizedBox(width: 6),
                              // Small logo on right
                              ClipRRect(
                                borderRadius: BorderRadius.circular(6),
                                child: Image.asset(
                                  "assets/images/Logo.png",
                                  height: 36,
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),

                      sizedBoxHT8,
                      Divider(color: grey9B9B.withOpacity(0.5)),
                      sizedBoxHT8,

                      // Bill to and invoice details
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Bill to (left)
                          Expanded(
                            flex: 3,
                            child: Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(6),
                                border: Border.all(color: grey9B9B.withOpacity(0.3)),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Bill to:", style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600)),
                                  sizedBoxHT5,
                                  Text(customerData.customerName, style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w500)),
                                  const SizedBox(height: 4),
                                  Text("${customerData.buildingName}, ${customerData.buildingNumber}", style: GoogleFonts.inter(fontSize: 10)),
                                  Text("TEL: ${customerData.customerPhone}", style: GoogleFonts.inter(fontSize: 10)),
                                  Text("${customerData.region}, ${customerData.route}", style: GoogleFonts.inter(fontSize: 10)),
                                  Text("${customerData.location}, ${customerData.mainRoad}", style: GoogleFonts.inter(fontSize: 10)),
                                  Text("TRN : ${customerData.trnNumber}", style: GoogleFonts.inter(fontSize: 10)),
                                ],
                              ),
                            ),
                          ),

                          const SizedBox(width: 12),

                          // Invoice info (right)
                          Expanded(
                            flex: 2,
                            child: Column(
                              children: [
                                _infoBox(
                                  titleLeft: "Date",
                                  titleRight: "Invoice Number",
                                  valueLeft: outputDateFormat.format(DateTime.now()),
                                  valueRight: '${customerData.route}_$billId',
                                ),
                                const SizedBox(height: 8),
                                _infoBox(
                                  titleLeft: "P.O.Number",
                                  titleRight: "Terms",
                                  valueLeft: "customerData.poNumber "?? '—', // use field if available
                                  valueRight: "Credit",
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),

                      sizedBoxHT12,

                      // Invoice table using summaryData
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(color: grey.shade300),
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
                              _totalRow("Subtotal", _calculateSubtotal().toStringAsFixed(2)),
                              const SizedBox(height: 6),
                              _totalRow("Lost Amount", _calculateTotalLostAmount().toStringAsFixed(2)),
                              const SizedBox(height: 8),
                              Divider(color: grey9B9B.withOpacity(0.4)),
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
                        child: Text("Thank you", style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600)),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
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
                Expanded(child: Text(titleLeft, style: GoogleFonts.inter(
                    fontSize: 9, fontWeight: FontWeight.w600))),
                Expanded(child: Text(titleRight, textAlign: TextAlign.right,
                    style: GoogleFonts.inter(
                        fontSize: 9, fontWeight: FontWeight.w600))),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
            child: Row(
              children: [
                Expanded(child: Text(
                    valueLeft, style: GoogleFonts.inter(fontSize: 9))),
                Expanded(child: Text(valueRight, textAlign: TextAlign.right,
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
        child: Text("No invoice data available",
            style: GoogleFonts.inter(fontSize: 12)),
      );
    }

    List<SalesTableItem> tableItems = [];
    int serial = 1;

    for (var data in summaryData) {
      // 1️⃣ Add Water
      tableItems.add(
        SalesTableItem(
          slNo: "$serial",
          itemName: "Water",
          saleType: data.agreementType,
          price: data.customerPrice,
          quantity: data.filledfivegallonbottle,
          amount: data.totalBillAmount,
        ),
      );

      if (data.products != null && data.products.isNotEmpty) {
        data.products.forEach((key, val) {
          try {
            // Initialize defaults
            String name = '';
            double price = 0;
            int qty = 1;

            // 🔹 Case 1: If Firestore gave plain Map (most likely case)
            if (val is Map<String, dynamic>) {
              name = val['NAME']?.toString() ?? val['name']?.toString() ?? '';
              price = (val['PRICE'] ?? val['price'] ?? 0).toDouble();
              qty = (val['QUANTITY'] ?? val['quantity'] ?? 1).toInt();
            }

            // 🔹 Case 2: If it's already a ProductsModel instance
            else if (val is ProductsModel) {
              name = val.productName;
              price = val.price;
              qty = val.quantity;
            }

            // 🔹 Case 3: Handle any unexpected type gracefully
            else {
              try {
                final map = val.toMap(); // if your model has toJson()
                name = map['NAME']?.toString() ?? map['name']?.toString() ?? '';
                price = (map['PRICE'] ?? map['price'] ?? 0).toDouble();
                qty = (map['QUANTITY'] ?? map['quantity'] ?? 1).toInt();
              } catch (_) {
                name = '';
                price = 0;
                qty = 1;
              }
            }

            // Compute total
            final amount = qty * price;

            // Add to table
            tableItems.add(SalesTableItem(
              slNo: "",
              itemName: name,
              saleType: 'Product',
              price: price,
              quantity: qty,
              amount: amount,
            ));

          } catch (e) {
            debugPrint('Error processing product: $e');
          }
        });
      }


      // 2️⃣ Add Products
      // if (data.products != null && data.products.isNotEmpty) {
      //   data.products.forEach((key, val) {
      //     // if your val is a Map
      //     final name = val is Map ? val['NAME'] ?? '' : val.name ?? '';
      //     final qty = val is Map ? (val['QUANTITY'] ?? 1) : (val.ticketCount ?? 1);
      //     final price = val is Map ? (val['PRICE'] ?? 0).toDouble() : (val.price ?? 0).toDouble();
      //     final amount = qty * price;
      //
      //     tableItems.add(SalesTableItem(
      //       slNo: "$serial",
      //       itemName: name.toString(),
      //       saleType: 'Product',
      //       price: price,
      //       quantity: qty,
      //       amount: amount,
      //     ));
      //   });
      // }

      // 3️⃣ Add Coupons
      if (data.couponDataList != null && data.couponDataList.isNotEmpty) {
        data.couponDataList.forEach((key, val) {
          try {
            String name = '';
            double price = 0;
            int qty = 1;

            // 🔹 Case 1: Firestore gave plain Map
            if (val is Map<String, dynamic>) {

              name = val['NAME']?.toString() ?? key.toString();
              price = (val['PRICE'] ?? 0).toInt();
              qty = (val['QUANTITY'] ?? 1).toInt();
              print(name);
              print("ddddddddddddddddddd");
            }

            // 🔹 Case 2: CouponModel instance
            else {
              try {
                name = (val.name ?? key).toString();
                price = (val.price ?? 0).toDouble();
                qty = (val.QUANTITY ?? 1).toInt();
              } catch (_) {
                name = key.toString();
                price = 0;
                qty = 1;
              }
              print(name);
              print("sssssssssssssss");
            }
            print(name);
            print("rrrrrrrrrrrrrr");
            // 🔹 Compute total
            double amount = qty * price;

            // 🔹 Add table entry
            tableItems.add(SalesTableItem(
              slNo: "",
              itemName: name,
              saleType: 'Coupon',
              price: price,
              quantity: qty,
              amount: amount,
            ));
          } catch (e) {
            debugPrint('❌ Error processing coupon: $e');
          }
        });
      }


      serial++;
    }

    // ✅ Build one combined table for all rows
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minWidth: 700),
        child: DataTable(
          columnSpacing: 12,
          horizontalMargin: 6,
          dataRowMinHeight: 28,
          headingRowColor:
          MaterialStateColor.resolveWith((_) => Colors.grey.shade100),
          columns: [
            DataColumn(
                label: Text("Sl No",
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
            double vatPercentage = 5.0;

            // VAT calculation based on tax category
            double unitPrice;
            if (customerData.customerTaxCategory == "INCLUDING") {
              unitPrice = rate / 1.05; // Extract base
            } else {
              unitPrice = rate;
            }

            double grossAmt = qty * unitPrice;
            double vatAmt = grossAmt * (vatPercentage / 100);
            double netAmt = grossAmt + vatAmt;

            return DataRow(cells: [
              DataCell(Text(it.slNo, style: GoogleFonts.inter(fontSize: 11))),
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

  double _calculateTotalLostAmount() {
    double lost = 0.0;
    for (var s in summaryData) {
      lost += s.totalLostAmount;
    }
    return lost;
  }

  double _calculateGrandTotal() {
    return _calculateSubtotal() + _calculateTotalLostAmount();
  }

  // small widget for displaying totals
  Widget _totalRow(String label, String value, {bool isBold = false}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(label, style: GoogleFonts.inter(fontSize: 11, fontWeight: isBold ? FontWeight.w700 : FontWeight.w500)),
        const SizedBox(width: 12),
        Text(value, style: GoogleFonts.inter(fontSize: 12, fontWeight: isBold ? FontWeight.w800 : FontWeight.w600)),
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

  SalesTableItem({
    required this.slNo,
    required this.itemName,
    required this.saleType,
    required this.price,
    required this.quantity,
    required this.amount,
  });
}