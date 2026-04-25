import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Cashier(Web)/Controllers/casher_controller.dart';
import 'package:intl/intl.dart';

import '../../../Constants/SizedBox.dart';
import '../../../Constants/fontSize.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Constants/myColors.dart';
import '../../../Constants/my_functions.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';
import '../../Finance Manager(Web)/Controllers/dashboardScreenController.dart';
import '../../Finance Manager(Web)/Controllers/financeManagerMainProvider.dart';
import '../../Head Cashier/Controllers/HeadCashierMainProvider.dart';
import '../../Sales Executive/models/customerDetailsModel.dart';
import '../../Sales Executive/models/salesReportModelForSe.dart';
import '../models/CouponReportModel.dart';

class CouponSaleForCashier extends StatelessWidget {
  String fromWhere;
  bool? routeSelected;
  CouponSaleForCashier(
      {super.key, required this.fromWhere, this.routeSelected});

  @override
  Widget build(BuildContext context) {
    return Consumer<DashboardScreenProvider>(
        builder: (context33, dashPro, child) {
      return LayoutBuilder(builder: (context, BoxConstraints constraints) {
        print("fromeeeeeeeeee" + fromWhere);
        return Scaffold(
          backgroundColor: whiteFFFF,
          body: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              child: Column(
                children: [
                  Row(
                    children: [
                      InkWell(
                        onTap: () {
                          if (fromWhere == "CASHIER") {
                            back(context);
                          } else if (fromWhere == "HC") {
                            back(context);
                          } else if (fromWhere == "FINANCE") {
                            dashPro.backSale();
                          } else if (fromWhere == "BM" || fromWhere == "GM") {
                            back(context);
                          } else if (fromWhere == "sale") {
                            back(context);
                          } else {
                            // hcDPro.backToPreviousScreen();
                          }
                        },
                        child: const Icon(Icons.arrow_back_ios_new,
                            size: 18, color: black1B1F),
                      ),
                      sizedBoxWT10,
                      Text_Widget(
                        text: 'Sale by Coupon',
                        fontSize: 16,
                        fontweight: wt600,
                        color: black1111,
                      ),
                    ],
                  ),
                  sizedBoxHT20,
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
                          flex: 4,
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
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    SizedBox(),
                                    // Container(
                                    //   width: 150,
                                    //   height: 35,
                                    //   decoration: BoxDecoration(
                                    //     color: yellowEB,
                                    //     borderRadius: BorderRadius.circular(16),
                                    //     boxShadow: [
                                    //       BoxShadow(
                                    //         color: grey.withOpacity(0.2),
                                    //         spreadRadius: 1,
                                    //         blurRadius: 4,
                                    //         offset: const Offset(0, 1),
                                    //       ),
                                    //     ],
                                    //   ),
                                    //   child: Center(
                                    //     child: Consumer<CashierProvider>(
                                    //         builder:
                                    //             (context58, casheirPro, child) {
                                    //       return InkWell(
                                    //         onTap: () async {
                                    //           DateTime? pickedDate =
                                    //               await showDatePicker(
                                    //             context: context,
                                    //             initialDate: DateTime.now(),
                                    //             firstDate: DateTime(2000),
                                    //             lastDate: DateTime.now(),
                                    //             builder: (context, child) {
                                    //               return Theme(
                                    //                 data: Theme.of(context).copyWith(
                                    //                     colorScheme:
                                    //                         ColorScheme.light(
                                    //                             primary:
                                    //                                 blue3F9D)),
                                    //                 child: child!,
                                    //               );
                                    //             },
                                    //           );
                                    //           if (pickedDate != null) {
                                    //             DateTime now = pickedDate;
                                    //             DateTime startOfDay = DateTime(
                                    //                 now.year,
                                    //                 now.month,
                                    //                 now.day);
                                    //             DateTime endOfDay = startOfDay
                                    //                 .add(Duration(days: 1));
                                    //             casheirPro
                                    //                 .setFilterDate(pickedDate);
                                    //             if (fromWhere == 'FINANCE') {
                                    //               casheirPro
                                    //                   .fetchCouponReportsByRouteHeadCashier(
                                    //                       startOfDay,
                                    //                       endOfDay,
                                    //                       '',
                                    //                       'FM');
                                    //             } else {
                                    //               casheirPro
                                    //                   .fetchCouponReportsByRoute2(
                                    //                       casheirPro
                                    //                               .searchStaffRoute[
                                    //                           0]
                                    //                       startOfDay,
                                    //                       endOfDay,
                                    //                       casheirPro
                                    //                           .searchStaffId,
                                    //                       routeSelected);
                                    //             }
                                    //           }
                                    //         },
                                    //         child: Container(
                                    //           padding:
                                    //               const EdgeInsets.symmetric(
                                    //                   vertical: 6,
                                    //                   horizontal: 12),
                                    //           width: 150,
                                    //           child: Center(
                                    //             child: Row(
                                    //               children: [
                                    //                 Icon(Icons.calendar_month),
                                    //                 SizedBox(
                                    //                   width: 5,
                                    //                 ),
                                    //                 Text(
                                    //                   casheirPro.showFilterDate,
                                    //                   style:
                                    //                       GoogleFonts.poppins(
                                    //                     fontSize: 14,
                                    //                     color: Colors.black,
                                    //                     fontWeight:
                                    //                         FontWeight.w400,
                                    //                   ),
                                    //                 ),
                                    //               ],
                                    //             ),
                                    //           ),
                                    //         ),
                                    //       );
                                    //     }),
                                    //   ),
                                    // ),
                                    Row(
                                      children: [
                                        Consumer<CashierProvider>(builder:
                                            (context, cashierPro, child) {
                                          return GestureDetector(
                                            onTap: () {
                                              print("wefjbvjrwnbg ");
                                              String dateText;
                                              if (cashierPro.showFilterDate !=
                                                  'Select Date') {
                                                dateText =
                                                    cashierPro.showFilterDate;
                                              } else {
                                                dateText =
                                                    DateFormat('dd-MM-yyyy')
                                                        .format(DateTime.now());
                                              }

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

                                              cashierPro.downloadSaleByCouponPDF(
                                                  cashierPro
                                                      .couponLeafWiseReportMap,
                                                  dateText,
                                                  routeNumber);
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
                                                "assets/images/vscode-icons_file-type-pdf2.png",
                                                scale: 4,
                                              )),
                                            ),
                                          );
                                        }),
                                        SizedBox(
                                          width: 15,
                                        ),
                                        Consumer<CashierProvider>(
                                            builder:
                                            (context, cashierPro, child) {
                                          return GestureDetector(
                                            onTap: () {
                                              String dateText;
                                              if (cashierPro.showFilterDate !=
                                                  'Select Date') {
                                                dateText =
                                                    cashierPro.showFilterDate;
                                              } else {
                                                dateText =
                                                    DateFormat('dd-MM-yyyy')
                                                        .format(DateTime.now());
                                              }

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

                                              cashierPro.downloadSaleByCouponExcel(
                                                  cashierPro
                                                      .couponLeafWiseReportMap,
                                                  dateText,
                                                  routeNumber);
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
                                    )
                                  ],
                                ),
                                SizedBox(
                                  height: 25,
                                ),
                                Expanded(child: buildCouponReportTable(context))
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
    });
  }

  Widget buildCouponReportTable(BuildContext context) {
    return Consumer<CashierProvider>(
      builder: (context, provider, child) {
        if (provider.couponLeafWiseReportMap.isEmpty) {
          return Center(
            child: Text(
              "No Data Found",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
          );
        }

        final List<CouponReportModelNew> couponList =
            provider.couponLeafWiseReportMap.values.toList();

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 50.0),
          child: Column(
            children: [
              buildCouponTableHeader(fromWhere),
              Expanded(
                child: ListView.builder(
                  itemCount: couponList.length,
                  itemBuilder: (context, index) {
                    final coupon = couponList[index];
                    final String key = "${coupon.couponName.toUpperCase()}_${coupon.unitPrice.toStringAsFixed(2)}";
                    return Column(
                      children: [
                        InkWell(
                          onTap: () {
                            provider.toggleCouponExpansion(index);
                          },
                          child: buildCouponTableRow(
                            context,
                            couponList[index],
                            index,
                            provider.expandedCouponIndex == index,
                            key,
                          ),
                        ),
                        if (provider.expandedCouponIndex == index)
                          buildExpandedDetails(couponList[index]),
                      ],
                    );
                  },
                ),
              )
            ],
          ),
        );
      },
    );
  }

  Widget buildExpandedDetails(CouponReportModelNew row) {
    return Container(
      color: Colors.blue.shade50,
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Sub-header
          Container(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
            decoration: BoxDecoration(
              color: Colors.blue.shade100,
              borderRadius: BorderRadius.circular(4),
            ),
            child: Row(
              children: const [
                Expanded(
                  flex: 3,
                  child: Text(
                    "Customer Name",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Text(
                    "Phone",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Text(
                    "Qty",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Text(
                    "Total",
                    textAlign: TextAlign.right,
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Text(
                    "Time",
                    textAlign: TextAlign.right,
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 4),
          // Bill details list
          ...row.billDetails.map((detail) {
            return Container(
              padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
              margin: const EdgeInsets.only(bottom: 2),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(4),
              ),
              child: Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: Text(
                      detail.customerName,
                      style: TextStyle(fontSize: 12),
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Text(
                      detail.customerPhone,
                      style: TextStyle(fontSize: 12),
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: Text(
                      detail.quantity.toString(),
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 12),
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Text(
                      detail.totalPrice.toStringAsFixed(2),
                      textAlign: TextAlign.right,
                      style: TextStyle(fontSize: 12),
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Text(
                      "${outputDateTimeFormat.format(detail.time)}",
                      textAlign: TextAlign.right,
                      style: TextStyle(fontSize: 12),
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

  Widget buildCouponTableRow(
    BuildContext context,
    CouponReportModelNew row,
    int index,
    bool isExpanded,
      String couponKey,
  ) {
    return Consumer<CashierProvider>(
        builder: (context, provider, child) {
          final bool alreadyEdited = provider.couponReceivedEditDone[couponKey] ?? false;
          final int? receivedQty = provider.couponReceivedQuantity[couponKey];
        return Container(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
          decoration: BoxDecoration(
            color: index % 2 == 0 ? Colors.grey.shade100 : Colors.white,
            border: Border(
              left: BorderSide(
                color: isExpanded ? Colors.blue : Colors.transparent,
                width: 3,
              ),
            ),
          ),
          child: Row(
            children: [
              Expanded(
                flex: 1,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("${index + 1}", textAlign: TextAlign.center),
                    SizedBox(width: 4),
                    Icon(
                      isExpanded ? Icons.expand_less : Icons.expand_more,
                      size: 16,
                      color: Colors.grey,
                    ),
                  ],
                ),
              ),
              Expanded(
                flex: 2,
                child: Text(row.couponName),
              ),
              Expanded(
                flex: 2,
                child: Text(
                  row.unitPrice.toStringAsFixed(2),
                  textAlign: TextAlign.right,
                ),
              ),
              Expanded(
                flex: 2,
                child: Text(
                  row.couponCount.toString(),
                  textAlign: TextAlign.center,
                ),
              ),
              Expanded(
                flex: 2,
                child: Text(
                  row.totalPrice.toStringAsFixed(2),
                  textAlign: TextAlign.right,
                ),
              ),
              // Received column
              Expanded(
                flex: 2,
                child: Text(
                  alreadyEdited ? (receivedQty?.toString() ?? '-') : '-',
                  textAlign: TextAlign.right,
                  style: TextStyle(
                    color: alreadyEdited ? Colors.green.shade700 : Colors.grey,
                    fontWeight: alreadyEdited ? FontWeight.w600 : FontWeight.normal,
                  ),
                ),
              ),

              if (fromWhere == "CASHIER")
                Expanded(
                  flex: 2,
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: provider.isRouteReportSelected
                        ? const SizedBox.shrink()
                        : alreadyEdited
                        ? const Icon(Icons.check_circle, color: Colors.green, size: 18)
                        : GestureDetector(
                      onTap: () {
                        if (provider.isCashSettled) {
                          showToast("Cashier already settled. Cannot edit.");
                          return;
                        }
                        _showReceivedEditDialog(
                          context,
                          provider,
                          row,
                          couponKey,
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.blue.shade600,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Text(
                          "Edit",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      }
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
                return Text_Widget(
                  text: cashierPro.searchStaffRoute.isNotEmpty
                      ? cashierPro.searchStaffRoute.join(',')
                      : '',
                  fontSize: 14,
                  fontweight: wt600,
                  color: black1111,
                );
              })
            ],
          ),
          sizedBoxHT10,
          _buildSalesByCardHeader(),
          sizedBoxHT10,
          fromWhere == "DASHBOARD" ||
                  fromWhere == "FINANCE" ||
                  fromWhere == "BM" ||
                  fromWhere == "GM"
              ? SizedBox()
              : fromWhere == "HC"
                  ? Consumer<HeadCashierMainProvider>(
                      builder: (context32, cashierPro, child) {
                      return _buildSalesmanCard(
                        cashierPro.isSearchingExecutive
                            ? 'Sales Executive'
                            : cashierPro.isSearchingSalesman
                                ? 'Salesman'
                                : cashierPro.isSearchingDriver
                                    ? 'Driver'
                                    : cashierPro.searchText, // default
                        cashierPro.selectedStaffName ?? '',
                        Colors.black,
                      );
                    })
                  : Consumer<CashierProvider>(
                      builder: (context32, cashierPro, child) {
                      return cashierPro.isRouteReportSelected
                          ? SizedBox()
                          : _buildSalesmanCard(
                              cashierPro.searchStaffType, // default
                              cashierPro.searchStaffName ?? '',
                              Colors.black,
                            );
                    }),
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
          Text(title,
              style: GoogleFonts.poppins(
                textStyle: TextStyle(
                  fontSize: 12,
                  fontWeight: wt500,
                  color: grey5454,
                ),
              )),
          sizedBoxHT3,
          Text(value,
              style: GoogleFonts.poppins(
                textStyle: TextStyle(
                  fontSize: 14,
                  fontWeight: wt500,
                  color: valueColor,
                ),
              )),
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
                    'Coupon Sale',
                    style: GoogleFonts.poppins(
                        textStyle: TextStyle(
                            fontSize: 14, fontWeight: wt600, color: black1111)),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 15),
          fromWhere == "HC"
              ? Consumer<HeadCashierMainProvider>(
                  builder: (context21, cashierPro, child) {
                    print("count......." +
                        cashierPro.totalSalesCouponCount.toString());
                    print("amount......." +
                        cashierPro.totalSalesCouponAmount.toString());
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildSummaryColumn(
                            '${cashierPro.totalSalesCouponCount}', 'Count'),
                        _buildSummaryColumn(
                            '${amountFormat(cashierPro.totalSalesCouponAmount)} AED',
                            'Payments'),
                      ],
                    );
                  },
                )
              : fromWhere == "FINANCE" || fromWhere == "BM" || fromWhere == "GM"
                  ? Consumer<CashierProvider>(
                      builder: (context21, cashierPro, child) {
                        print("count......." +
                            cashierPro.totalSalesCouponCount.toString());
                        print("amount......." +
                            cashierPro.totalSalesCouponAmount.toString());
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _buildSummaryColumn(
                                '${cashierPro.couponLeafWiseReportMap.values.toList().length}',
                                'Count'),
                            _buildSummaryColumn(
                                '${cashierPro.totalCouponQuantity.toStringAsFixed(0)}',
                                'Qty'),
                            _buildSummaryColumn(
                                '${cashierPro.totalCouponPrice.toStringAsFixed(2)}',
                                'Price'),
                            _buildSummaryColumn(
                                '${cashierPro.totalUniqueCustomers.toStringAsFixed(0)}',
                                'Customers'),
                          ],
                        );
                      },
                    )
                  : fromWhere == "sale"
                      ? Consumer<CashierProvider>(
                          builder: (context21, cashierPro, child) {
                          print("count cash.......PPPP  " +
                              cashierPro.totalSalesCouponCount.toString());
                          print("amount cash......." +
                              cashierPro.totalSalesCouponAmount.toString());
                          return Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              _buildSummaryColumn(
                                  '${cashierPro.couponLeafWiseReportMap.values.toList().length}',
                                  'Count'),
                              _buildSummaryColumn(
                                  '${cashierPro.totalCouponQuantity.toStringAsFixed(0)}',
                                  'Qty'),
                              _buildSummaryColumn(
                                  '${cashierPro.totalCouponPrice.toStringAsFixed(2)}',
                                  'Price'),
                              _buildSummaryColumn(
                                  '${cashierPro.totalUniqueCustomers.toStringAsFixed(0)}',
                                  'Customers'),
                              // _buildSummaryColumn('${amountFormat(cashierPro.totalSalesCouponAmount)} AED', 'Payments'),
                            ],
                          );
                        })
                      : Consumer<CashierProvider>(
                          builder: (context21, cashierPro, child) {
                          print("count cash..casher.....PPPP  " +
                              cashierPro.totalSalesCouponCount.toString());
                          print("amount cash......." +
                              cashierPro.totalSalesCouponAmount.toString());
                          print("amount cash.coponnnnnnn....casheir.." +
                              cashierPro.totalCouponPrice.toString());
                          return Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              _buildSummaryColumn(
                                  '${cashierPro.couponLeafWiseReportMap.values.toList().length}',
                                  'Count'),
                              _buildSummaryColumn(
                                  '${cashierPro.totalCouponQuantity.toStringAsFixed(0)}',
                                  'Qty'),
                              _buildSummaryColumn(
                                  '${cashierPro.totalCouponPrice.toStringAsFixed(2)}',
                                  'Price'),
                              _buildSummaryColumn(
                                  '${cashierPro.totalUniqueCustomers.toStringAsFixed(0)}',
                                  'Customers'),
                              // _buildSummaryColumn('${amountFormat(cashierPro.totalSalesCouponAmount)} AED', 'Payments'),
                            ],
                          );
                        }),
        ],
      ),
    );
  }

  Widget _buildSummaryColumn(String value, String label) {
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
                        )),
                    TextSpan(
                        text: ' AED',
                        style: GoogleFonts.poppins(
                          textStyle: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: grey5454,
                          ),
                        )),
                  ],
                ),
              )
            : Text(value,
                style: GoogleFonts.poppins(
                  textStyle: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                    color: violet13A2,
                  ),
                )),
        sizedBoxHT8,
        Text(label,
            style: GoogleFonts.poppins(
              textStyle: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: grey5454,
              ),
            )),
      ],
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

  Widget buildCouponTableHeader(String fromWhere) {
    return Container(
      color: Colors.blue.shade50,
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
      child: Row(
        children:  [
          Expanded(flex: 1, child: Text("SL", textAlign: TextAlign.center)),
          Expanded(flex: 2, child: Text("Coupon Name")), // Changed from 3 to 2
          Expanded(flex: 2, child: Text("Unit Price", textAlign: TextAlign.right)),
          Expanded(flex: 2, child: Text("Qty", textAlign: TextAlign.center)),
          Expanded(flex: 2, child: Text("Total", textAlign: TextAlign.right)),
          const Expanded(flex: 2, child: Text("Received Qt", textAlign: TextAlign.right)),
          if (fromWhere == "CASHIER")Expanded(flex: 2, child: Text("", textAlign: TextAlign.right)),
        ],
      ),
    );
  }
}


void _showReceivedEditDialog(
    BuildContext context,
    CashierProvider provider,
    CouponReportModelNew coupon,
    String couponKey,
    ) {
  final TextEditingController _ctrl = TextEditingController();
  bool _isLoading = false;

  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (dialogContext) {
      return StatefulBuilder(
        builder: (context, setState) {
          return AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Add Received Quantity",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 4),
                Text(
                  coupon.couponName,
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey.shade600,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Text("Total Qty: ",
                        style: TextStyle(
                            fontSize: 13, color: Colors.grey.shade700)),
                    Text(
                      coupon.couponCount.toString(),
                      style: const TextStyle(
                          fontSize: 13, fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _ctrl,
                  keyboardType: TextInputType.number,
                  autofocus: true,
                  decoration: InputDecoration(
                    labelText: "Received Quantity",
                    hintText: "Enter received count",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide:
                      BorderSide(color: Colors.blue.shade600, width: 1.5),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 10),
                  ),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed:
                _isLoading ? null : () => Navigator.pop(dialogContext),
                child: Text(
                  "Cancel",
                  style: TextStyle(color: Colors.grey.shade600),
                ),
              ),
              ElevatedButton(
                onPressed: _isLoading
                    ? null
                    : () async {
                  final int qty = int.tryParse(_ctrl.text.trim()) ?? 0;

                  setState(() => _isLoading = true);

                  await provider.saveCouponReceived(
                    context: context,
                    coupon: coupon,
                    couponKey: couponKey,
                    receivedQty: qty,
                    staffName: provider.searchStaffName ?? '',
                    staffId: provider.searchStaffId,
                  );

                  setState(() => _isLoading = false);
                  Navigator.pop(dialogContext);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue.shade600,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: _isLoading
                    ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 2,
                  ),
                )
                    : const Text(
                  "Save",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          );
        },
      );
    },
  );
}
