import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../controllers/saleReportScreenController.dart';

class CashProductsTableScreen extends StatefulWidget {
  const CashProductsTableScreen({Key? key}) : super(key: key);

  @override
  State<CashProductsTableScreen> createState() => _CashProductsTableScreenState();
}

class _CashProductsTableScreenState extends State<CashProductsTableScreen> {
  final Set<int> expandedItems = {};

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
                  separatorBuilder: (_, __) => const Divider(color: greyDADA, height: 1),
                  itemBuilder: (context, index) =>
                      _buildPaymentRow(provider.aggregatedProductsList[index], index),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildTableHeader() {
    const headers = ['Sl No', 'Product', 'Count', 'Total Amount'];
    return Container(
      color: blueF3FF,
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: headers.map((header) {
          final isProductColumn = header == 'Product';
          return Expanded(
            flex: isProductColumn ? 2 : 1,
            child: Align(
              alignment: isProductColumn ? Alignment.centerLeft : Alignment.center,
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

  Widget _buildPaymentRow(Map<String, dynamic> row, int index) {
    final isTotal = row["name"] == "Total";
    final isFOC = row["name"] == "FOC Bottles";
    final isMFOC = row["name"] == "M-FOC Bottles";
    final bool hasDetails = (row['details'] ?? []).isNotEmpty;
    final bool isExpanded = expandedItems.contains(index);

    return Column(
      children: [
        InkWell(
          onTap: hasDetails
              ? () {
            setState(() {
              if (isExpanded) {
                expandedItems.remove(index);
              } else {
                expandedItems.add(index);
              }
            });
          }
              : null,
          child: Container(
            color: Colors.transparent,
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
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
                            fontSize: 14,
                            fontWeight: FontWeight.w600 ,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ),
                ),

                // PRODUCT NAME
                Expanded(
                  flex: 2,
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      row['name'] ?? '',
                      style: GoogleFonts.poppins(
                        textStyle: TextStyle(
                          fontSize: 14,
                          fontWeight: isTotal ? FontWeight.w600 : FontWeight.w500,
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
                      '${row['count']}',
                      style: GoogleFonts.poppins(
                        textStyle: TextStyle(
                          fontSize: 14,
                          fontWeight: isTotal ? FontWeight.w600 : FontWeight.w500,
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
                          fontSize: 14,
                          fontWeight: isTotal ? FontWeight.w600 : FontWeight.w500,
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

        if (isExpanded) _buildExpandedDetails(row, isFOC, isMFOC),
      ],
    );
  }

  Widget _buildExpandedDetails(Map<String, dynamic> row, bool isFOC, bool isMFOC) {
    List details = (row['details'] ?? []).where((d) {
      final qty = (d['quantity'] ?? d['deposit'] ?? 0);
      final amount = (d['amount'] ?? 0);
      return qty > 0 || amount > 0;
    }).toList();

    return Container(
      width: double.infinity,
      color: Colors.grey.shade100,
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Expanded(flex: 1, child: Text("Sl No")),
              Expanded(flex: 1, child: Text("Qty")),
              Expanded(flex: 1, child: Text("Unit Price")),
              Expanded(flex: 1, child: Text("Amount")),
            ],
          ),
          const Divider(),

          // Detail rows
          ...details.asMap().entries.map((entry) {
            final int i = entry.key + 1;
            final d = entry.value;
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 4.0),
              child: Row(
                children: [
                  Expanded(flex: 1, child: Text('$i')),
                  Expanded(
                    flex: 1,
                    child: Text(
                      d['couponName'] != null &&
                          d['couponName'].toString().isNotEmpty
                          ? '${d['quantity'] ?? d['deposit'] ?? "-"} (${d['couponName']})'
                          : '${d['quantity'] ?? d['deposit'] ?? "-"}',
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: Text(
                      isFOC
                          ? 'FOC'
                          : isMFOC
                          ? 'M-FOC'
                          : '${(d['unitPrice'] ?? 0).toStringAsFixed(2)} AED',
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: Text(
                      isFOC
                          ? 'FOC'
                          : isMFOC
                          ? 'M-FOC'
                          : '${(d['amount'] ?? 0).toStringAsFixed(2)} AED',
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