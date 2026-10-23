import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/head_cashier_controllers.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:intl/intl.dart'; // Added for DateFormat

import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/my_functions.dart';
import '../../../../Cashier(Web)/Controllers/casher_controller.dart';
import '../../../../Sales Executive/models/salesReportModelForSe.dart';
import '../../../Controllers/HeadCashierMainProvider.dart';
import '../../../Controllers/headCashierDashboardScreenController.dart';

class CouponBookSaleDetailScreenForHeadCashier extends StatefulWidget {
  final String adminRegionId;

  const CouponBookSaleDetailScreenForHeadCashier(
      {super.key, required this.adminRegionId});

  @override
  State<CouponBookSaleDetailScreenForHeadCashier> createState() =>
      _CouponBookSaleDetailScreenForHeadCashierState();
}

class _CouponBookSaleDetailScreenForHeadCashierState
    extends State<CouponBookSaleDetailScreenForHeadCashier> {
  String? _selectedCouponName;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, BoxConstraints constraints) {
      final dashProvider =
          Provider.of<HeadCashierDashboardScreenProvider>(context);

      final hcProvider = Provider.of<HeadCashierMainProvider>(context);

      final summaries = _buildCouponSummaries(hcProvider.couponReportListForHC);

      // Calculate total from summaries (includes VAT for EXCLUDING items)
      final double totalAmountWithVat = summaries.fold<double>(
        0.0,
        (sum, summary) => sum + summary.totalAmount,
      );
      final double totalCustomer = summaries.fold<double>(
        0.0,
        (sum, summary) => sum + summary.customerCount,
      );
      final double totalQuantity = summaries.fold<double>(
        0.0,
        (sum, summary) => sum + summary.totalQuantity,
      );

      if (_selectedCouponName != null &&
          summaries
              .every((element) => element.couponName != _selectedCouponName)) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) {
            setState(() {
              _selectedCouponName = null;
            });
          }
        });
      }

      return Scaffold(
        backgroundColor: whiteFFFF,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: () {
                      dashProvider.backToPreviousScreen();
                    },
                    child: const Icon(Icons.arrow_back_ios_new,
                        size: 18, color: black1B1F),
                  ),
                  sizedBoxWT10,
                  Text_Widget(
                    text: 'Coupon Book Sale',
                    fontSize: 16,
                    fontweight: wt600,
                    color: black1111,
                  ),
                  const Spacer(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              offset: Offset(0, 4),
                              blurRadius: 8,
                              spreadRadius: 0,
                            ),
                          ],
                        ),
                        child: Center(
                          child: InkWell(
                            onTap: () {
                              try {
                                // 1. Get Date
                                String dateText = DateFormat('dd-MM-yyyy')
                                    .format(dashProvider.selectedDate);

                                // 2. Get Route (Optional/Fallback)
                                String routeNumber = 'All Routes';

                                // 3. Generate PDF
                                hcProvider.generateCouponBookSalePDF(
                                  dateText: dateText,
                                  routeNumber: routeNumber,
                                );
                              } catch (e) {
                                print("Error generating PDF: $e");
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                      content:
                                          Text('Error generating PDF: $e')),
                                );
                              }
                            },
                            child: Image.asset(
                              "assets/images/vscode-icons_file-type-pdf2.png",
                              scale: 4,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 15,
                      ),
                      Consumer<CashierProvider>(
                          builder: (context, cashierPro, child) {
                        return GestureDetector(
                          onTap: () async {
                            try {
                              // 1. Get Date
                              String dateText = DateFormat('dd-MM-yyyy')
                                  .format(dashProvider.selectedDate);

                              // 2. Get Route
                              String routeNumber = 'All Routes';

                              await hcProvider.generateCouponBookSaleExcel(
                                dateText: dateText,
                                routeNumber: routeNumber,
                              );
                            } catch (e) {
                              print("Error generating Excel: $e");
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                    content:
                                        Text('Error generating Excel: $e')),
                              );
                            }
                          },
                          child: Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(8),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.2),
                                  offset: Offset(0, 4),
                                  blurRadius: 8,
                                  spreadRadius: 0,
                                ),
                              ],
                            ),
                            child: Center(
                                child: Image.asset(
                              "assets/images/vscode-icons_file-type-excel.png",
                              scale: 4,
                            )),
                          ),
                        );
                      }),
                    ],
                  ),
                  SizedBox(
                    width: 15,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // _buildOverviewValue(
                      //   '${hcProvider.totalSalesCouponCount}',
                      //   'Total Count',
                      // ),
                      // Text(
                      //   "",
                      //   textAlign: TextAlign.center,
                      //   style: GoogleFonts.poppins(
                      //
                      //     textStyle: const TextStyle(
                      //
                      //       fontSize: 24,
                      //       fontWeight: FontWeight.w600,
                      //       color: violet13A2,
                      //     ),
                      //   ),
                      // ),
                      // _buildOverviewValue(
                      //   '${amountFormat(totalAmountWithVat)} AED',
                      //   'Payments',
                      // ),
                    ],
                  ),
                ],
              ),
              sizedBoxHT10,
              Container(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                alignment: Alignment.topRight,
                child: Consumer<HeadCashierMainProvider>(
                    builder: (context21, headMainPro, child) {
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _buildSummaryColumn(
                              '$totalCustomer',
                              'Total Customer'),
                          _buildSummaryColumn(
                              '$totalQuantity', 'Book Count'),
                          _buildSummaryColumn(
                              '${amountFormat(totalAmountWithVat)} AED', 'Total Amount'),
                        ],
                      );
                    }),
              ),
              Expanded(
                child: Row(
                  children: [
                    // constraints.maxWidth > 1000
                    //     ? Expanded(
                    //         flex: 1,
                    //         child: _buildSummarySection(hcProvider),
                    //       )
                    //     : _buildSummarySection(hcProvider),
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
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          children: [
                            _buildSummaryTableHeader(),
                            sizedBoxHT10,
                            Expanded(
                              child: summaries.isEmpty
                                  ? Center(
                                      child: Text_Widget(
                                        text: 'No coupon book sales found',
                                        fontSize: 14,
                                        fontweight: wt500,
                                        color: grey5454,
                                      ),
                                    )
                                  : ListView.separated(
                                      itemCount: summaries.length,
                                      separatorBuilder: (_, __) =>
                                          const Divider(
                                              color: greyDADA, height: 1),
                                      itemBuilder: (context, index) {
                                        final summary = summaries[index];
                                        final isSelected = summary.couponName ==
                                            _selectedCouponName;
                                        return Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.stretch,
                                          children: [
                                            InkWell(
                                              onTap: () {
                                                setState(() {
                                                  _selectedCouponName =
                                                      isSelected
                                                          ? null
                                                          : summary.couponName;
                                                });
                                              },
                                              child: Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        vertical: 12,
                                                        horizontal: 12),
                                                decoration: BoxDecoration(
                                                  color: isSelected
                                                      ? blueE0F4
                                                          .withOpacity(0.45)
                                                      : Colors.white,
                                                  borderRadius:
                                                      BorderRadius.circular(12),
                                                ),
                                                child: Row(
                                                  children: [
                                                    _buildSummaryCell(
                                                      '${index + 1}',
                                                      flex: 0.6,
                                                      center: true,
                                                    ),
                                                    _buildSummaryCell(
                                                      summary.couponName,
                                                      flex: 2,
                                                      left: true,
                                                    ),
                                                    _buildSummaryCell(
                                                      summary.customerCount
                                                          .toString(),
                                                      flex: 1.2,
                                                      center: true,
                                                    ),
                                                    _buildSummaryCell(
                                                      _formatNumber(summary
                                                          .totalQuantity),
                                                      flex: 1.4,
                                                      right: true,
                                                    ),
                                                    _buildSummaryCell(
                                                      '${amountFormat(summary.totalAmount)} AED',
                                                      flex: 1.4,
                                                      right: true,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                            if (isSelected &&
                                                summary.details.isNotEmpty) ...[
                                              sizedBoxHT10,
                                              // _buildDetailHeader(summary),
                                              const SizedBox(height: 12),
                                              _buildDetailTable(
                                                  summary.details),
                                            ],
                                          ],
                                        );
                                      },
                                    ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
  Widget _buildSummaryColumn(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: orange770A,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: grey5454,
          ),
        ),
      ],
    );
  }
  Widget _buildSummarySection(HeadCashierMainProvider provider) {
    return Container(
      width: 230,
      margin: const EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Row(
          //   children: [
          //     Container(
          //       width: 30,
          //       height: 30,
          //       padding: const EdgeInsets.all(6),
          //       decoration: const BoxDecoration(
          //         shape: BoxShape.circle,
          //         color: blue8ED0,
          //       ),
          //       child: Image.asset('assets/images/headCashierRoute.png'),
          //     ),
          //     sizedBoxWT5,
          //     Text_Widget(
          //       text: 'Region: ${widget.adminRegionId}',
          //       fontSize: 14,
          //       fontweight: wt600,
          //       color: black1111,
          //     )
          //   ],
          // ),
          sizedBoxHT10,
          _buildOverviewCard(provider),
        ],
      ),
    );
  }

  Widget _buildOverviewCard(HeadCashierMainProvider provider) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(13),
        image: const DecorationImage(
          image: AssetImage('assets/images/Component 22.png'),
          fit: BoxFit.cover,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            offset: const Offset(0, 16),
            blurRadius: 16,
            spreadRadius: -2,
          ),
        ],
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: const Color(0xFFEBEBEB),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset('assets/finantialManager/couponbooksale.png',
                      scale: 4),
                  sizedBoxWT8,
                  Text(
                    'Coupon Book Sale',
                    style: GoogleFonts.poppins(
                      textStyle: TextStyle(
                        fontSize: 14,
                        fontWeight: wt600,
                        color: black1111,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 15),
        ],
      ),
    );
  }

  Widget _buildOverviewValue(String value, String label) {
    final isAED = value.contains('AED');
    return Column(
      children: [
        Text(
          value,
          textAlign: TextAlign.center,
          style: GoogleFonts.poppins(
            textStyle: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w600,
              color: violet13A2,
            ),
          ),
        ),
        const SizedBox(height: 8),
        // Text(
        //   label,
        //   style: GoogleFonts.poppins(
        //     textStyle: const TextStyle(
        //       fontSize: 12,
        //       fontWeight: FontWeight.w500,
        //       color: grey5454,
        //     ),
        //   ),
        // ),
      ],
    );
  }

  Widget _buildSummaryTableHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
      decoration: BoxDecoration(
        color: blueF3FF,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          _buildHeaderCell('SL No.', flex: 0.6),
          _buildHeaderCell('Coupon Name', flex: 2, left: true),
          _buildHeaderCell('Customers', flex: 1.2),
          _buildHeaderCell('Total Quantity', flex: 1.4, right: true),
          _buildHeaderCell('Payments', flex: 1.4, right: true),
        ],
      ),
    );
  }

  Widget _buildHeaderCell(String text,
      {required double flex, bool left = false, bool right = false}) {
    return Expanded(
      flex: (flex * 10).round(),
      child: Align(
        alignment: left
            ? Alignment.centerLeft
            : right
                ? Alignment.centerRight
                : Alignment.center,
        child: Text(
          text,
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
  }

  Widget _buildSummaryCell(String text,
      {required double flex,
      bool left = false,
      bool center = false,
      bool right = false}) {
    return Expanded(
      flex: (flex * 10).round(),
      child: Align(
        alignment: left
            ? Alignment.centerLeft
            : right
                ? Alignment.centerRight
                : Alignment.center,
        child: Text(
          text,
          style: GoogleFonts.poppins(
            textStyle: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: black1111,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDetailHeader(_CouponSummary summary) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
      decoration: BoxDecoration(
        color: blueF3FF,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              'Customers – ${summary.couponName}',
              style: GoogleFonts.poppins(
                textStyle: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: black1111,
                ),
              ),
            ),
          ),
          Text(
            'Total Qty: ${_formatNumber(summary.totalQuantity)}  |  Amount: ${amountFormat(summary.totalAmount)} AED',
            style: GoogleFonts.poppins(
              textStyle: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: black1111,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailTable(List<_CouponSaleDetail> details) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(12),
                  topRight: Radius.circular(12),
                ),
              ),
              child: Row(
                children: [
                  _buildDetailHeaderCell('Customer Name', flex: 2, left: true),
                  _buildDetailHeaderCell('Customer Code', flex: 1.5),
                  _buildDetailHeaderCell('Mobile number', flex: 1.4),
                  _buildDetailHeaderCell('Quantity', flex: 1),
                  _buildDetailHeaderCell('Amount', flex: 1.3, right: true),
                  _buildDetailHeaderCell('Time', flex: 1.2, right: true),
                ],
              ),
            ),
            ...List.generate(details.length, (index) {
              final detail = details[index];
              return Container(
                padding:
                    const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
                decoration: BoxDecoration(
                  color: index.isOdd ? Colors.grey.shade50 : Colors.white,
                  borderRadius: index == details.length - 1
                      ? const BorderRadius.only(
                          bottomLeft: Radius.circular(12),
                          bottomRight: Radius.circular(12),
                        )
                      : BorderRadius.zero,
                ),
                child: Row(
                  children: [
                    _buildDetailCell(
                      detail.customerName,
                      flex: 2,
                      left: true,
                    ),
                    _buildDetailCell(
                      detail.customerCode.isNotEmpty
                          ? detail.customerCode
                          : (detail.phone.isNotEmpty ? detail.phone : '-'),
                      flex: 1.5,
                    ),
                    _buildDetailCell(
                      detail.phone.isEmpty ? '-' : detail.phone,
                      flex: 1.4,
                      // center: true,
                    ),
                    _buildDetailCell(
                      _formatNumber(detail.quantity),
                      flex: 1,
                      // center: true,
                    ),
                    _buildDetailCell(
                      '${amountFormat(detail.amount)} AED',
                      flex: 1.3,
                      right: true,
                    ),
                    _buildDetailCell(
                      outputTimeFormat.format(detail.saleDate),
                      flex: 1.2,
                      right: true,
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailHeaderCell(String text,
      {required double flex, bool left = false, bool right = false}) {
    return Expanded(
      flex: (flex * 10).round(),
      child: Align(
        alignment: left
            ? Alignment.centerLeft
            : right
                ? Alignment.centerRight
                : Alignment.center,
        child: Text(
          text,
          style: GoogleFonts.poppins(
            textStyle: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: black1111,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDetailCell(String text,
      {required double flex, bool left = false, bool right = false}) {
    return Expanded(
      flex: (flex * 10).round(),
      child: Align(
        alignment: left
            ? Alignment.centerLeft
            : right
                ? Alignment.centerRight
                : Alignment.center,
        child: Text(
          text,
          style: GoogleFonts.poppins(
            textStyle: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: black1111,
            ),
          ),
        ),
      ),
    );
  }

  List<_CouponSummary> _buildCouponSummaries(
      List<SalesReportModelForSe> reports) {
    final Map<String, _CouponSummary> summaryMap = {};

    for (final report in reports) {
      if (report.couponData.isEmpty) continue;
      final couponMap = Map<String, dynamic>.from(report.couponData);

      double couponSubtotal = 0;
      for (final entry in couponMap.entries) {
        final couponData = Map<String, dynamic>.from(entry.value);
        couponSubtotal +=
            _toDouble(couponData['QUANTITY']) * _toDouble(couponData['PRICE']);
      }

      final String taxCategory = report.taxCategory.toUpperCase();
      final bool isExcluding = taxCategory == 'EXCLUDING';
      final double vatAmount = 0.05;

      for (final entry in couponMap.entries) {
        final couponData = Map<String, dynamic>.from(entry.value);
        final name = (couponData['NAME'] ?? '').toString();
        if (name.isEmpty) continue;

        final quantity = _toDouble(couponData['QUANTITY']);
        final price = _toDouble(couponData['PRICE']);
        final double lineAmount = quantity * price;

        double lineVat = 0;
        // if (isExcluding && couponSubtotal > 0 && vatAmount > 0) {
        //   lineVat = vatAmount * (lineAmount / couponSubtotal);
        // }
        if (isExcluding && lineAmount > 0) {
          lineVat = lineAmount * vatAmount;
        }
        final double lineTotal = lineAmount + lineVat;

        final summary = summaryMap.putIfAbsent(
            name, () => _CouponSummary(couponName: name));
        summary.customerCount += 1;
        summary.totalQuantity += quantity;
        summary.totalAmount += lineTotal;
        summary.details.add(
          _CouponSaleDetail(
            customerName: report.customerName,
            customerCode: report.customerCode.isNotEmpty
                ? report.customerCode
                : (report.phone.isNotEmpty ? report.phone : report.customerId),
            saleDate: report.saleDate,
            quantity: quantity,
            amount: lineTotal,
            phone: report.phone,
          ),
        );
      }
    }

    final list = summaryMap.values.toList()
      ..sort((a, b) => a.couponName.compareTo(b.couponName));
    return list;
  }

  double _toDouble(dynamic value) {
    if (value is int) return value.toDouble();
    if (value is double) return value;
    if (value is String) return double.tryParse(value) ?? 0;
    if (value is num) return value.toDouble();
    return 0;
  }

  String _formatNumber(double value) {
    if (value == value.roundToDouble()) {
      return value.toInt().toString();
    }
    return value.toStringAsFixed(2);
  }
}

class _CouponSummary {
  _CouponSummary({required this.couponName});

  final String couponName;
  int customerCount = 0;
  double totalQuantity = 0;
  double totalAmount = 0;
  final List<_CouponSaleDetail> details = [];
}

class _CouponSaleDetail {
  _CouponSaleDetail({
    required this.customerName,
    this.customerCode = '',
    required this.saleDate,
    required this.quantity,
    required this.amount,
    required this.phone,
  });

  final String customerName;
  final String customerCode;
  final DateTime saleDate;
  final double quantity;
  final double amount;
  final String phone;
}
