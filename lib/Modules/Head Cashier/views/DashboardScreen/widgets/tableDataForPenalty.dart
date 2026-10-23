import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/HeadCashierMainProvider.dart';

import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Constants/my_functions.dart';

class TableDataForPenaltyForHeadCashier extends StatelessWidget {
  const TableDataForPenaltyForHeadCashier({
    super.key,
  });


  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: _buildMainTableSection(context),
    );
  }

  Widget _buildMainTableSection(BuildContext context) {
    return Column(
      children: [
        _buildTableHeader(),
        Expanded(
          child: Consumer<HeadCashierMainProvider>(
              builder: (context34,cashierPro,child) {
                return  cashierPro.customersByPaymentTypeList.isNotEmpty? ListView.separated(
                  itemCount: cashierPro.customersByPaymentTypeList.length,
                  separatorBuilder: (_, __) =>  Divider(color: greyDADA, height: 1),
                  itemBuilder: (context, index) => _buildPaymentRow(cashierPro.customersByPaymentTypeList[index],index),
                ):Center(child: Text("No data found"));
              }
          ),
        ),
      ],
    );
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
      color: blueF3FF,
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
      child: Row(
        children: headers.map((header) {
          final isLeftAligned = header == 'Customer Name' || header == 'Product';
          return Expanded(
            flex: (flexMap[header]! * 10).toInt(),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6.0),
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
        border: Border(bottom: BorderSide(color: Color(0xFFE0E0E0))),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start, // ⬅ top align
          children: [
            _buildCell('${index + 1}', flexMap['SL No.']!),
            _buildCell(row['customer name'] ?? '', flexMap['Customer Name']!,
                alignLeft: true),
            _buildCell(row['route'] ?? '', flexMap['Route']!),
            _buildCell(row['customer phone'] ?? '', flexMap['Mobile number']!),
            _buildCell((row['customer code'] ?? row['CUSTOMER_CODE'] ?? row['customer id'] ?? '').toString(), flexMap['Customer Code']!),

            // 🔹 Product column — show all products stacked vertically (aligned to top)
            Expanded(
              flex: (flexMap['Product']! * 10).toInt(),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start, // ⬅ top align
                  children: products.isNotEmpty
                      ? products.map<Widget>((prod) {
                    return Container(
                      height: 40,
                      padding: const EdgeInsets.only(bottom: 2.0),
                      child: Text(
                        prod['productName'] ?? '-',
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: Colors.black87,
                        ),
                      ),
                    );
                  }).toList()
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
                    ),
                  ],
                ),
              ),
            ),

            // 🔹 Qty column (match product stacking)
            Expanded(
              flex: (flexMap['Qty']! * 10).toInt(),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: products.isNotEmpty
                    ? products.map<Widget>((prod) {
                  return Container(
                    height: 40,
                    padding: const EdgeInsets.only(bottom: 2.0),
                    child: Text(
                      '${prod['qty'] ?? 0}',
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                        color: Colors.black87,
                      ),
                    ),
                  );
                }).toList()
                    : [
                  SizedBox(
                    height: 40,
                    child: Text('0',
                        style: GoogleFonts.poppins(
                            fontSize: 13, color: Colors.black87)),
                  )
                ],
              ),
            ),

            // 🔹 Price column (match product stacking)
            Expanded(
              flex: (flexMap['Price']! * 10).toInt(),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: products.isNotEmpty
                      ? products.map<Widget>((prod) {
                    return Container(
                      height: 40,
                      padding: const EdgeInsets.only(bottom: 2.0),
                      child: Text(
                        '${(prod['price'] ?? 0).toStringAsFixed(2)} AED',
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          fontWeight: FontWeight.w400,
                          color: Colors.black87,
                        ),
                      ),
                    );
                  }).toList()
                      : [
                    SizedBox(
                      height: 40,
                      child: Text('0.00 AED',
                          style: GoogleFonts.poppins(
                              fontSize: 13, color: Colors.black87)),
                    )
                  ],
                ),
              ),
            ),

            // 🔹 Amount column (single-line)
            _buildCell('${(row['totalAmount'] ?? 0).toStringAsFixed(2)} AED',
                flexMap['Amount']!),

            // 🔹 Time column (single-line)
            _buildCell(
              row['time'] != null
                  ? outputTimeFormat.format(
                      row['time'] is DateTime
                          ? row['time']
                          : DateTime.tryParse(row['time'].toString()) ?? DateTime.now(),
                    )
                  : '-',
                flexMap['Time']!),
          ],
        ),
      ),
    );
  }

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
