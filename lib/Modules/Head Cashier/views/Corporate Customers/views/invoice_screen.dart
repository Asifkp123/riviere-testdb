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
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Image.asset(
                                "assets/images/agitha.png",
                                width: 140,
                                height: 50,
                                fit: BoxFit.contain,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "RIVIERE MINERAL WATER DESALINATION",
                                      style: GoogleFonts.inter(
                                        fontSize: 10,
                                        color: Colors.black,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                    Text(
                                      "AND FILLING FACTORY - L.L.C - S.P.C",
                                      style: GoogleFonts.inter(
                                        fontSize: 10,
                                        color: Colors.black,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      "Plot No 504, ICAD 1, Mussaffah, 9745, Abu Dhabi",
                                      style: GoogleFonts.inter(
                                        fontSize: 9,
                                        color: Colors.black,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                    Text(
                                      "Tel: +9712500280",
                                      style: GoogleFonts.inter(
                                        fontSize: 9,
                                        color: Colors.black,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                    Text(
                                      "email: accounts.riviere@agthia.com",
                                      style: GoogleFonts.inter(
                                        fontSize: 9,
                                        color: Colors.black,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                    Text(
                                      "TRN: 100264623800003",
                                      style: GoogleFonts.inter(
                                        fontSize: 9,
                                        color: Colors.black,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 20),
                        Text(
                          "Tax Invoice",
                          style: GoogleFonts.inter(
                            fontSize: 24,
                            color: Colors.black,
                            fontWeight: FontWeight.w800,
                          ),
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
                          flex: 4,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: double.infinity,
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                    color: grey9B9B.withOpacity(0.3),
                                    width: 1,
                                  ),
                                ),
                                child: Text(
                                  "Bill to",
                                  style: GoogleFonts.inter(
                                    fontSize: 12,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 6),
                              Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                    color: grey9B9B.withOpacity(0.3),
                                    width: 1,
                                  ),
                                ),
                                child: Consumer<SalesManProvider>(
                                  builder: (context34, salesmanPro, child) {
                                    return Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          customerData.customerName,
                                          style: GoogleFonts.inter(
                                            fontSize: 13,
                                            color: Colors.black,
                                            fontWeight: FontWeight.w800,
                                          ),
                                        ),
                                        const SizedBox(height: 3),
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
                                          "${customerData.location},Route ${customerData.route}, ${customerData.buildingName},${customerData.buildingNumber},",
                                          style: GoogleFonts.inter(
                                            fontSize: 11,
                                            color: Colors.black,
                                            fontWeight: FontWeight.w400,
                                          ),
                                        ),
                                        if (customerData.trnNumber.isNotEmpty) ...[
                                          const SizedBox(height: 2),
                                          Text(
                                            "TRN : ${customerData.trnNumber}",
                                            style: GoogleFonts.inter(
                                              fontSize: 11,
                                              color: Colors.black,
                                              fontWeight: FontWeight.w400,
                                            ),
                                          ),
                                        ],
                                      ],
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(width: 10),

                        Expanded(
                          flex: 2,
                          child: Column(
                            children: [
                              Container(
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
                                      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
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
                              SizedBox(height: 16,),
                              Container(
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
                                              "P.O Number",
                                              style: GoogleFonts.inter(
                                                fontSize: 10,
                                                color: Colors.black,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            child: Text(
                                              "Term",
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

                                    Container(
                                      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
                                      child: Row(
                                        children: [
                                          Expanded(
                                            child: Text(
                                              '${customerData.poNumber}',
                                              style: GoogleFonts.inter(
                                                fontSize: 10,
                                                color: Colors.black,
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            child: Text(
                                              "Credit",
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
                            ],
                          ),
                        ),
                      ],
                    ),

                    sizedBoxHT10,

                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(1),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border:Border.all(color: grey.shade300)
                      ),
                      child: _buildInvoiceTable(context),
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

    // 1. BUILD THE TABLE ITEMS FIRST
    List<SalesTableItem> tableItems = [];
    int serial = 1;

    for (var data in summaryData) {
      if ((data.agreementType == "RETURN"&&data.products == null && data.products.isEmpty&&
          data.filledfivegallonbottle==0&&data.couponDataList.isEmpty) ||( data.agreementType == "LOST"&& data.products.isEmpty&& data.filledfivegallonbottle==0&&data.couponDataList.isEmpty)) continue;

      bool firstItemInDocument = true;
      if (data.filledfivegallonbottle != 0) {
        tableItems.add(
          SalesTableItem(
            slNo: firstItemInDocument ? "$serial" : '',
            itemName: "Water",
            saleType: data.agreementType,
            price: data.customerPrice,
            quantity: data.filledfivegallonbottle,
            amount: data.totalBillAmount,
            deliveryDate: data.addedDate,
          ),
        );
        firstItemInDocument = false;
      }

      // Products
      if (data.products != null && data.products.isNotEmpty) {
        data.products.forEach((key, val) {
          try {
            String name = '';
            double price = 0;
            int qty = 0;
            int focQty = 0;
            String plan = '';

            if (val is Map<String, dynamic>) {
              name = val['NAME']?.toString() ?? val['name']?.toString() ?? '';
              plan = val['PLAN']?.toString() ?? val['plans']?.toString() ?? '';
              price = (val['PRICE'] ?? val['price'] ?? 0).toDouble();
              qty = (val['QUANTITY'] ?? val['quantity'] ?? 0).toInt();
              focQty = (val['FOC_QUANTITY'] ?? val['foc_quantity'] ?? 0).toInt();
            } else if (val is ProductsModel) {
              name = val.productName;
              price = val.price;
              qty = val.quantity;
              plan = val.plans;
              focQty = val.focCount ?? 0; // Ensure your model has this field
            } else {
              try {
                final map = val.toMap();
                name = map['NAME']?.toString() ?? map['name']?.toString() ?? '';
                price = (map['PRICE'] ?? map['price'] ?? 0).toDouble();
                qty = (map['QUANTITY'] ?? map['quantity'] ?? 0).toInt();
                focQty = (map['FOC_QUANTITY'] ?? map['foc_quantity'] ?? 0).toInt();
                plan = map['PLAN']?.toString() ?? map['plans']?.toString() ?? '';
              } catch (_) {
                name = '';
                price = 0;
                qty = 0;
                focQty = 0;
                plan = '';
              }
            }

            // 1. ADD PAID PRODUCT ROW
            if (qty > 0) {
              final amount = qty * price;
              tableItems.add(
                SalesTableItem(
                  slNo: firstItemInDocument ? "$serial" : "",
                  itemName: name,
                  saleType: 'Product',
                  price: (data.agreementType != "LOST" && plan == "Facility") ? 0.0 : price,
                  quantity: qty,
                  amount: (data.agreementType != "LOST" && plan == "Facility") ? 0.0 : amount,
                  deliveryDate: data.addedDate,
                ),
              );
              if (firstItemInDocument) firstItemInDocument = false;
            }

            // 2. ADD FOC PRODUCT ROW (Separately)
            if (focQty > 0) {
              tableItems.add(
                SalesTableItem(
                  slNo: firstItemInDocument ? "$serial" : "",
                  itemName: "$name (FOC)",
                  saleType: 'FOC',
                  price: 0.0,
                  quantity: focQty,
                  amount: 0.0,
                  deliveryDate: data.addedDate,
                ),
              );
              if (firstItemInDocument) firstItemInDocument = false;
            }
          } catch (e) {
            debugPrint('Error processing product: $e');
          }
        });
      }
// --- REGULAR FOC BOTTLES ---
      if (data.focBottles != null && data.focBottles > 0) {
        tableItems.add(
          SalesTableItem(
            slNo: firstItemInDocument ? "$serial" : '',
            itemName: "Water (FOC)",
            saleType: "FOC",
            price: 0.0,
            quantity: data.focBottles,
            amount: 0.0,
            deliveryDate: data.addedDate,
          ),
        );
        firstItemInDocument = false;
      }

      // --- MARKETING FOC BOTTLES (MFOC) ---
      if (data.mFocBottles != null && data.mFocBottles > 0) {
        tableItems.add(
          SalesTableItem(
            slNo: firstItemInDocument ? "$serial" : '',
            itemName: "Water (M-FOC)",
            saleType: "MFOC",
            price: 0.0,
            quantity: data.mFocBottles,
            amount: 0.0,
            deliveryDate: data.addedDate,
          ),
        );
        firstItemInDocument = false;
      }
      // Coupons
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
                slNo: firstItemInDocument ? "$serial" : "",
                itemName: name,
                saleType: 'Coupon',
                price: price,
                quantity: qty,
                amount: amount,
                deliveryDate: data.addedDate,
              ),
            );
          } catch (e) {
            debugPrint('Error processing coupon $key: $e');
          }
        });
      }

      serial++;
    }

    double subtotal = 0.0;
    double totalVat = 0.0;

    for (var it in tableItems) {
      double qty = it.quantity.toDouble();
      double rate = it.price;

      double unitPrice = customerData.customerTaxCategory == "INCLUDING"
          ? (it.saleType == "Five Gallon - Deposit" ? rate : rate / 1.05)
          : rate;

      double grossAmt = qty * unitPrice;
      double vatAmt = grossAmt * 0.05; // 5% VAT
      subtotal += grossAmt;
      totalVat += vatAmt;
    }
    double grandTotal = subtotal + totalVat;
    List<DataRow> rows = tableItems.map((it) {
      double qty = it.quantity.toDouble();
      double rate = it.price;
      double vatPercentage = it.saleType == "Five Gallon - Deposit" ? 0.0 : 5.0;

      double unitPrice = customerData.customerTaxCategory == "INCLUDING"
          ? (it.saleType == "Five Gallon - Deposit" ? rate : rate / 1.05)
          : rate;

      double grossAmt = qty * unitPrice;
      double vatAmt = grossAmt * (vatPercentage / 100);
      double netAmt = grossAmt + vatAmt;

      return DataRow(cells: [
        DataCell(Text(it.slNo, style: GoogleFonts.inter(fontSize: 11))),
        DataCell(Text(DateFormat("dd/MM/yyyy").format(it.deliveryDate),
            style: GoogleFonts.inter(fontSize: 11))),
        DataCell(Text('${it.itemName} ',
            style: GoogleFonts.inter(fontSize: 11))),
        DataCell(Text('${it.quantity}', style: GoogleFonts.inter(fontSize: 11))),
        DataCell(Text(rate.toStringAsFixed(2), style: GoogleFonts.inter(fontSize: 11))),
        DataCell(Text(grossAmt.toStringAsFixed(2), style: GoogleFonts.inter(fontSize: 11))),
        DataCell(Text('${vatPercentage.toStringAsFixed(1)}%',
            style: GoogleFonts.inter(fontSize: 11))),
        DataCell(Text(vatAmt.toStringAsFixed(2), style: GoogleFonts.inter(fontSize: 11))),
        DataCell(Text(netAmt.toStringAsFixed(2), style: GoogleFonts.inter(fontSize: 11))),
      ]);
    }).toList();
    rows.add(
      DataRow(
        cells: [
          const DataCell(SizedBox()),

           DataCell(Text('Subtotal', style: GoogleFonts.inter(fontWeight: FontWeight.w600))),
          const DataCell(SizedBox()),
          const DataCell(SizedBox()),
          const DataCell(SizedBox()),
          DataCell(Text(subtotal.toStringAsFixed(2),
              style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600))),
          const DataCell(SizedBox()),
          DataCell(Text(totalVat.toStringAsFixed(2),
              style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600))),
          DataCell(Text(grandTotal.toStringAsFixed(2),
              style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600))),
        ],
      ),
    );

    // TOTAL ROW
    rows.add(
      DataRow(
        cells: [
          const DataCell(SizedBox()),

           DataCell(Text('Total', style: GoogleFonts.inter(fontWeight: FontWeight.w800))),
          const DataCell(SizedBox()),
          const DataCell(SizedBox()),
          const DataCell(SizedBox()),
          const DataCell(SizedBox()),
          const DataCell(SizedBox()),
          const DataCell(SizedBox()),
          DataCell(
            Text('${grandTotal.toStringAsFixed(2)}AED',
                style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w800)),
          ),
        ],
      ),
    );

    // 4. RETURN DATATABLE
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minWidth: 880),
        child: DataTable(
          columnSpacing: 20,
          horizontalMargin: 3,
          dataRowMinHeight: 20,
          dataRowMaxHeight: 30,
          headingRowColor: MaterialStateColor.resolveWith((states) => whiteFFFF),
          dividerThickness: 1.01,
          showBottomBorder: true,
          headingRowHeight: 30,
          columns: [
            DataColumn(label: Text("Sl No", style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600))),
            DataColumn(label: Text("D.O Date", style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600))),
            DataColumn(label: Text("Description", style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600))),
            DataColumn(label: Text("Quantity", style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600))),
            DataColumn(label: Text("Unit Price", style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600))),
            DataColumn(label: Text("Gross Amt.", style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600))),
            DataColumn(label: Text("VAT", style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600))),
            DataColumn(label: Text("VAT Amt.", style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600))),
            DataColumn(label: Text("Net Amount", style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600))),
          ],
          rows: rows,
        ),
      ),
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
