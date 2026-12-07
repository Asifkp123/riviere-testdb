import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/HeadCashierMainProvider.dart';

import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Constants/my_functions.dart';

class TableDataForSalesByCashForHeadCashier extends StatelessWidget {
  const TableDataForSalesByCashForHeadCashier({
    super.key,
  });


  @override
  Widget build(BuildContext context) {
    print("sfsdfasdfsadfsadfasdfsdafasdfsdf");
    return SafeArea(
      child: _buildMainTableSection(context),
    );
  }

  Widget _buildMainTableSection(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 20,),
        _buildTableHeader(),
        Expanded(
          child: Consumer<HeadCashierMainProvider>(
              builder: (context34,cashierPro,child) {
                final mergedList = _mergeDuplicateCancelLostRows(
                    cashierPro.customersByPaymentTypeList);
                return mergedList.isNotEmpty?ListView.separated(
                  itemCount: mergedList.length,
                  separatorBuilder: (_, __) => Divider(color: greyDADA, height: 1),
                  itemBuilder: (context, index) => _buildPaymentRow(mergedList[index],index),
                ):Center(child: Text("No data found"));
              }
          ),
        ),
      ],
    );
  }

  List<Map<String, dynamic>> _mergeDuplicateCancelLostRows(
      List<Map<String, dynamic>> list) {
    final List<Map<String, dynamic>> mergedList = [];
    final Map<String, int> anyRowIndexById = {};
    final Map<String, int> serviceRowIndexById = {};

    double toDouble(dynamic val) {
      if (val is num) return val.toDouble();
      return double.tryParse(val?.toString() ?? '') ?? 0.0;
    }

    String resolveCustKey(Map<String, dynamic> item) {
      String custId = (item['customer id'] ?? '').toString().trim();
      if (custId.isEmpty) {
        custId = (item['customer code'] ?? item['CUSTOMER_CODE'] ?? '')
            .toString()
            .trim();
      }
      if (custId.isEmpty) {
        final name = (item['customer name'] ?? '').toString().trim();
        final phone = (item['customer phone'] ?? '').toString().trim();
        if (name.isNotEmpty || phone.isNotEmpty) {
          custId = '${name}_$phone';
        }
      }
      return custId;
    }

    void mergeInto(int targetIdx, Map<String, dynamic> source) {
      final Map<String, dynamic> existing =
          Map<String, dynamic>.from(mergedList[targetIdx]);
      final List<Map<String, dynamic>> existingProducts =
          List<Map<String, dynamic>>.from(existing['products'] ?? []);
      final List<Map<String, dynamic>> newProducts =
          List<Map<String, dynamic>>.from(source['products'] ?? []);

      for (final np in newProducts) {
        final bool alreadyExists = existingProducts.any((ep) =>
            (ep['productName'] ?? '') == (np['productName'] ?? '') &&
            toDouble(ep['price']) == toDouble(np['price']) &&
            toDouble(ep['qty']) == toDouble(np['qty']));
        if (!alreadyExists) {
          existingProducts.add(np);
        }
      }

      existing['products'] = existingProducts;
      final double oldAmt = toDouble(existing['totalAmount']);
      final double newAmt = toDouble(source['totalAmount']);
      if (newAmt > oldAmt) {
        existing['totalAmount'] = newAmt;
      }
      if ((existing['billId'] ?? '').toString().trim().isEmpty &&
          (source['billId'] ?? '').toString().trim().isNotEmpty) {
        existing['billId'] = source['billId'];
      }
      mergedList[targetIdx] = existing;
    }

    for (final item in list) {
      final String billId = (item['billId'] ?? '').toString().trim();
      final List products =
          (item['products'] is List) ? item['products'] : const [];
      final bool hasCancelOrLostProduct = products.any((p) {
        if (p is! Map) return false;
        final ag = (p['agreementType'] ?? p['AGREEMENT_TYPE'] ?? '')
            .toString()
            .trim()
            .toUpperCase();
        final name =
            (p['productName'] ?? p['NAME'] ?? '').toString().toLowerCase();
        return ag == 'CANCEL' ||
            ag == 'LOST' ||
            name.contains('(cancel)') ||
            name.contains('(lost)');
      });
      final bool isServiceRow = hasCancelOrLostProduct;
      final String custId = resolveCustKey(item);

      if (custId.isEmpty) {
        mergedList.add(item);
        continue;
      }

      if (!isServiceRow) {
        if (serviceRowIndexById.containsKey(custId)) {
          mergeInto(serviceRowIndexById[custId]!, item);
          serviceRowIndexById.remove(custId);
        } else {
          anyRowIndexById[custId] = mergedList.length;
          mergedList.add(Map<String, dynamic>.from(item));
        }
        continue;
      }

      if (anyRowIndexById.containsKey(custId)) {
        mergeInto(anyRowIndexById[custId]!, item);
      } else {
        final int idx = mergedList.length;
        anyRowIndexById[custId] = idx;
        serviceRowIndexById[custId] = idx;
        mergedList.add(Map<String, dynamic>.from(item));
      }
    }
    return mergedList;
  }

  Widget _buildTableHeader() {
    const headers = [
      'SL No.',
      'Customer Name',
      'Route',
      'Mobile number',
      'Customer Code',
      'Product',
      'Qty',
      'Price',
      'Amount',
      'Time'
    ];

    // 🔹 Balanced column width ratios (same principle as before)
    final flexMap = {
      'SL No.': 0.7,
      'Customer Name': 2.0,
      'Route': 1.3,
      'Mobile number': 1.5,
      'Customer Code': 1.4,
      'Product': 1.8,
      'Qty': 0.5,
      'Price': 1.7,
      'Amount': 1.2,
      'Time': 1.2,
    };

    return Container(
      width: double.infinity,
      color: blueF3FF,
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
      child: Row(
        children: headers.map((header) {
          final isLeftAligned = header == 'Customer Name' || header == 'Product';
          return Expanded(
            flex: (flexMap[header]! * 10).toInt(),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6.0), // space between columns
              child: Align(
                alignment: isLeftAligned ? Alignment.centerLeft : Alignment.center,
                child: Text(
                  header,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.poppins(
                    textStyle: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: black1111,
                    ),
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildPaymentRow(Map<String, dynamic> row, int index) {
    final List products = row['products'] ?? [];

    final flexMap = {
      'SL No.': 0.7,
      'Customer Name': 2.0,
      'Route': 1.3,
      'Mobile number': 1.5,
      'Customer Code': 1.4,
      'Product': 1.8,
      'Qty': 0.5,
      'Price': 1.7,
      'Amount': 1.2,
      'Time': 1.2,
    };

    return Container(
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFFE0E0E0), width: 1)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildCell('${index + 1}', flexMap['SL No.']!),
            _buildCell(row['customer name'] ?? '', flexMap['Customer Name']!,
                alignLeft: true),
            _buildCell(row['route'] ?? '', flexMap['Route']!),
            _buildCell(row['customer phone'] ?? '', flexMap['Mobile number']!),
            _buildCell((row['customer code'] ?? row['CUSTOMER_CODE'] ?? row['customer id'] ?? '').toString(), flexMap['Customer Code']!),

            // -----------------------------------------
            // PRODUCT COLUMN
            // -----------------------------------------
            Expanded(
              flex: (flexMap['Product']! * 10).toInt(),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: products.isNotEmpty
                      ? [
                    for (int i = 0; i < products.length; i++) ...[
                      SizedBox(
                        height: 40,
                        child: Text(
                          products[i]['productName'] ?? '-',
                          style: GoogleFonts.poppins(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                      if (i < products.length - 1)
                        SizedBox(height: 6), // SPACE BETWEEN ITEMS
                    ]
                  ]
                      : [
                    SizedBox(
                      height: 40,
                      child: Text(
                        '-',
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          color: Colors.black54,
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),

            // -----------------------------------------
            // QTY COLUMN
            // -----------------------------------------
            Expanded(
              flex: (flexMap['Qty']! * 10).toInt(),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: products.isNotEmpty
                      ? [
                    for (int i = 0; i < products.length; i++) ...[
                      SizedBox(
                        height: 40,
                        child: Text(
                          '${products[i]['qty'] ?? 0}',
                          style: GoogleFonts.poppins(
                            fontSize: 13,
                            fontWeight: FontWeight.w400,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                      if (i < products.length - 1)
                        SizedBox(height: 6), // SPACE BETWEEN ITEMS
                    ]
                  ]
                      : [
                    SizedBox(
                      height: 40,
                      child: Text(
                        '0',
                        style: GoogleFonts.poppins(fontSize: 13),
                      ),
                    )
                  ],
                ),
              ),
            ),

            // -----------------------------------------
            // PRICE COLUMN
            // -----------------------------------------
            Expanded(
              flex: (flexMap['Price']! * 10).toInt(),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: products.isNotEmpty
                      ? [
                    for (int i = 0; i < products.length; i++) ...[
                      SizedBox(
                        height: 40,
                        child: Text(
                          '${(products[i]['price'] ?? 0).toStringAsFixed(2)} AED',
                          style: GoogleFonts.poppins(
                            fontSize: 13,
                            fontWeight: FontWeight.w400,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                      if (i < products.length - 1)
                        SizedBox(height: 6), // SPACE BETWEEN ITEMS
                    ]
                  ]
                      : [
                    SizedBox(
                      height: 40,
                      child: Text(
                        '0.00 AED',
                        style: GoogleFonts.poppins(fontSize: 13),
                      ),
                    )
                  ],
                ),
              ),
            ),

            // -----------------------------------------
            // AMOUNT COLUMN
            // -----------------------------------------
            _buildCell(
              '${(row['totalAmount'] ?? 0).toStringAsFixed(2)} AED',
              flexMap['Amount']!,
            ),

            // -----------------------------------------
            // TIME COLUMN
            // -----------------------------------------
            _buildCell(
              row['time'] != null
                  ? outputTimeFormat.format(
                      row['time'] is DateTime
                          ? row['time']
                          : DateTime.tryParse(row['time'].toString()) ?? DateTime.now(),
                    )
                  : '-',
              flexMap['Time']!,
            ),
          ],
        ),
      ),
    );
  }


// 🔹 Common cell builder with padding & alignment
  Widget _buildCell(String text, double flex,
      {bool alignLeft = false, double fontSize = 13}) {
    return Expanded(
      flex: (flex * 10).toInt(),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6.0),
        child: Align(
          alignment: alignLeft ? Alignment.centerLeft : Alignment.center,
          child: Text(
            text,
            overflow: TextOverflow.ellipsis,
            maxLines: 2,
            style: GoogleFonts.poppins(
              textStyle: TextStyle(
                fontSize: fontSize,
                fontWeight: FontWeight.w500,
                color: Colors.black,
              ),
            ),
          ),
        ),
      ),
    );
  }



}
