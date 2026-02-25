import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../controllers/saleReportScreenController.dart';

class CouponListTableScreen extends StatelessWidget {
  const CouponListTableScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        fontSize: 16,
        fontWeight: wt600,
        title: 'Coupons',
        onBackPressed: () => Navigator.pop(context),
        height: height / 12.7,
      ),
      body: Consumer<SaleReportScreenProvider>(
        builder: (context, provider, _) {
          if (provider.aggregatedCouponsList.isEmpty) {
            return const Center(child: Text('No coupons found.'));
          }

          /// 🔹 Calculate Grand Totals
          int totalQty = 0;
          double totalAmount = 0;

          for (var item in provider.aggregatedCouponsList) {
            if (item['name'] != "Total") {
              totalQty += (item['qty'] ?? 0) as int;
              totalAmount += (item['totalAmount'] ?? 0.0) as double;
            }
          }

          return Column(
            children: [
              _buildTableHeader(),
              const Divider(color: greyDADA, height: 1),

              Expanded(
                child: ListView.separated(
                  itemCount: provider.aggregatedCouponsList.length,
                  separatorBuilder: (_, __) =>
                  const Divider(color: greyDADA, height: 1),
                  itemBuilder: (context, index) =>
                      _buildCouponRow(
                        provider,
                        provider.aggregatedCouponsList[index],
                        index,
                      ),
                ),
              ),

              /// 🔹 Grand Total Footer
              const Divider(color: greyDADA, height: 1),
              _buildGrandTotalRow(totalQty, totalAmount),
            ],
          );
        },
      ),
    );
  }

  // HEADER
  Widget _buildTableHeader() {
    const headers = ['Sl No', 'Coupon Name', 'Qty', 'Total Amount'];

    return Container(
      color: blueF3FF,
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: headers.map((header) {
          final isCouponColumn = header == 'Coupon Name';
          return Expanded(
            flex: isCouponColumn ? 2 : 1,
            child: Align(
              alignment:
              isCouponColumn ? Alignment.centerLeft : Alignment.center,
              child: Padding(
                padding: isCouponColumn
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

  // MAIN ROW
  Widget _buildCouponRow(
      SaleReportScreenProvider provider,
      Map<String, dynamic> row,
      int index,
      ) {
    final isTotal = row["name"] == "Total";
    final bool hasDetails = (row['details'] as List?)?.isNotEmpty ?? false;
    final bool isExpanded = provider.isCouponExpanded(index);

    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        InkWell(
          onTap: hasDetails
              ? () => provider.toggleCouponExpanded(index)
              : null,
          child: Container(
            padding:
            const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
            child: Row(
              children: [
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
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Text(
                    row['name'] ?? '',
                    style: GoogleFonts.poppins(
                      textStyle: TextStyle(
                        fontSize: 12,
                        fontWeight:
                        isTotal ? FontWeight.w600 : FontWeight.w500,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Align(
                    alignment: Alignment.center,
                    child: Text(
                      '${row['qty'] ?? 0}',
                      style: GoogleFonts.poppins(
                        textStyle: TextStyle(
                          fontSize: 12,
                          fontWeight:
                          isTotal ? FontWeight.w600 : FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Align(
                    alignment: Alignment.center,
                    child: Text(
                      '${(row['totalAmount'] ?? 0.0).toStringAsFixed(2)} AED',
                      style: GoogleFonts.poppins(
                        textStyle: TextStyle(
                          fontSize: 12,
                          fontWeight:
                          isTotal ? FontWeight.w600 : FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        if (isExpanded) _buildExpandedDetails(row),
      ],
    );
  }

  // GRAND TOTAL ROW
  Widget _buildGrandTotalRow(int totalQty, double totalAmount) {
    return Container(
      color: Colors.grey.shade200,
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
      child: Row(
        children: [
          const Expanded(flex: 1, child: SizedBox()),
          Expanded(
            flex: 2,
            child: Text(
              "Grand Total",
              style: GoogleFonts.poppins(
                textStyle: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: Text(
              "$totalQty",
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                textStyle: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: Text(
              "${totalAmount.toStringAsFixed(2)} AED",
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                textStyle: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // EXPANDED DETAILS (unchanged logic)
  Widget _buildExpandedDetails(Map<String, dynamic> row) {
    List details = (row['details'] ?? []).where((d) {
      final qty = (d['quantity'] ?? 0);
      final amount = (d['amount'] ?? 0);
      return qty > 0 || amount > 0;
    }).toList();

    if (details.isEmpty) return const SizedBox.shrink();

    return Container(
      width: double.infinity,
      color: const Color(0xfff2f2f2),
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// 🔹 TITLE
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

          /// 🔹 HEADER ROW
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: [
                Expanded(
                  flex: 2,
                  child: Text(
                    "Customer",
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
                    textAlign: TextAlign.center,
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
                    textAlign: TextAlign.center,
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
                    "Amount",
                    textAlign: TextAlign.right,
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: grey5454,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 8),
          const Divider(color: greyDADA, height: 1),

          /// 🔹 DETAIL ROWS
          ...details.map((d) {
            return Padding(
              padding:
              const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              child: Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: Text(
                      d['customerName'] ?? '-',
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: Text(
                      '${d['quantity'] ?? 0}',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: Text(
                      '${(d['unitPrice'] ?? 0).toStringAsFixed(2)} AED',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: Text(
                      '${(d['amount'] ?? 0).toStringAsFixed(2)} AED',
                      textAlign: TextAlign.right,
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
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
}