import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/HeadCashierMainProvider.dart';

import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Constants/my_functions.dart';

class TableDataForCorporateCustomerForHeadCashier extends StatelessWidget {
  const TableDataForCorporateCustomerForHeadCashier({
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
                return cashierPro.customersByPaymentTypeList.isNotEmpty?ListView.separated(
                  itemCount: cashierPro.customersByPaymentTypeList.length,
                  separatorBuilder: (_, __) => Divider(color: greyDADA, height: 1),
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
      'Mobile number',
      'Customer Id',
      'Product',
      'Qty',
      'Price',
      'Amount',
      'Time'
    ];

    final flexMap = {
      'SL No.': 0.6,
      'Customer Name': 1.8,
      'Mobile number': 1.3,
      'Customer Id': 1.3,
      'Product': 2.8, // 🔹 more space for Product
      'Qty': 0.7,
      'Price': 0.9,
      'Amount': 1.0,
      'Time': 1.0,
    };

    return Container(
      color: blueF3FF,
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
      child: Row(
        children: headers.map((header) {
          final isLeftAligned =
              header == 'Customer Name' || header == 'Product';
          return Expanded(
            flex: (flexMap[header]! * 10).toInt(),
            child: Align(
              alignment:
              isLeftAligned ? Alignment.centerLeft : Alignment.center,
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
          );
        }).toList(),
      ),
    );
  }

  Widget _buildPaymentRow(Map<String, dynamic> row, int index) {
    final List products = row['products'] ?? [];

    final flexMap = {
      'SL No.': 6,
      'Customer Name': 18,
      'Mobile number': 13,
      'Customer Id': 15,
      'Product': 28, // 🔹 increased from 22 → 28
      'Qty': 7,
      'Price': 9,
      'Amount': 10,
      'Time': 10,
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        /// 🔹 Main Customer Row
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
          child: Row(
            children: [
              Expanded(
                flex: flexMap['SL No.']!,
                child: Text(
                  '${index + 1}',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                  ),
                ),
              ),
              Expanded(
                flex: flexMap['Customer Name']!,
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    row['customer name'] ?? '',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Colors.black,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
              Expanded(
                flex: flexMap['Mobile number']!,
                child: Align(
                  alignment: Alignment.center,
                  child: Text(
                    row['customer phone'] ?? '',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Colors.black,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
              Expanded(
                flex: flexMap['Customer Id']!,
                child: Align(
                  alignment: Alignment.center,
                  child: Text(
                    row['customer id'] ?? '',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Colors.black,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),

              // Empty product placeholder for the main row
              const Expanded(flex: 0, child: SizedBox()),

              Expanded(flex: flexMap['Product']!, child: const SizedBox()),
              Expanded(flex: flexMap['Qty']!, child: const SizedBox()),
              Expanded(flex: flexMap['Price']!, child: const SizedBox()),

              Expanded(
                flex: flexMap['Amount']!,
                child: Align(
                  alignment: Alignment.center,
                  child: Text(
                    '${row['totalAmount'].toStringAsFixed(2)} AED',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
              Expanded(
                flex: flexMap['Time']!,
                child: Align(
                  alignment: Alignment.center,
                  child: Text(
                    outputTimeFormat.format(row['time']),
                    textAlign: TextAlign.right,
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),

        /// 🔹 Product Sub-Rows
        if (products.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(left: 4, right: 4, bottom: 6),
            child: Column(
              children: products.map<Widget>((prod) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Row(
                    children: [
                      Expanded(flex: flexMap['SL No.']!, child: const SizedBox()),
                      Expanded(flex: flexMap['Customer Name']!, child: const SizedBox()),
                      Expanded(flex: flexMap['Mobile number']!, child: const SizedBox()),
                      Expanded(flex: flexMap['Customer Id']!, child: const SizedBox()),

                      Expanded(
                        flex: flexMap['Product']!,
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            prod['productName'] ?? '-',
                            style: GoogleFonts.poppins(
                              fontSize: 13,
                              color: Colors.black87,
                            ),
                            softWrap: true,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                      Expanded(
                        flex: flexMap['Qty']!,
                        child: Align(
                          alignment: Alignment.center,
                          child: Text(
                            '${prod['qty'] ?? 0}',
                            style: GoogleFonts.poppins(
                              fontSize: 13,
                              color: Colors.black87,
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        flex: flexMap['Price']!,
                        child: Align(
                          alignment: Alignment.center,
                          child: Text(
                            '${(prod['price'] ?? 0).toStringAsFixed(2)} AED',
                            style: GoogleFonts.poppins(
                              fontSize: 13,
                              color: Colors.black87,
                            ),
                          ),
                        ),
                      ),
                      Expanded(flex: flexMap['Amount']!, child: const SizedBox()),
                      Expanded(flex: flexMap['Time']!, child: const SizedBox()),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),

        Divider(color: greyDADA, height: 1),
      ],
    );
  }


}
