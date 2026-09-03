import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../controllers/saleReportScreenController.dart';

class CashProductsTableScreen extends StatelessWidget {
  const CashProductsTableScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        fontSize: 16,
        fontWeight: wt600,
        title: 'Products',
        onBackPressed: () {
          Navigator.pop(context);
        },
        height: height / 12.7,
      ),
      body: Consumer<SaleReportScreenProvider>(
        builder: (context, provider, _) {
          if (provider.aggregatedProductsList.isEmpty) {
            return const Center(child: Text('No products found.'));
          }

          return Column(
            children: [
              _buildTableHeader(),
              const Divider(color: greyDADA, height: 1),
              Expanded(
                child: ListView.separated(
                  itemCount: provider.aggregatedProductsList.length,
                  separatorBuilder: (_, __) =>
                  const Divider(color: greyDADA, height: 1),
                  itemBuilder: (context, index) =>
                      _buildPaymentRow(
                        context,
                        provider,
                        provider.aggregatedProductsList[index],
                        index,
                      ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildTableHeader() {
    const headers = ['Sl No', 'Product', 'Count', 'Total'];

    return Container(
      color: blueF3FF,
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: headers.map((header) {
          final isProductColumn = header == 'Product';

          return Expanded(
            flex: isProductColumn ? 2 : 1,
            child: Align(
              alignment: isProductColumn
                  ? Alignment.centerLeft
                  : Alignment.center,
              child: Padding(
                padding: isProductColumn
                    ? const EdgeInsets.only(left: 12)
                    : EdgeInsets.zero,
                child: Text(
                  header,
                  style: GoogleFonts.poppins(
                    textStyle: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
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

  String _formatQuantity(dynamic val) {
    if (val == null) return "-";
    if (val is num) {
      return val % 1 == 0 ? val.toInt().toString() : val.toString();
    }
    final parsed = double.tryParse(val.toString());
    if (parsed != null) {
      return parsed % 1 == 0 ? parsed.toInt().toString() : parsed.toString();
    }
    return val.toString();
  }

  Widget _buildPaymentRow(
      BuildContext context,
      SaleReportScreenProvider provider,
      Map<String, dynamic> row,
      int index,
      ) {
    final isTotal = row["name"] == "Total";
    final isFOC = row["name"] == "FOC Bottles";
    final isMFOC = row["name"] == "M-FOC Bottles";

    final bool hasDetails = (row['details'] ?? []).isNotEmpty;
    final bool isExpanded = provider.isExpandedReports(index);

    return Column(
      children: [
        InkWell(
          onTap: hasDetails
              ? () => provider.toggleExpandedReports(index)
              : null,
          child: Container(
            padding:
            const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
            child: Row(
              children: [
                // SL NO
                Expanded(
                  flex: 1,
                  child: Align(
                    alignment: Alignment.center,
                    child: Text(
                      isTotal
                          ? ''
                          : hasDetails
                          ? '${index + 1} ${isExpanded ? "▼" : "▶"}'
                          : '${index + 1}',
                      style: GoogleFonts.poppins(
                        textStyle: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                ),

                // PRODUCT
                Expanded(
                  flex: 2,
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      row['name'] ?? '',
                      style: GoogleFonts.poppins(
                        textStyle: TextStyle(
                          fontSize: 12,
                          fontWeight:
                          isTotal ? FontWeight.w600 : FontWeight.w500,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                ),

                // COUNT
                Expanded(
                  flex: 1,
                  child: Align(
                    alignment: Alignment.center,
                    child: Text(
                      _formatQuantity(row['count']),
                      style: GoogleFonts.poppins(
                        textStyle: TextStyle(
                          fontSize: 12,
                          fontWeight:
                          isTotal ? FontWeight.w600 : FontWeight.w500,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                ),

                // TOTAL AMOUNT
                Expanded(
                  flex: 1,
                  child: Align(
                    alignment: Alignment.center,
                    child: Text(
                      isFOC
                          ? 'FOC'
                          : isMFOC
                          ? 'M-FOC'
                          : '${(row['totalAmount'] ?? 0.0).toStringAsFixed(2)} AED',
                      style: GoogleFonts.poppins(
                        textStyle: TextStyle(
                          fontSize: 12,
                          fontWeight:
                          isTotal ? FontWeight.w600 : FontWeight.w500,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        if (isExpanded)
          _buildExpandedDetails(row, isFOC, isMFOC),
      ],
    );
  }
  Widget _buildExpandedDetails(
      Map<String, dynamic> row, bool isFOC, bool isMFOC) {

    List details = (row['details'] ?? []).where((d) {
      final qty = (d['quantity'] ?? d['deposit'] ?? 0);
      final amount = (d['amount'] ?? 0);
      return qty > 0 || amount > 0;
    }).toList();

    return Container(
      width: double.infinity,
      color: const Color(0xfff2f2f2), // light grey like screenshot
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// 🔹 EXPANDED TITLE
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              "EXPANDED DETAILS – ${row['name']}",
              style: GoogleFonts.poppins(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: grey5454,
                letterSpacing: 0.5,
              ),
            ),
          ),

          const SizedBox(height: 14),

          /// 🔹 TABLE HEADER
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: [
                Expanded(
                  flex: 1,
                  child: Text(
                    "Sl No",
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: grey5454,
                    ),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Text(
                    "Qty",
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: grey5454,
                    ),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Text(
                    "Unit Price",
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: grey5454,
                    ),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      "Amount",
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: grey5454,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 8),
          const Divider(color: greyDADA, height: 1),

          /// 🔹 DETAIL ROWS
          ...details.asMap().entries.map((entry) {
            final int i = entry.key + 1;
            final d = entry.value;

            return Padding(
              padding:
              const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              child: Row(
                children: [

                  /// Sl No
                  Expanded(
                    flex: 1,
                    child: Text(
                      "$i",
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                      ),
                    ),
                  ),

                  /// Qty
                  Expanded(
                    flex: 1,
                    child: Text(
                      _formatQuantity(d['quantity'] ?? d['deposit']),
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                      ),
                    ),
                  ),

                  /// Unit Price
                  Expanded(
                    flex: 1,
                    child: Text(
                      isFOC
                          ? "FOC"
                          : isMFOC
                          ? "M-FOC"
                          : "${(d['unitPrice'] ?? 0).toStringAsFixed(2)} AED",
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                      ),
                    ),
                  ),

                  /// Amount (Right aligned like screenshot)
                  Expanded(
                    flex: 1,
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        isFOC
                            ? "FOC"
                            : isMFOC
                            ? "M-FOC"
                            : "${(d['amount'] ?? 0).toStringAsFixed(2)} AED",
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ],
      ),
    );
  }
  // Widget _buildExpandedDetails(
  //     Map<String, dynamic> row, bool isFOC, bool isMFOC) {
  //   List details = (row['details'] ?? []).where((d) {
  //     final qty = (d['quantity'] ?? d['deposit'] ?? 0);
  //     final amount = (d['amount'] ?? 0);
  //     return qty > 0 || amount > 0;
  //   }).toList();
  //
  //   return Container(
  //     width: double.infinity,
  //     color: Colors.grey.shade100,
  //     padding:
  //     const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
  //     child: Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         const Divider(),
  //         ...details.asMap().entries.map((entry) {
  //           final int i = entry.key + 1;
  //           final d = entry.value;
  //
  //           return Padding(
  //             padding:
  //             const EdgeInsets.symmetric(vertical: 4.0),
  //             child: Row(
  //               children: [
  //                 Expanded(flex: 1, child: Text('$i')),
  //                 Expanded(
  //                   flex: 1,
  //                   child: Text(
  //                     '${d['quantity'] ?? d['deposit'] ?? "-"}',
  //                   ),
  //                 ),
  //                 Expanded(
  //                   flex: 1,
  //                   child: Text(
  //                     isFOC
  //                         ? 'FOC'
  //                         : isMFOC
  //                         ? 'M-FOC'
  //                         : '${(d['unitPrice'] ?? 0).toStringAsFixed(2)} AED',
  //                   ),
  //                 ),
  //                 Expanded(
  //                   flex: 1,
  //                   child: Text(
  //                     isFOC
  //                         ? 'FOC'
  //                         : isMFOC
  //                         ? 'M-FOC'
  //                         : '${(d['amount'] ?? 0).toStringAsFixed(2)} AED',
  //                   ),
  //                 ),
  //               ],
  //             ),
  //           );
  //         }).toList(),
  //       ],
  //     ),
  //   );
  // }
}
