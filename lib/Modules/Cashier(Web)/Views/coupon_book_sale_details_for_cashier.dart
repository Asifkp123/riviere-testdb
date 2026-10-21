import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../../Constants/fontSize.dart';
import '../../Finance Manager(Web)/Controllers/dashboardScreenController.dart';
import '../../Head Cashier/Controllers/headCashierDashboardScreenController.dart';
import '../Controllers/casher_controller.dart';
import '../../Sales Executive/models/salesReportModelForSe.dart';
import '../Services/coupon_sale_pdf_service.dart';

class CouponBookSaleForCashier extends StatefulWidget {
  final String fromWhere;
  const CouponBookSaleForCashier({super.key, required this.fromWhere});

  @override
  State<CouponBookSaleForCashier> createState() =>
      _CouponBookSaleForCashierState();
}

class _CouponBookSaleForCashierState extends State<CouponBookSaleForCashier> {
  String? _selectedCouponName;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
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
                      builder: (context, hcDashPro, dashPro, child) {
                        return InkWell(
                          onTap: () {
                            if (widget.fromWhere == "CASHIER") {
                              back(context);
                            } else if (widget.fromWhere == "HC") {
                              hcDashPro.backToPreviousScreen();
                            } else if (widget.fromWhere == "FINANCE") {
                              dashPro.backSale();
                            } else if (widget.fromWhere == "BM" ||
                                widget.fromWhere == "GM") {
                              back(context);
                            } else if (widget.fromWhere == "sale") {
                              back(context);
                            } else {
                              back(context);
                            }
                          },
                          child: const Icon(
                            Icons.arrow_back_ios_new,
                            size: 18,
                            color: black1B1F,
                          ),
                        );
                      },
                    ),
                    const SizedBox(width: 10),
                    Text_Widget(
                      text: 'Coupon Book Sale',
                      fontSize: 16,
                      fontweight: wt600,
                      color: black1111,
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
                          child: Consumer<CashierProvider>(
                            builder: (context, cashierPro, child) {
                              final summaries = _buildCouponSummaries(
                                  cashierPro.couponBookSaleReportList);
                              if (_selectedCouponName != null &&
                                  summaries.every((element) =>
                                      element.couponName !=
                                      _selectedCouponName)) {
                                WidgetsBinding.instance.addPostFrameCallback(
                                  (_) {
                                    if (mounted) {
                                      setState(() {
                                        _selectedCouponName = null;
                                      });
                                    }
                                  },
                                );
                              }
                              final selectedSummary = _selectedCouponName == null
                                  ? null
                                  : summaries.firstWhere(
                                    (element) =>
                                element.couponName ==
                                    _selectedCouponName,
                                orElse: () => _CouponSummary(
                                    couponName: _selectedCouponName!, addedBy: ''),
                              );

                              return Column(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(10),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        Container(
                                          width: 44,
                                          height: 44,
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius:
                                                BorderRadius.circular(8),
                                            boxShadow: [
                                              BoxShadow(
                                                color: Colors.black
                                                    .withOpacity(0.2),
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
                                                  String dateText =
                                                      cashierPro.showFilterDate;
                                                  if (dateText ==
                                                          'Select Date' ||
                                                      dateText.isEmpty) {
                                                    // Fallback: Try to get date from first report or use today
                                                    if (cashierPro
                                                        .couponBookSaleReportList
                                                        .isNotEmpty) {
                                                      final firstDate = cashierPro
                                                          .couponBookSaleReportList
                                                          .first
                                                          .saleDate;
                                                      dateText = DateFormat(
                                                              'dd-MM-yyyy')
                                                          .format(firstDate);
                                                    } else {
                                                      dateText = DateFormat(
                                                              'dd-MM-yyyy')
                                                          .format(
                                                              DateTime.now());
                                                    }
                                                  }

                                                  // 2. Get Route
                                                  String routeNumber = '';
                                                  if (cashierPro
                                                      .searchStaffRoute
                                                      .isNotEmpty) {
                                                    routeNumber = cashierPro
                                                        .searchStaffRoute
                                                        .join(', ');
                                                  } else if (cashierPro
                                                      .selectedRouteNumber
                                                      .isNotEmpty) {
                                                    routeNumber = cashierPro
                                                        .selectedRouteNumber;
                                                  } else {
                                                    // Fallback: Check reports for route info if available (not in model currently, but can check elsewhere if needed)
                                                    routeNumber = '-';
                                                  }

                                                  // 3. Generate PDF
                                                  CouponSalePdfService()
                                                      .generateCouponBookSalePDF(
                                                    reports: cashierPro
                                                        .couponBookSaleReportList,
                                                    dateText: dateText,
                                                    routeNumber: routeNumber,
                                                  );
                                                } catch (e) {
                                                  print(
                                                      "Error generating PDF: $e");
                                                  ScaffoldMessenger.of(context)
                                                      .showSnackBar(
                                                    SnackBar(
                                                        content: Text(
                                                            'Error generating PDF: $e')),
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
                                        Consumer<CashierProvider>(builder:
                                            (context, cashierPro, child) {
                                          return GestureDetector(
                                            onTap: () async {
                                              try {
                                                // 1. Get Date
                                                String dateText =
                                                    cashierPro.showFilterDate;
                                                if (dateText == 'Select Date' ||
                                                    dateText.isEmpty) {
                                                  if (cashierPro
                                                      .couponBookSaleReportList
                                                      .isNotEmpty) {
                                                    final firstDate = cashierPro
                                                        .couponBookSaleReportList
                                                        .first
                                                        .saleDate;
                                                    dateText =
                                                        DateFormat('dd-MM-yyyy')
                                                            .format(firstDate);
                                                  } else {
                                                    dateText = DateFormat(
                                                            'dd-MM-yyyy')
                                                        .format(DateTime.now());
                                                  }
                                                }

                                                // 2. Get Route
                                                String routeNumber = '';
                                                if (cashierPro.searchStaffRoute
                                                    .isNotEmpty) {
                                                  routeNumber = cashierPro
                                                      .searchStaffRoute
                                                      .join(', ');
                                                } else if (cashierPro
                                                    .selectedRouteNumber
                                                    .isNotEmpty) {
                                                  routeNumber = cashierPro
                                                      .selectedRouteNumber;
                                                } else {
                                                  routeNumber = '-';
                                                }

                                                await cashierPro
                                                    .generateCouponBookSaleExcel(
                                                  reports: cashierPro
                                                      .couponBookSaleReportList,
                                                  dateText: dateText,
                                                  routeNumber: routeNumber,
                                                );
                                              } catch (e) {
                                                print(
                                                    "Error generating Excel: $e");
                                                ScaffoldMessenger.of(context)
                                                    .showSnackBar(
                                                  SnackBar(
                                                      content: Text(
                                                          'Error generating Excel: $e')),
                                                );
                                              }
                                            },
                                            child: Container(
                                              width: 44,
                                              height: 44,
                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                                boxShadow: [
                                                  BoxShadow(
                                                    color: Colors.black
                                                        .withOpacity(0.2),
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
                                  ),
                                  _buildSummaryTableHeader(),
                                  Expanded(
                                    child: summaries.isEmpty
                                        ? Center(
                                            child: Text_Widget(
                                              text:
                                                  'No coupon book sales found',
                                              fontSize: 14,
                                              fontweight: wt500,
                                              color: grey5454,
                                            ),
                                          )
                                        : ListView.separated(
                                            itemBuilder: (context, index) {
                                              final summary = summaries[index];
                                              final isSelected =
                                                  summary.couponName ==
                                                      _selectedCouponName;
                                              final details = summary.details;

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
                                                                : summary
                                                                    .couponName;
                                                      });
                                                    },
                                                    child: Container(
                                                      padding: const EdgeInsets
                                                          .symmetric(
                                                          vertical: 12,
                                                          horizontal: 12),
                                                      decoration: BoxDecoration(
                                                        color: isSelected
                                                            ? blueE0F4
                                                                .withOpacity(
                                                                    0.45)
                                                            : Colors.white,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(12),
                                                      ),
                                                      child: Row(
                                                        children: [
                                                          _buildSummaryCell(
                                                            '${index + 1}',
                                                            flex: 0.6,
                                                            center: true,
                                                          ),
                                                          _buildSummaryCell(
                                                            summary
                                                                .couponName,
                                                            flex: 2,
                                                            left: true,
                                                          ),
                                                          _buildSummaryCell(
                                                            summary
                                                                .customerCount
                                                                .toString(),
                                                            flex: 1.2,
                                                            center: true,
                                                          ),
                                                          _buildSummaryCell(
                                                            _formatNumber(
                                                                summary
                                                                    .totalAmount),
                                                            flex: 1.4,
                                                            right: true,
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                  if (isSelected &&
                                                      details.isNotEmpty) ...[
                                                    sizedBoxHT10,
                                                    // _buildDetailHeader(
                                                    //     summary),
                                                    const SizedBox(height: 12),
                                                    _buildDetailTable(
                                                      details,
                                                    ),
                                                  ],
                                                ],
                                              );
                                            },
                                            separatorBuilder: (_, __) =>
                                                const Divider(
                                                    color: greyDADA, height: 1),
                                            itemCount: summaries.length,
                                          ),
                                  ),
                                ],
                              );
                            },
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
      },
    );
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
                  return Expanded(                          // ← add this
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
          _buildOverviewCard(),
          sizedBoxHT10,
          Consumer<CashierProvider>(
            builder: (context, cashierPro, child) {
              if ((cashierPro.searchStaffName ?? '').isEmpty) {
                return const SizedBox();
              }
              return cashierPro.isRouteReportSelected?SizedBox():_buildSalesmanCard(
                cashierPro.searchStaffType,
                cashierPro.searchStaffName ?? '',
                Colors.black,
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSalesmanCard(String title, String value, Color valueColor) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
      decoration: _buildBoxDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.poppins(
              textStyle: TextStyle(
                fontSize: 12,
                fontWeight: wt500,
                color: grey5454,
              ),
            ),
          ),
          sizedBoxHT3,
          Text(
            value,
            style: GoogleFonts.poppins(
              textStyle: TextStyle(
                fontSize: 14,
                fontWeight: wt500,
                color: valueColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOverviewCard() {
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
                  Image.asset(
                    'assets/finantialManager/couponbooksale.png',
                    scale: 4,
                  ),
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
          Consumer<CashierProvider>(
            builder: (context, cashierPro, child) {
              final summaries = _buildCouponSummaries(cashierPro.couponBookSaleReportList);
              // Calculate total from summaries (includes VAT for EXCLUDING items)
              final double totalAmountWithVat = summaries.fold<double>(
                0.0,
                (sum, summary) => sum + summary.totalAmount,
              );

              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildOverviewValue(
                    '${cashierPro.totalCouponBookSaleCount}',
                    'Total Count',
                  ),
                  _buildOverviewValue(
                    '${amountFormat(totalAmountWithVat > 0 ? totalAmountWithVat : cashierPro.totalCouponBookSaleAmount)} AED',
                    'Payments',
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildOverviewValue(String value, String label) {
    final isAED = value.contains('AED');
    return Column(
      children: [
        isAED
            ? RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: value.split(' ')[0],
                      style: GoogleFonts.poppins(
                        textStyle: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w600,
                          color: violet13A2,
                        ),
                      ),
                    ),
                    TextSpan(
                      text: ' AED',
                      style: GoogleFonts.poppins(
                        textStyle: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: grey5454,
                        ),
                      ),
                    ),
                  ],
                ),
              )
            : Text(
                value,
                style: GoogleFonts.poppins(
                  textStyle: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                    color: violet13A2,
                  ),
                ),
              ),
        const SizedBox(height: 8),
        Text(
          label,
          style: GoogleFonts.poppins(
            textStyle: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: grey5454,
            ),
          ),
        ),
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
          _buildHeaderCell('Count', flex: 1.2),
          _buildHeaderCell('Total Amount', flex: 1.4, right: true)
        ],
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
                  _buildDetailHeaderCell('Customer Code', flex: 1.2),
                  _buildDetailHeaderCell('Mobile number', flex: 1.4),
                  // _buildDetailHeaderCell('Invoice Id', flex: 1.2),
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
                      detail.customerCode.isEmpty ? '-' : detail.customerCode,
                      flex: 1.2,
                      center: true,
                    ),
                    _buildDetailCell(
                      detail.phone.isEmpty ? '-' : detail.phone,
                      flex: 1.4,
                      center: true,
                    ),
                    // _buildDetailCell(
                    //   detail.invoiceId.isEmpty ? '-' : detail.invoiceId,
                    //   flex: 1.2,
                    //   center: true,
                    // ),
                    _buildDetailCell(
                      _formatNumber(detail.quantity),
                      flex: 1,
                      center: true,
                    ),
                    _buildDetailCell(
                      '${amountFormat(detail.amount)} AED',
                      flex: 1.3,
                      right: true,
                    ),
                    _buildDetailCell(
                      DateFormat('hh:mm a').format(detail.saleDate),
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

  Widget _buildSummaryCell(String text,
      {required double flex, bool left = false, bool center = false, bool right = false}) {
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

  Widget _buildDetailCell(String text,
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

  BoxDecoration _buildBoxDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(13),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.2),
          offset: const Offset(0, 4),
          blurRadius: 10,
          spreadRadius: -2,
        ),
      ],
    );
  }

  // List<_CouponSummary> _buildCouponSummaries(
  //     List<SalesReportModelForSe> reports) {
  //   final Map<String, _CouponSummary> summaryMap = {};
  //
  //   for (final report in reports) {
  //     if (report.couponData.isEmpty) continue;
  //     final couponMap = Map<String, dynamic>.from(report.couponData);
  //
  //     double couponSubtotal = 0;
  //     for (final entry in couponMap.entries) {
  //       final couponData = Map<String, dynamic>.from(entry.value);
  //       couponSubtotal += _toDouble(couponData['QUANTITY']) *
  //           _toDouble(couponData['PRICE']);
  //     }
  //
  //     final String taxCategory = (report.taxCategory.isEmpty ? 'INCLUDING' : report.taxCategory).toUpperCase();
  //     final bool isExcluding = taxCategory == 'EXCLUDING';
  //     final double vatAmount = report.vatAmount;
  //
  //     for (final entry in couponMap.entries) {
  //       final couponData = Map<String, dynamic>.from(entry.value);
  //       final name = (couponData['NAME'] ?? '').toString();
  //       if (name.isEmpty) continue;
  //
  //       final quantity = _toDouble(couponData['QUANTITY']);
  //       final price = _toDouble(couponData['PRICE']);
  //       final double lineAmount = quantity * price;
  //
  //       double lineVat = 0;
  //       if (isExcluding && couponSubtotal > 0 && vatAmount > 0) {
  //         lineVat = vatAmount * (lineAmount / couponSubtotal);
  //       }
  //       final double lineTotal = lineAmount + lineVat;
  //
  //       final summary =
  //           summaryMap.putIfAbsent(name, () => _CouponSummary(couponName: name));
  //       summary.customerCount += 1;
  //       summary.totalQuantity += quantity;
  //       summary.totalAmount += lineTotal;
  //       summary.details.add(
  //         _CouponSaleDetail(
  //           customerName: report.customerName,
  //           invoiceId: report.invoiceId,
  //           saleDate: report.saleDate,
  //           quantity: quantity,
  //           amount: lineTotal,
  //           phone: report.phone,
  //         ),
  //       );
  //     }
  //   }
  //
  //   final list = summaryMap.values.toList()
  //     ..sort((a, b) => a.couponName.compareTo(b.couponName));
  //   return list;
  // }

  List<_CouponSummary> _buildCouponSummaries(
      List<SalesReportModelForSe> reports) {
    // Key: "couponName_addedBy"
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

      final String taxCategory =
          (report.taxCategory.isEmpty ? 'INCLUDING' : report.taxCategory)
              .toUpperCase();
      final bool isExcluding = taxCategory == 'EXCLUDING';
      final double vatAmount = report.vatAmount;

      for (final entry in couponMap.entries) {
        final couponData = Map<String, dynamic>.from(entry.value);
        final name = (couponData['NAME'] ?? '').toString();
        if (name.isEmpty) continue;

        final quantity = _toDouble(couponData['QUANTITY']);
        final price = _toDouble(couponData['PRICE']);
        final double couponAmount = quantity * price;

        double lineTotal;
        // Calculate proportionate VAT for this line item if EXCLUDING
        if (isExcluding && couponSubtotal > 0 && vatAmount > 0) {
          final double lineVat = vatAmount * (couponAmount / couponSubtotal);
          lineTotal = couponAmount + lineVat;
        } else {
          lineTotal = couponAmount;
        }

        final addedBy =
            report.addedByName.isNotEmpty ? report.addedByName : "-";
        final key = "${name}_$addedBy";

        final summary = summaryMap.putIfAbsent(
            key, () => _CouponSummary(couponName: name, addedBy: addedBy));
        summary.customerCount += 1;
        summary.totalQuantity += quantity;
        summary.totalAmount += lineTotal;
        summary.details.add(
          _CouponSaleDetail(
            customerName: report.customerName,
            customerCode: report.customerCode,
            invoiceId: report.invoiceId,
            saleDate: report.saleDate,
            quantity: quantity,
            amount: lineTotal,
            phone: report.phone,
          ),
        );
      }
    }

    final list = summaryMap.values.toList()
      ..sort((a, b) {
        int cmp = a.couponName.compareTo(b.couponName);
        if (cmp != 0) return cmp;
        return a.addedBy.compareTo(b.addedBy);
      });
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
  _CouponSummary({required this.couponName, required this.addedBy});

  final String couponName;
  final String addedBy;
  int customerCount = 0;
  double totalQuantity = 0;
  double totalAmount = 0;

  final List<_CouponSaleDetail> details = [];
}

class _CouponSaleDetail {
  _CouponSaleDetail({
    required this.customerName,
    this.customerCode = '',
    required this.invoiceId,
    required this.saleDate,
    required this.quantity,
    required this.amount,
    required this.phone,
  });

  final String customerName;
  final String customerCode;
  final String invoiceId;
  final DateTime saleDate;
  final double quantity;
  final double amount;
  final String phone;
}
