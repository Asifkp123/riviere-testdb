import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Cashier(Web)/Controllers/casher_controller.dart';
import '../Services/cashier_sales_excel_helper.dart';
import '../../../Constants/SizedBox.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Constants/myColors.dart';
import '../../../Constants/my_functions.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';
import '../../Finance Manager(Web)/Controllers/dashboardScreenController.dart';
import '../../Finance Manager(Web)/Controllers/financeManagerMainProvider.dart';
import '../../Head Cashier/Controllers/HeadCashierMainProvider.dart';
import '../../Head Cashier/Controllers/headCashierDashboardScreenController.dart';

class TotalSalesAmountForCashier extends StatefulWidget {
  String fromWhere;

  TotalSalesAmountForCashier({super.key, required this.fromWhere});

  @override
  State<TotalSalesAmountForCashier> createState() =>
      _TotalSalesAmountForCashierState();
}

class _TotalSalesAmountForCashierState
    extends State<TotalSalesAmountForCashier> {
  Set<int> expandedItems = {};

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, BoxConstraints constraints) {
      return Scaffold(
        backgroundColor: whiteFFFF,
        body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            child: Column(
              children: [
                Row(
                  children: [
                    Consumer2<HeadCashierDashboardScreenProvider,
                            DashboardScreenProvider>(
                        builder: (context, hcDPro, dashPro, child) {
                      print("frome............" + widget.fromWhere);
                      return InkWell(
                        onTap: () {
                          if (widget.fromWhere == "CASHIER") {
                            back(context);
                          } else if (widget.fromWhere == "HC") {
                            hcDPro.backInfoScreen();
                          } else if (widget.fromWhere == "DASHBOARD") {
                            hcDPro.backInfoScreen();
                          } else if (widget.fromWhere == "FINANCE") {
                            dashPro.backSale();
                          } else if (widget.fromWhere == "BM") {
                            back(context);
                          } else if (widget.fromWhere == "GM") {
                            back(context);
                          } else if (widget.fromWhere == "sale") {
                            back(context);
                          } else {
                            hcDPro.backToPreviousScreen();
                            back(context);
                          }
                        },
                        child: const Icon(Icons.arrow_back_ios_new,
                            size: 18, color: black1B1F),
                      );
                    }),
                    sizedBoxWT10,
                    Text_Widget(
                      text: 'Total Sales Amount ',
                      fontSize: 16,
                      fontweight: wt600,
                      color: black1111,
                    ),
                    const Spacer(),
                    InkWell(
                      onTap: () {
                        final listData = (widget.fromWhere == "FINANCE" ||
                                widget.fromWhere == "BM" ||
                                widget.fromWhere == "GM")
                            ? Provider.of<FinanaceManagerMainProvider>(context,
                                    listen: false)
                                .totalSalesProductsHistory
                            : Provider.of<CashierProvider>(context,
                                    listen: false)
                                .totalSalesProductsHistory;
                        CashierSalesExcelHelper.exportTotalSalesAmountExcel(
                            listData);
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: const Color(0xff238D3E)),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Image.asset(
                              "assets/web/images/excel icon.png",
                              height: 20,
                              width: 20,
                              color: const Color(0xff238D3E),
                              errorBuilder: (context, error, stackTrace) {
                                return const Icon(
                                  Icons.download,
                                  color: Color(0xff238D3E),
                                  size: 20,
                                );
                              },
                            ),
                            sizedBoxWT5,
                            Text_Widget(
                              text: "Download Excel",
                              fontSize: 14,
                              fontweight: wt600,
                              color: const Color(0xff238D3E),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                sizedBoxHT10,
                Expanded(
                  child: Row(
                    children: [
                      constraints.maxWidth > 1000
                          ? Expanded(
                              flex: 1,
                              child: _buildSummarySection(),
                            )
                          : _buildSummarySection(),
                      sizedBoxWT10,
                      Expanded(
                        flex: 3,
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            boxShadow: [
                              BoxShadow(
                                offset: const Offset(0, 4),
                                blurRadius: 10,
                                spreadRadius: -2,
                                color: Colors.black.withOpacity(0.1),
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              Expanded(child: _buildMainTableSection(context))
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            )),
      );
    });
  }

  Widget _buildSummarySection() {
    return Container(
      width: 230,
      margin: const EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 30,
                height: 30,
                padding: const EdgeInsets.all(6),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: blue8ED0,
                ),
                child: Image.asset(
                  'assets/images/cashierRoute.png',
                ),
              ),
              sizedBoxWT5,
              Consumer<CashierProvider>(
                builder: (context32, cashierPro, child) {
                  return Expanded(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Text_Widget(
                        text: cashierPro.searchStaffRoute.isNotEmpty
                            ? cashierPro.searchStaffRoute.join(',')
                            : '',
                        fontSize: 14,
                        fontweight: wt600,
                        color: black1111,
                      ),
                    ),
                  );
                },
              )
            ],
          ),
          sizedBoxHT10,
          _buildSalesByCardHeader(),
          sizedBoxHT10,
          // Consumer<CashierProvider>(
          //     builder: (context32,cashierPro,child) {
          //       return _buildSalesmanCard(cashierPro.searchStaffType, cashierPro.searchStaffName, Colors.black);
          //     }
          // ),
          sizedBoxHT10,
        ],
      ),
    );
  }

  Widget _buildSalesByCardHeader() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(13),
        image: const DecorationImage(
          image: AssetImage('assets/images/Component 22.png'),
          fit: BoxFit.cover,
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1A000000),
            offset: Offset(0, 1),
            blurRadius: 20,
            spreadRadius: 0,
          ),
        ],
      ),
      padding: const EdgeInsets.only(top: 12, bottom: 12, left: 14, right: 14),
      child: Column(
        children: [
          widget.fromWhere == "DASHBOARD" || widget.fromWhere == "sale"
              ? Consumer<HeadCashierMainProvider>(
                  builder: (context, hcProvider, child) {
                    print("total amount" +
                        hcProvider.totalSalesAmount.toString());
                    return Text_Widget(
                      text:
                          "${amountFormat(hcProvider.totalSalesAmount + hcProvider.saleByCouponAmount)} AED",
                      fontSize: 32,
                      fontweight: wt800,
                      color: blue3F9D,
                    );
                  },
                )
              : widget.fromWhere == "FINANCE" ||
                      widget.fromWhere == "BM" ||
                      widget.fromWhere == "GM"
                  ? Consumer<FinanaceManagerMainProvider>(
                      builder: (context, hcProvider, child) {
                        print("total amount" +
                            hcProvider.totalSalesAmount.toString());
                        return Text_Widget(
                          text:
                              "${amountFormat(hcProvider.totalSalesAmount + hcProvider.saleByCouponAmount)} AED",
                          fontSize: 32,
                          fontweight: wt800,
                          color: blue3F9D,
                        );
                      },
                    )
                  : widget.fromWhere == "HC"
                      ? Consumer<HeadCashierMainProvider>(
                          builder: (context, hcProvider, child) {
                            print("total dffamount" +
                                hcProvider.totalSaleAmount.toString());
                            return Text_Widget(
                              text:
                                  "${amountFormat(hcProvider.totalSalesAmount + hcProvider.saleByCouponAmount)} AED",
                              fontSize: 32,
                              fontweight: wt800,
                              color: blue3F9D,
                            );
                          },
                        )
                      : Consumer<CashierProvider>(
                          builder: (context32, cashierPro, child) {
                            print(amountFormat(cashierPro.totalSalesAmount +
                                cashierPro.saleByCouponAmount));
                            print("rrrrrrrrrrrrrrrrrrrrrrrrrr");
                            return Text_Widget(
                              // text: "${amountFormat(cashierPro.totalSalesAmount)} AEDKKK",
                              text:
                                  "${amountFormat(cashierPro.totalSalesAmount)} AED",
                              fontSize: 32,
                              fontweight: wt800,
                              color: blue3F9D,
                            );
                          },
                        ),
          const SizedBox(height: 8),
          Text_Widget(
            text: "Total Sales Amount",
            fontSize: 12,
            fontweight: wt500,
            color: grey5454,
          ),
        ],
      ),
    );
  }

  Widget _buildMainTableSection(BuildContext context) {
    return Column(
      children: [
        _buildTableHeader(),
        widget.fromWhere == "FINANCE" ||
                widget.fromWhere == "BM" ||
                widget.fromWhere == "GM"
            ? Expanded(
                child: Consumer<FinanaceManagerMainProvider>(
                    builder: (context34, cashierPro, child) {
                  return ListView.separated(
                    itemCount: cashierPro.totalSalesProductsHistory.length,
                    separatorBuilder: (_, __) =>
                        const Divider(color: greyDADA, height: 1),
                    itemBuilder: (context, index) => _buildPaymentRow(
                        cashierPro.totalSalesProductsHistory[index], index),
                  );
                }),
              )
            : Expanded(
                child: Consumer<CashierProvider>(
                    builder: (context34, cashierPro, child) {
                  return ListView.separated(
                    itemCount: cashierPro.totalSalesProductsHistory.length,
                    separatorBuilder: (_, __) =>
                        const Divider(color: greyDADA, height: 1),
                    itemBuilder: (context, index) => _buildPaymentRow(
                        cashierPro.totalSalesProductsHistory[index], index),
                  );
                }),
              ),
      ],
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
          final isSlNoColumn = header == 'Sl No';
          return Expanded(
            flex: isProductColumn ? 2 : 1,
            child: Align(
              alignment:
                  isProductColumn ? Alignment.centerLeft : Alignment.center,
              child: Padding(
                padding: isProductColumn
                    ? const EdgeInsets.only(left: 12)
                    : EdgeInsets.zero,
                child: Text(
                  header,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    textStyle: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: black1111),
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
    print(row);
    final isTotal = row["name"] == "Total";
    final isFOC = row["name"] == "FOC Bottles";
    final isMFOC = row["name"] == "M-FOC Bottles";
    final bool isPetBottleFOC = row['isFocItem'] == true;
    final bool hasDetails = (row['details'] ?? []).isNotEmpty;
    final bool isExpanded = expandedItems.contains(index);
    print(
        "ROW = ${row['name']} → details count = ${(row['details'] ?? []).length}");
    print("ROW FULL DATA = ${row}");

    return Column(
      children: [
        // MAIN ROW
        InkWell(
          // onTap: hasDetails && !isFOC && !isMFOC
          onTap: hasDetails && !isFOC && !isMFOC && !isPetBottleFOC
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
            color: isTotal ? const Color(0xFFF0F0F0) : Colors.transparent,
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
            child: Row(
              children: [
                // SL NO + ▼ ICON
                Expanded(
                  flex: 1,
                  child: Align(
                    alignment: Alignment.center,
                    child: Text(
                      isTotal
                          ? ''
                          // : isFOC || isMFOC
                          // ? '${index + 1}'
                          // : hasDetails
                          // ? '${index + 1} ${isExpanded ? "▼" : "▶"}'
                          // : '${index + 1}',
                          : isFOC || isMFOC
                              ? '${index + 1}'
                              : isPetBottleFOC
                                  ? '${index + 1} '
                                  : hasDetails
                                      ? '${index + 1} ${isExpanded ? "▼" : "▶"}'
                                      : '${index + 1}',
                      style: GoogleFonts.poppins(
                        textStyle: TextStyle(
                          fontSize: 14,
                          fontWeight:
                              (isTotal) ? FontWeight.w600 : FontWeight.w500,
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
                          fontWeight:
                              (isTotal) ? FontWeight.w600 : FontWeight.w500,
                          color:
                              // isFOC ? Colors.orange.shade800 :
                              // isMFOC ? Colors.blue.shade800 :
                              Colors.black,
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
                          fontWeight:
                              (isTotal) ? FontWeight.w600 : FontWeight.w500,
                          color:
                              // isFOC ? Colors.orange.shade800 :
                              // isMFOC ? Colors.blue.shade800 :
                              Colors.black,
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
                      // isFOC
                      //     ? 'FOC'
                      //     : isMFOC ? 'M-FOC'
                      //     : '${row['totalAmount'].toStringAsFixed(2)} AED',
                      isFOC
                          ? 'FOC'
                          : isMFOC
                              ? 'M-FOC'
                              : isPetBottleFOC
                                  ? 'FOC'
                                  : '${row['totalAmount'].toStringAsFixed(2)} AED',
                      style: GoogleFonts.poppins(
                        textStyle: TextStyle(
                          fontSize: 14,
                          fontWeight:
                              (isTotal) ? FontWeight.w600 : FontWeight.w500,
                          color:
                              // isFOC ? Colors.orange.shade800 :
                              // isMFOC ? Colors.blue.shade800 :
                              Colors.black,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        // EXPANDED DETAILS SECTION
        if (isExpanded) _buildExpandedDetails(row, isFOC, isMFOC),
      ],
    );
  }

  Widget _buildExpandedDetails(
      Map<String, dynamic> row, bool isFOC, bool isMFOC) {
    List details = (row['details'] ?? []).where((d) {
      final qty = (d['quantity'] ?? d['deposit'] ?? 0);
      final amount = (d['amount'] ?? 0);
      final unitPrice = (d['unitPrice'] ?? 0);
      // ✅ CHANGE: hide rows where both unitPrice and amount are 0
      return (qty > 0 || amount > 0) && (unitPrice > 0 || amount > 0);
    }).toList();

    // Arranging: "other" (no coupon) first, "coupondata" (with coupon) second
    details.sort((a, b) {
      bool aHasCoupon = a['couponName'] != null &&
          a['couponName'].toString().trim().isNotEmpty;
      bool bHasCoupon = b['couponName'] != null &&
          b['couponName'].toString().trim().isNotEmpty;

      if (!aHasCoupon && bHasCoupon)
        return -1; // 'other' comes before 'coupondata'
      if (aHasCoupon && !bHasCoupon)
        return 1; // 'coupondata' comes after 'other'
      return 0; // maintain relative order otherwise
    });

    return Container(
      width: double.infinity,
      color:
          // isFOC ? Colors.orange.shade50 :
          // isMFOC ? Colors.blue.shade50 :
          Colors.grey.shade100,
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "EXPANDED DETAILS - ${row['name']}",
            style: GoogleFonts.poppins(
              textStyle: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color:
                    // isFOC ? Colors.orange.shade800 :
                    // isMFOC ? Colors.blue.shade800 :
                    Colors.black54,
              ),
            ),
          ),
          const SizedBox(height: 8),

          // HEADER
          Container(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(
              children: const [
                Expanded(flex: 1, child: Text("Sl No")),
                Expanded(flex: 1, child: Text("Qty")),
                Expanded(flex: 1, child: Text("Unit Price")),
                Expanded(flex: 1, child: Text("Amount")),
              ],
            ),
          ),
          const Divider(),

          // DETAILS LIST
          ...details.asMap().entries.map((entry) {
            print("ENTRYssss = ${entry.value}");
            int index = entry.key + 1;
            var d = entry.value;

            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 4.0),
              child: Row(
                children: [
                  Expanded(flex: 1, child: Text(index.toString())),
                  Expanded(
                      flex: 1,
                      child: Text(d['couponName'] != null &&
                              d['couponName'].toString().isNotEmpty
                          ? '${d['quantity'] ?? d['deposit'] ?? "-"} (${d['couponName']})'
                          : '${d['quantity'] ?? d['deposit'] ?? "-"}')),
                  Expanded(
                      flex: 1,
                      child: Text(isFOC
                          ? 'FOC'
                          : isMFOC
                              ? 'M-FOC'
                              : '${(d['unitPrice'] ?? 0).toStringAsFixed(2)} AED')),
                  Expanded(
                      flex: 1,
                      child: Text(isFOC
                          ? 'FOC'
                          : isMFOC
                              ? 'M-FOC'
                              : '${(d['amount'] ?? 0).toStringAsFixed(2)} AED')),
                ],
              ),
            );
          }).toList(),
        ],
      ),
    );
  }
}
