import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:universal_html/html.dart' as html;
import 'package:syncfusion_flutter_xlsio/xlsio.dart' as xlsio;
import '../../../Constants/SizedBox.dart';
import '../../../Constants/fontSize.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Constants/myColors.dart';
import '../../../Constants/my_functions.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';
import '../../Finance Manager(Web)/Controllers/dashboardScreenController.dart';
import '../../Finance Manager(Web)/Controllers/financeManagerMainProvider.dart';
import '../../Head Cashier/Controllers/HeadCashierMainProvider.dart';
import '../../Head Cashier/Controllers/headCashierDashboardScreenController.dart';
import '../Controllers/casher_controller.dart';

class TotalReceivedAmountForCashier extends StatelessWidget {
  String fromWhere;
  final bool isHeadCashier;
  TotalReceivedAmountForCashier({super.key,required this.fromWhere,this.isHeadCashier = false,});
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
        builder: (context,BoxConstraints constraints) {
          return Scaffold(
            backgroundColor: whiteFFFF,
            body: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                child:Column(
                  children: [
                    Row(
                      children: [
                        Consumer2<HeadCashierDashboardScreenProvider,DashboardScreenProvider>(
                            builder: (context21,hcDPro,dashPro,child) {
                              print("frome............"+fromWhere);
                              return InkWell(
                                onTap: () {
                                  if(fromWhere=="CASHIER"){
                                    back(context);
                                  }else if(fromWhere=="DASHBOARD"){
                                    print("print...........");
                                    hcDPro.backToPreviousScreen();
                                  }else if(fromWhere=="HC"){
                                    hcDPro.showBackHeadCashierInfoRc();
                                  }else if(fromWhere=="FINANCE"){
                                    dashPro.backSale();
                                  }else if(fromWhere=="BM") {
                                    back(context);
                                  }else if(fromWhere=="GM") {
                                    back(context);
                                  }else if(fromWhere=="sale"){
                                    back(context);
                                  }
                                  else{
                                    hcDPro.backToPreviousScreen();
                                  }
                                },
                                child: const Icon(Icons.arrow_back_ios_new, size: 18, color: black1B1F),
                              );
                            }
                        ),
                        sizedBoxWT10,
                        Text_Widget(
                          text: 'Total Received Amount',
                          fontSize: 16,
                          fontweight: wt600,
                          color: black1111,
                        ),
                        const Spacer(),
                        InkWell(
                          onTap: () {
                            List<Map<String, dynamic>> dataList = [];
                            if (fromWhere == "FINANCE" || fromWhere == "BM" || fromWhere == "GM") {
                              dataList = _mergeDuplicateCancelLostRows(
                                Provider.of<FinanaceManagerMainProvider>(context, listen: false).customersByCashReceivedList,
                              );
                            } else {
                              final cashierPro = Provider.of<CashierProvider>(context, listen: false);
                              dataList = [
                                ...cashierPro.customersByCashReceivedList,
                                ...cashierPro.couponReceivedList,
                              ];
                            }
                            if (dataList.isNotEmpty) {
                              _exportToExcel(context, dataList);
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('No data available to download')),
                              );
                            }
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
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

                          constraints.maxWidth>1000? Expanded(
                            flex: 1,
                            child: _buildSummarySection(),
                          ):_buildSummarySection(),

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
                                  Expanded(child: _buildMainTableSection(context))
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                )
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
              // Consumer<CashierProvider>(
              //     builder: (context32,cashierPro,child) {
              //       return Text_Widget(text: cashierPro.searchStaffRoute.isNotEmpty?cashierPro.searchStaffRoute.join(','):'',
              //         fontSize: 14,fontweight: wt600,color: black1111,);
              //     }
              // )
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
          _buildSalesByCardHeader(),
          sizedBoxHT10,
          fromWhere=="DASHBOARD"||fromWhere=="FINANCE"|| fromWhere=="BM"|| fromWhere=="GM"||fromWhere=="sale" ?
          SizedBox():
          Consumer<CashierProvider>(
              builder: (context32,cashierPro,child) {
                print("object "+ cashierPro.searchStaffName,);
                return isHeadCashier||cashierPro.isRouteReportSelected
                    ? const SizedBox.shrink() // Show empty SizedBox when headCashier is true
                    :  _buildSalesmanCard(cashierPro.searchStaffType, cashierPro.searchStaffName, Colors.black);
              }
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
              )
          ),
          sizedBoxHT3,
          Text(
              value,
              style:GoogleFonts.poppins(
                textStyle:  TextStyle(
                  fontSize: 14,
                  fontWeight: wt500,
                  color: valueColor,
                ),
              )
          ),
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
      padding: const EdgeInsets.only(top: 12,bottom: 12,left: 14,right: 14),
      child: Column(
        children: [
          fromWhere == "DASHBOARD" ||fromWhere == "sale"
              ? Consumer<HeadCashierMainProvider>(
            builder: (context, hcProvider, child) {
              return Text_Widget(
                text: "${amountFormat(
                    (hcProvider.totalSalesByCashAmount + hcProvider.totalSalesByCardAmount+hcProvider.totalSalesByOnlineAmount) - hcProvider.depositReturnedAmount.abs()
                )} AED",
                fontSize: 32,
                fontweight: wt800,
                color: greenCB00,
              );
            },
          ): fromWhere == "FINANCE" ||fromWhere == "BM"||fromWhere == "GM"
              ? Consumer<FinanaceManagerMainProvider>(
            builder: (context, hcProvider, child) {
              return Text_Widget(
                text: "${amountFormat(
                    (hcProvider.totalSalesByCashAmount + hcProvider.totalSalesByCardAmount+hcProvider.totalSalesByOnlineAmount) - hcProvider.depositReturnedAmount.abs()
                )} AED",
                fontSize: 32,
                fontweight: wt800,
                color: greenCB00,
              );
            },
          ): fromWhere == "HC"?
          Consumer<HeadCashierMainProvider>(
              builder: (context32,cashier,child) {
                return Text_Widget(
                  text: "${amountFormat(
                      cashier.cashReceived ?? 0.0
                  )} AED",
                  fontSize: 32,
                  fontweight: wt800,
                  color: greenCB00,
                );
              }
          ):
          Consumer<CashierProvider>(
              builder: (context32,cashier,child) {
                return Text_Widget(
                  text: "${amountFormat(
                      (cashier.totalSalesByCashAmount + cashier.totalSalesByCardAmount+cashier.totalSalesByOnlineAmount+cashier.couponReceivedCash) - cashier.depositReturnedAmount.abs()
                  )} AED",
                  fontSize: 32,
                  fontweight: wt800,
                  color: greenCB00,
                );
              }
          ),
          sizedBoxHT8,
          Text_Widget(
            text: "Total Received Amount",
            fontSize: 12,
            fontweight: wt500,
            color: grey5454,
          ),
        ],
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

  Widget _buildMainTableSection(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    return Column(
      children: [
        _buildTableHeader(),
        fromWhere == "FINANCE"||fromWhere=="BM"||fromWhere=='GM'?
        Expanded(
          child: Consumer<FinanaceManagerMainProvider>(
              builder: (context34,cashierPro,child) {
                final mergedList = _mergeDuplicateCancelLostRows(
                    cashierPro.customersByCashReceivedList);
                return mergedList.isNotEmpty?
                ListView.separated(
                  itemCount: mergedList.length,
                  separatorBuilder: (_, __) => const Divider(color: greyDADA, height: 1),
                  itemBuilder: (context, index) => _buildPaymentRow(mergedList[index],index),
                ):Container(
                  height: height/2,
                  alignment:Alignment.center,
                  child:  Text_Widget(
                    text: "No Data found",
                    fontSize: font14,
                    fontweight: wt500,
                    color: Colors.black,
                  ),
                );
              }
          ),
        ):
        Expanded(
          child: Consumer<CashierProvider>(
              builder: (context34,cashierPro,child) {
                final combinedList = [
                  ..._mergeDuplicateCancelLostRows(
                      cashierPro.customersByCashReceivedList),
                  ...cashierPro.couponReceivedList,
                ];
                return combinedList.isNotEmpty?
                ListView.separated(
                  itemCount: combinedList.length,
                  separatorBuilder: (_, __) => const Divider(color: greyDADA, height: 1),
                  itemBuilder: (context, index) =>
                      _buildPaymentRow(combinedList[index], index),
                ):Container(
                  height: height/2,
                  alignment:Alignment.center,
                  child:  Text_Widget(
                    text: "No Data found",
                    fontSize: font14,
                    fontweight: wt500,
                    color: Colors.black,
                  ),
                );
              }
          ),
        ),

      ],
    );
  }


  // Widget _buildMainTableSection(BuildContext context) {
  //   var height = MediaQuery.of(context).size.height;
  //   return LayoutBuilder(
  //     builder: (ctx, constraints) {
  //       return Column(
  //         children: [
  //           SingleChildScrollView(
  //             scrollDirection: Axis.horizontal,
  //             child: SizedBox(
  //               width: 1500,
  //               child: _buildTableHeader(),
  //             ),
  //           ),
  //           fromWhere == "FINANCE" || fromWhere == "BM" || fromWhere == 'GM'
  //               ? Expanded(
  //             child: Consumer<FinanaceManagerMainProvider>(
  //               builder: (context34, cashierPro, child) {
  //                 return cashierPro.customersByCashReceivedList.isNotEmpty
  //                     ? Scrollbar(
  //                   thumbVisibility: true,
  //                   child: SingleChildScrollView(
  //                     scrollDirection: Axis.horizontal,
  //                     child: SizedBox(
  //                       width: 1500,
  //                       height: constraints.maxHeight - 50,
  //                       child: ListView.separated(
  //                         itemCount: cashierPro.customersByCashReceivedList.length,
  //                         separatorBuilder: (_, __) => const Divider(color: greyDADA, height: 1),
  //                         itemBuilder: (context, index) => _buildPaymentRow(
  //                             cashierPro.customersByCashReceivedList[index], index),
  //                       ),
  //                     ),
  //                   ),
  //                 )
  //                     : Container(
  //                   height: height / 2,
  //                   alignment: Alignment.center,
  //                   child: Text_Widget(
  //                     text: "No Data found",
  //                     fontSize: font14,
  //                     fontweight: wt500,
  //                     color: Colors.black,
  //                   ),
  //                 );
  //               },
  //             ),
  //           )
  //               : Expanded(
  //             child: Consumer<CashierProvider>(
  //               builder: (context34, cashierPro, child) {
  //                 final combinedList = [
  //                   ...cashierPro.customersByCashReceivedList,
  //                   ...cashierPro.couponReceivedList,
  //                 ];
  //                 return combinedList.isNotEmpty
  //                     ? Scrollbar(
  //                   thumbVisibility: true,
  //                   child: SingleChildScrollView(
  //                     scrollDirection: Axis.horizontal,
  //                     child: SizedBox(
  //                       width: 1500,
  //                       height: constraints.maxHeight - 50,
  //                       child: ListView.separated(
  //                         itemCount: combinedList.length,
  //                         separatorBuilder: (_, __) => const Divider(color: greyDADA, height: 1),
  //                         itemBuilder: (context, index) =>
  //                             _buildPaymentRow(combinedList[index], index),
  //                       ),
  //                     ),
  //                   ),
  //                 )
  //                     : Container(
  //                   height: height / 2,
  //                   alignment: Alignment.center,
  //                   child: Text_Widget(
  //                     text: "No Data found",
  //                     fontSize: font14,
  //                     fontweight: wt500,
  //                     color: Colors.black,
  //                   ),
  //                 );
  //               },
  //             ),
  //           ),
  //         ],
  //       );
  //     },
  //   );
  // }
  Widget _buildTableHeader() {
    final headers = [
      'SL No.',
      'Customer Name',
      'Mobile number',
      'Route',
      'Customer Code',
      'Product',
      'Price',
      'Qty',
      'Online',
      'Cash',
      'Card',
      'Coupon',
      // 'FOC',
      // 'M-FOC',
      'Total',
      'Time'
    ];

    // Adjusted flex for better spacing
    final flexMap = {
      'SL No.': 0.7,
      'Customer Name': 2.0,
      'Mobile number': 1.6,
      'Route': 1.5,
      'Customer Code': 1.5,
      'Product': 2.8,
      'Price': 1.0,
      'Qty': 0.9,
      'Online': 1.1,
      'Cash': 1.1,
      'Card': 1.1,
      'Coupon': 1.1,
      // 'FOC': 1.1,
      // 'M-FOC': 1.1,
      'Total': 1.2,
      'Time': 1.2,
    };

    return Container(
      width: double.infinity,
      color: blueF3FF,
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
      child: Row(
        children: headers.map((header) {
          return Expanded(
            flex: (flexMap[header]! * 10).toInt(),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6.0), // space between columns
              child: Align(
                alignment: (header == 'Customer Name' || header == 'Product')
                    ? Alignment.centerLeft
                    : Alignment.center,
                child: Text(
                  header,
                  style: GoogleFonts.poppins(
                    textStyle: const TextStyle(
                      fontSize: 14,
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

  double _safeDouble(dynamic val) {
    if (val == null) return 0.0;
    if (val is num) return val.toDouble();
    return double.tryParse(val.toString()) ?? 0.0;
  }

  String _safeQty(dynamic val) {
    if (val == null) return '0';
    if (val is int) return val.toString();
    if (val is double) {
      return val == val.roundToDouble() ? val.toInt().toString() : val.toString();
    }
    final n = num.tryParse(val.toString());
    if (n != null) {
      return n == n.roundToDouble() ? n.toInt().toString() : n.toString();
    }
    return val.toString();
  }

  List<Map<String, dynamic>> _mergeDuplicateCancelLostRows(
      List<Map<String, dynamic>> list) {
    final List<Map<String, dynamic>> mergedList = [];
    final Map<String, int> anyRowIndexById = {};
    final Map<String, int> serviceRowIndexById = {};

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
            _safeDouble(ep['price']) == _safeDouble(np['price']) &&
            _safeQty(ep['qty']) == _safeQty(np['qty']));
        if (!alreadyExists) {
          existingProducts.add(np);
        }
      }

      existing['products'] = existingProducts;
      final double oldAmt = _safeDouble(existing['totalAmount']);
      final double newAmt = _safeDouble(source['totalAmount']);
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
      final bool isServiceRow = billId.isEmpty;
      final String custId = resolveCustKey(item);

      if (custId.isEmpty) {
        mergedList.add(item);
        continue;
      }

      if (!isServiceRow) {
        // Normal BILLS row: only merge if a SERVICE_AGREEMENTS row for same custId came earlier
        if (serviceRowIndexById.containsKey(custId)) {
          mergeInto(serviceRowIndexById[custId]!, item);
          serviceRowIndexById.remove(custId);
        } else {
          anyRowIndexById[custId] = mergedList.length;
          mergedList.add(Map<String, dynamic>.from(item));
        }
        continue;
      }

      // SERVICE_AGREEMENTS row: merge into existing BILLS or SERVICE_AGREEMENTS row for same custId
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

  Widget _buildPaymentRow(Map<String, dynamic> row, int index) {

    List<Map<String, dynamic>> productList = [];
    if (row['products'] != null && row['products'] is List) {
      productList = List<Map<String, dynamic>>.from(row['products']);
    }
    if (productList.isEmpty) {
      productList.add({'productName': '', 'price': 0.0, 'qty': 0, 'category': ''});
    }

    final flexMap = {
      'SL No.': 0.7, 'Customer Name': 2.0, 'Mobile number': 1.6,'Route': 1.5,
      'Customer Code': 1.5, 'Product': 2.8, 'Price': 1.0, 'Qty': 0.9,
      'Online': 1.1, 'Cash': 1.1, 'Card': 1.1, 'Coupon': 1.1, 'Total': 1.2, 'Time': 1.2,
    };

    final double totalCash = ((row['by cash'] ?? 0) as num).toDouble();
    final double totalCard = ((row['by card'] ?? 0) as num).toDouble();
    final double totalOnline = ((row['by online'] ?? 0) as num).toDouble();
    final double byCoupon = ((row['by coupon'] ?? 0) as num).toDouble();

    // ✅ Step 1: Sum all CouponBook product totals
    final double couponBookTotal = productList.fold(0.0, (sum, p) {
      final cat = (p['category'] ?? '').toString().toLowerCase();
      if (cat != 'couponbook') return sum;
      return sum +
          ((p['price'] ?? 0) as num).toDouble() *
              ((p['qty'] ?? 0) as num).toDouble();
    });

    // ✅ Step 2: Figure out how much of coupon book was covered by cash vs card
    final double couponBookCashCovered =
    couponBookTotal <= totalCash ? couponBookTotal : totalCash;
    final double couponBookCardCovered = couponBookTotal - couponBookCashCovered;
    final double couponBookOnlineCovered =
    (couponBookTotal - couponBookCashCovered - couponBookCardCovered).clamp(0.0, totalOnline);

    // ✅ Step 3: Remaining cash/card after coupon book
    final double remainingCash = totalCash - couponBookCashCovered;
    final double remainingCard = totalCard - couponBookCardCovered;
    final double remainingOnline = totalOnline - couponBookOnlineCovered;

    // ✅ NEW: Calculate total of Deposit rows to reserve from cash
    final double depositTotal = productList.fold(0.0, (sum, p) {
      final cat = (p['category'] ?? '').toString().toLowerCase();
      if (cat != 'five gallon deposit' &&
          cat != 'five gallon bottle(lost)' &&
          cat != 'five gallon deposit(lost)') return sum;
      return sum +
          ((p['price'] ?? 0) as num).toDouble().abs() *
              ((p['qty'] ?? 0) as num).toDouble();
    });

    // // ✅ NEW: Cash reserved for deposit (deposit is always paid by cash)
    // final double depositCashReserved = depositTotal <= remainingCash ? depositTotal : remainingCash;
    //
    // // ✅ NEW: Remaining cash/card after deposit is reserved
    // final double cashAfterDeposit = remainingCash - depositCashReserved;
    // final double cardAfterDeposit = remainingCard;


    // ✅ NEW: Cash reserved for deposit (deposit is always paid by cash)
    final double depositCashReserved = depositTotal <= remainingCash ? depositTotal : remainingCash;

    final double depositRemainingAfterCash = depositTotal - depositCashReserved;
    final double depositCardReserved =
    depositRemainingAfterCash <= remainingCard ? depositRemainingAfterCash : remainingCard;
    final double depositRemainingAfterCard = depositRemainingAfterCash - depositCardReserved;
    final double depositOnlineReserved =
    depositRemainingAfterCard <= remainingOnline ? depositRemainingAfterCard : remainingOnline;

    // ✅ NEW: Remaining cash/card after deposit is reserved
    final double cashAfterDeposit = remainingCash - depositCashReserved;
    final double cardAfterDeposit = remainingCard - depositCardReserved;
    final double onlineAfterDeposit = remainingOnline - depositOnlineReserved;



    // ✅ Step 4: Total of regular products (Water, etc.) excluding deposit, coupon, couponbook
    final double otherProductsTotal = productList.fold(0.0, (sum, p) {
      final cat = (p['category'] ?? '').toString().toLowerCase();
      if (cat == 'coupon' ||
          cat == 'couponbook' ||
          cat == 'five gallon deposit' ||
          cat == 'five gallon bottle(lost)' ||
          cat == 'five gallon deposit(lost)') return sum;
      return sum +
          ((p['price'] ?? 0) as num).toDouble() *
              ((p['qty'] ?? 0) as num).toDouble();
    });

    final bool hasCouponProductRows = productList.any(
          (p) => (p['category'] ?? '').toString().toLowerCase() == 'coupon',
    );

    return Column(
      children: List.generate(productList.length, (i) {
        final product = productList[i];
        final cat = (product['category'] ?? '').toString().toLowerCase();

        final bool isCouponRow = cat == 'coupon';
        final bool isCouponBookRow = cat == 'couponbook';
        final bool isDepositRow = cat == 'five gallon deposit' ||
            cat == 'five gallon bottle(lost)' ||
            cat == 'five gallon deposit(lost)';
        final bool isCouponMissingRow = cat == 'coupon_missing';
        final double productTotal =
            ((product['price'] ?? 0) as num).toDouble().abs() *
                ((product['qty'] ?? 0) as num).toDouble();

        double cashShare;
        double cardShare;

        if (isCouponBookRow) {
          // CouponBook: always full price as cash
          cashShare = productTotal;
          cardShare = 0.0;
        } else if (isDepositRow) {
          // ✅ NEW: Deposit always paid by cash, never by coupon
          // cashShare = productTotal;
          // cardShare = 0.0;
          cashShare = depositTotal > 0 ? depositCashReserved * (productTotal / depositTotal) : 0.0;
          cardShare = depositTotal > 0 ? depositCardReserved * (productTotal / depositTotal) : 0.0;
        }else if (isCouponMissingRow) {
          cashShare = productTotal;
          cardShare = 0.0;
        }  else if (isCouponRow) {
          cashShare = 0.0;
          cardShare = 0.0;
        } else {
          final bool isWaterRow = cat == 'water';


          if (!hasCouponProductRows && byCoupon > 0 && isWaterRow) {
            cashShare = cashAfterDeposit;
            cardShare = cardAfterDeposit;
          }
          else {
            // ✅ Other products (500ml etc): proportional from cashAfterDeposit
            final double waterTotal = !hasCouponProductRows && byCoupon > 0
                ? productList.fold(0.0, (s, p) {
              if ((p['category'] ?? '').toString().toLowerCase() != 'water') return s;
              return s + ((p['price'] ?? 0) as num).toDouble() *
                  ((p['qty'] ?? 0) as num).toDouble();
            })
                : 0.0;
            final double nonWaterOtherTotal = otherProductsTotal - waterTotal;

            cashShare = nonWaterOtherTotal > 0
                ? cashAfterDeposit * (productTotal / nonWaterOtherTotal)
                : cashAfterDeposit;
            cardShare = nonWaterOtherTotal > 0
                ? cardAfterDeposit * (productTotal / nonWaterOtherTotal)
                : 0.0;

            cashShare = cashShare.clamp(0.0, productTotal);
            cardShare = cardShare.clamp(0.0, productTotal - cashShare);
          }
        }
        double couponColValue;
        if (isCouponBookRow) {
          couponColValue = 0.0;
        } else if (isCouponRow) {
          couponColValue = productTotal;
        } else if (isDepositRow) {
          // ✅ NEW: Deposit never shows coupon
          couponColValue = 0.0;
        }  else if (isCouponMissingRow) {
          couponColValue = 0.0;
        } else if (!hasCouponProductRows && byCoupon > 0) {
          final bool isWaterRow = cat == 'water';
          couponColValue = isWaterRow ? byCoupon.clamp(0.0, productTotal) : 0.0;
        }else {
          couponColValue = 0.0;
        }

        final double onlineShare = _calculateOnlineShare(
          productList: productList,
          productTotal: productTotal,
          cat: cat,
          isCouponRow: isCouponRow,
          isCouponBookRow: isCouponBookRow,
          isDepositRow: isDepositRow,
          isCouponMissingRow: isCouponMissingRow,
          hasCouponProductRows: hasCouponProductRows,
          byCoupon: byCoupon,
          couponBookTotal: couponBookTotal,
          couponBookOnlineCovered: couponBookOnlineCovered,
          depositTotal: depositTotal,
          depositOnlineReserved: depositOnlineReserved,
          otherProductsTotal: otherProductsTotal,
          onlineAfterDeposit: onlineAfterDeposit,
        );

        return Container(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
          decoration: const BoxDecoration(
            border: Border(bottom: BorderSide(color: Color(0xFFE0E0E0))),
          ),
          child: Row(
            children: [
              _buildCell('${i == 0 ? index + 1 : ''}', flexMap['SL No.']!),
              _buildCell(i == 0 ? (row['customer name'] ?? '') : '', flexMap['Customer Name']!, alignLeft: true),
              _buildCell(i == 0 ? (row['customer phone'] ?? '') : '', flexMap['Mobile number']!),
              _buildCell(i == 0 ? (row['route'] ?? '') : '', flexMap['Route']!),
              _buildCell(i == 0 ? (((row['customer code'] ?? row['CUSTOMER_CODE'] ?? '').toString().trim().isNotEmpty) ? (row['customer code'] ?? row['CUSTOMER_CODE']).toString().trim() : '-') : '', flexMap['Customer Code']!),
              _buildCell(product['productName'] ?? '', flexMap['Product']!, alignLeft: true),
              _buildCell(((product['price'] ?? 0) as num).toDouble().toStringAsFixed(2), flexMap['Price']!),
              _buildCell((product['qty'] ?? 0).toString(), flexMap['Qty']!),
              _buildCell(onlineShare > 0 ? '${onlineShare.toStringAsFixed(2)} ' : '0.00', flexMap['Online']!),   // ★ NEW
              _buildCell(cashShare > 0 ? '${cashShare.toStringAsFixed(2)} AED' : '0.00', flexMap['Cash']!),
              _buildCell(cardShare > 0 ? '${cardShare.toStringAsFixed(2)} AED' : '0.00', flexMap['Card']!),
              _buildCell(couponColValue > 0 ? '${couponColValue.toStringAsFixed(2)} AED' : '0.00', flexMap['Coupon']!),
              _buildCell(i == 0 ? '${(row['totalAmount'] ?? 0).toStringAsFixed(2)} AED' : '', flexMap['Total']!),
              _buildCell(i == 0 ? _formatTime(row['time'] ?? row['ADDED_BY_DATE']) : '', flexMap['Time']!),
            ],
          ),
        );
      }),
    );
  }
  double _calculateOnlineShare({
    required List<Map<String, dynamic>> productList,
    required double productTotal,
    required String cat,
    required bool isCouponRow,
    required bool isCouponBookRow,
    required bool isDepositRow,
    required bool isCouponMissingRow,
    required bool hasCouponProductRows,
    required double byCoupon,
    required double couponBookTotal,
    required double couponBookOnlineCovered,
    required double depositTotal,
    required double depositOnlineReserved,
    required double otherProductsTotal,
    required double onlineAfterDeposit,
  }) {
    if (onlineAfterDeposit <= 0 && couponBookOnlineCovered <= 0 && depositOnlineReserved <= 0) {
      return 0.0;
    }
    if (isCouponBookRow) {
      return couponBookTotal > 0 ? couponBookOnlineCovered * (productTotal / couponBookTotal) : 0.0;
    }
    if (isDepositRow) {
      return depositTotal > 0 ? depositOnlineReserved * (productTotal / depositTotal) : 0.0;
    }
    if (isCouponMissingRow || isCouponRow) {
      return 0.0;
    }
    final bool isWaterRow = cat == 'water';
    final double waterTotal = !hasCouponProductRows && byCoupon > 0
        ? productList.fold(0.0, (s, p) {
            if ((p['category'] ?? '').toString().toLowerCase() != 'water') return s;
            return s +
                ((p['price'] ?? 0) as num).toDouble() *
                    ((p['qty'] ?? 0) as num).toDouble();
          })
        : 0.0;
    final double nonWaterOtherTotal = otherProductsTotal - waterTotal;

    if (!hasCouponProductRows && byCoupon > 0 && isWaterRow) {
      final double excessOnlineForWater =
          (onlineAfterDeposit - nonWaterOtherTotal).clamp(0.0, onlineAfterDeposit);
      return waterTotal > 0
          ? (excessOnlineForWater * (productTotal / waterTotal)).clamp(0.0, productTotal)
          : 0.0;
    }
    return nonWaterOtherTotal > 0
        ? (onlineAfterDeposit * (productTotal / nonWaterOtherTotal)).clamp(0.0, productTotal)
        : 0.0;
  }

  String _formatTime(dynamic timeVal) {
    if (timeVal == null) return '';
    final unwrapped = timeVal is Map ? timeVal['value'] : timeVal;
    if (unwrapped == null) return '';
    if (unwrapped is DateTime) {
      return outputTimeFormat.format(unwrapped.toLocal());
    }
    if (unwrapped.runtimeType.toString() == 'Timestamp') {
      try {
        final dt = (unwrapped as dynamic).toDate() as DateTime;
        return outputTimeFormat.format(dt.toLocal());
      } catch (_) {}
    }
    final str = unwrapped.toString().trim();
    if (str.isEmpty) return '';
    final parsed = DateTime.tryParse(str);
    if (parsed != null) {
      return outputTimeFormat.format(parsed.toLocal());
    }
    return str;
  }

  Widget _buildCell(String text, double flex,
      {bool alignLeft = false, double fontSize = 13}) {
    return Expanded(
      flex: (flex * 10).toInt(),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6.0), // spacing between columns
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

  Future<void> _exportToExcel(BuildContext context, List<Map<String, dynamic>> dataList) async {
    final workbook = xlsio.Workbook();
    final sheet = workbook.worksheets[0];
    sheet.name = "Received Amount Report";

    final headers = [
      'SL No.',
      'Customer Name',
      'Mobile number',
      'Route',
      'Customer Code',
      'Product',
      'Price',
      'Qty',
      'Online',
      'Cash',
      'Card',
      'Coupon',
      'Total',
      'Time'
    ];

    // Main Heading (Merged and Centered)
    sheet.getRangeByIndex(1, 1, 1, headers.length).merge();
    final mainHeading = sheet.getRangeByIndex(1, 1);
    mainHeading.setText('Total Received Amount Report');
    mainHeading.cellStyle.fontSize = 18;
    mainHeading.cellStyle.bold = true;
    mainHeading.cellStyle.hAlign = xlsio.HAlignType.center;

    // Header Row in Bold
    for (int i = 0; i < headers.length; i++) {
      final cell = sheet.getRangeByIndex(2, i + 1);
      cell.setText(headers[i]);
      cell.cellStyle.bold = true;
      cell.cellStyle.backColor = '#D9EAF7';
      cell.cellStyle.hAlign = xlsio.HAlignType.center;
      sheet.setColumnWidthInPixels(i + 1, 150);
    }

    int rowIndex = 3;
    int slNo = 1;

    for (int index = 0; index < dataList.length; index++) {
      final row = dataList[index];

      List<Map<String, dynamic>> productList = [];
      if (row['products'] != null && row['products'] is List) {
        productList = List<Map<String, dynamic>>.from(row['products']);
      }
      if (productList.isEmpty) {
        productList.add({'productName': '', 'price': 0.0, 'qty': 0, 'category': ''});
      }

      final double totalCash = ((row['by cash'] ?? 0) as num).toDouble();
      final double totalCard = ((row['by card'] ?? 0) as num).toDouble();
      final double totalOnline = ((row['by online'] ?? 0) as num).toDouble();
      final double byCoupon = ((row['by coupon'] ?? 0) as num).toDouble();

      // ✅ Step 1: Sum all CouponBook product totals
      final double couponBookTotal = productList.fold(0.0, (sum, p) {
        final cat = (p['category'] ?? '').toString().toLowerCase();
        if (cat != 'couponbook') return sum;
        return sum +
            ((p['price'] ?? 0) as num).toDouble() *
                ((p['qty'] ?? 0) as num).toDouble();
      });

      // ✅ Step 2: Figure out how much of coupon book was covered by cash vs card
      final double couponBookCashCovered =
      couponBookTotal <= totalCash ? couponBookTotal : totalCash;
      final double couponBookCardCovered = couponBookTotal - couponBookCashCovered;
      final double couponBookOnlineCovered =
      (couponBookTotal - couponBookCashCovered - couponBookCardCovered).clamp(0.0, totalOnline);

      // ✅ Step 3: Remaining cash/card after coupon book
      final double remainingCash = totalCash - couponBookCashCovered;
      final double remainingCard = totalCard - couponBookCardCovered;
      final double remainingOnline = totalOnline - couponBookOnlineCovered;

      // ✅ NEW: Calculate total of Deposit rows to reserve from cash
      final double depositTotal = productList.fold(0.0, (sum, p) {
        final cat = (p['category'] ?? '').toString().toLowerCase();
        if (cat != 'five gallon deposit' &&
            cat != 'five gallon bottle(lost)' &&
            cat != 'five gallon deposit(lost)') return sum;
        return sum +
            ((p['price'] ?? 0) as num).toDouble().abs() *
                ((p['qty'] ?? 0) as num).toDouble();
      });

      // // ✅ NEW: Cash reserved for deposit (deposit is always paid by cash)
      // final double depositCashReserved = depositTotal <= remainingCash ? depositTotal : remainingCash;
      //
      // // ✅ NEW: Remaining cash/card after deposit is reserved
      // final double cashAfterDeposit = remainingCash - depositCashReserved;
      // final double cardAfterDeposit = remainingCard;



      // ✅ NEW: Cash reserved for deposit (deposit is always paid by cash)
      final double depositCashReserved = depositTotal <= remainingCash ? depositTotal : remainingCash;
      final double depositRemainingAfterCash = depositTotal - depositCashReserved;
      final double depositCardReserved =
      depositRemainingAfterCash <= remainingCard ? depositRemainingAfterCash : remainingCard;
      final double depositRemainingAfterCard = depositRemainingAfterCash - depositCardReserved;
      final double depositOnlineReserved =
      depositRemainingAfterCard <= remainingOnline ? depositRemainingAfterCard : remainingOnline;
      // ✅ NEW: Remaining cash/card after deposit is reserved
      final double cashAfterDeposit = remainingCash - depositCashReserved;
      final double cardAfterDeposit = remainingCard - depositCardReserved;
      final double onlineAfterDeposit = remainingOnline - depositOnlineReserved;
      // ✅ Step 4: Total of regular products (Water, etc.) excluding deposit, coupon, couponbook




      final double otherProductsTotal = productList.fold(0.0, (sum, p) {
        final cat = (p['category'] ?? '').toString().toLowerCase();
        if (cat == 'coupon' ||
            cat == 'couponbook' ||
            cat == 'five gallon deposit' ||
            cat == 'five gallon bottle(lost)' ||
            cat == 'five gallon deposit(lost)') return sum;
        return sum +
            ((p['price'] ?? 0) as num).toDouble() *
                ((p['qty'] ?? 0) as num).toDouble();
      });

      final bool hasCouponProductRows = productList.any(
            (p) => (p['category'] ?? '').toString().toLowerCase() == 'coupon',
      );

      for (int i = 0; i < productList.length; i++) {
        final product = productList[i];
        final cat = (product['category'] ?? '').toString().toLowerCase();

        final bool isCouponRow = cat == 'coupon';
        final bool isCouponBookRow = cat == 'couponbook';
        final bool isDepositRow = cat == 'five gallon deposit' ||
            cat == 'five gallon bottle(lost)' ||
            cat == 'five gallon deposit(lost)';
        final bool isCouponMissingRow = cat == 'coupon_missing';
        final double productTotal =
            ((product['price'] ?? 0) as num).toDouble().abs() *
                ((product['qty'] ?? 0) as num).toDouble();

        double cashShare;
        double cardShare;

        if (isCouponBookRow) {
          cashShare = productTotal;
          cardShare = 0.0;
        } else if (isDepositRow) {
          cashShare = productTotal;
          cardShare = 0.0;
        } else if (isCouponMissingRow) {
          cashShare = productTotal;
          cardShare = 0.0;
        } else if (isCouponRow) {
          cashShare = 0.0;
          cardShare = 0.0;
        } else {
          final bool isWaterRow = cat == 'water';

          if (!hasCouponProductRows && byCoupon > 0 && isWaterRow) {
            cashShare = cashAfterDeposit;
            cardShare = cardAfterDeposit;
          } else {
            final double waterTotal = !hasCouponProductRows && byCoupon > 0
                ? productList.fold(0.0, (s, p) {
              if ((p['category'] ?? '').toString().toLowerCase() != 'water') return s;
              return s + ((p['price'] ?? 0) as num).toDouble() *
                  ((p['qty'] ?? 0) as num).toDouble();
            })
                : 0.0;
            final double nonWaterOtherTotal = otherProductsTotal - waterTotal;

            cashShare = nonWaterOtherTotal > 0
                ? cashAfterDeposit * (productTotal / nonWaterOtherTotal)
                : cashAfterDeposit;
            cardShare = nonWaterOtherTotal > 0
                ? cardAfterDeposit * (productTotal / nonWaterOtherTotal)
                : 0.0;

            cashShare = cashShare.clamp(0.0, productTotal);
            cardShare = cardShare.clamp(0.0, productTotal - cashShare);
          }
        }

        double couponColValue;
        if (isCouponBookRow) {
          couponColValue = 0.0;
        } else if (isCouponRow) {
          couponColValue = productTotal;
        } else if (isDepositRow) {
          cashShare = depositTotal > 0 ? depositCashReserved * (productTotal / depositTotal) : 0.0;
          cardShare = depositTotal > 0 ? depositCardReserved * (productTotal / depositTotal) : 0.0;
          couponColValue = 0.0;
          couponColValue = 0.0;
        } else if (isCouponMissingRow) {
          couponColValue = 0.0;
        } else if (!hasCouponProductRows && byCoupon > 0) {
          final bool isWaterRow = cat == 'water';
          couponColValue = isWaterRow ? byCoupon.clamp(0.0, productTotal) : 0.0;
        } else {
          couponColValue = 0.0;
        }

        final double onlineShare = _calculateOnlineShare(
          productList: productList,
          productTotal: productTotal,
          cat: cat,
          isCouponRow: isCouponRow,
          isCouponBookRow: isCouponBookRow,
          isDepositRow: isDepositRow,
          isCouponMissingRow: isCouponMissingRow,
          hasCouponProductRows: hasCouponProductRows,
          byCoupon: byCoupon,
          couponBookTotal: couponBookTotal,
          couponBookOnlineCovered: couponBookOnlineCovered,
          depositTotal: depositTotal,
          depositOnlineReserved: depositOnlineReserved,
          otherProductsTotal: otherProductsTotal,
          onlineAfterDeposit: onlineAfterDeposit,
        );

        final timeStr = i == 0 ? _formatTime(row['time'] ?? row['ADDED_BY_DATE']) : '';

        // Write row data to excel sheet
        sheet.getRangeByIndex(rowIndex, 1).setText(i == 0 ? '$slNo' : '');
        sheet.getRangeByIndex(rowIndex, 2).setText(i == 0 ? (row['customer name'] ?? '').toString() : '');
        sheet.getRangeByIndex(rowIndex, 3).setText(i == 0 ? (row['customer phone'] ?? '').toString() : '');
        sheet.getRangeByIndex(rowIndex, 4).setText(i == 0 ? (row['route'] ?? '').toString() : '');
        sheet.getRangeByIndex(rowIndex, 5).setText(i == 0 ? (((row['customer code'] ?? row['CUSTOMER_CODE'] ?? '').toString().trim().isNotEmpty) ? (row['customer code'] ?? row['CUSTOMER_CODE']).toString().trim() : '-') : '');
        sheet.getRangeByIndex(rowIndex, 6).setText((product['productName'] ?? '').toString());
        sheet.getRangeByIndex(rowIndex, 7).setNumber(((product['price'] ?? 0) as num).toDouble());
        sheet.getRangeByIndex(rowIndex, 8).setNumber(((product['qty'] ?? 0) as num).toDouble());
        sheet.getRangeByIndex(rowIndex, 9).setNumber(onlineShare);   // ★ NEW — Online
        sheet.getRangeByIndex(rowIndex, 10).setNumber(cashShare);
        sheet.getRangeByIndex(rowIndex, 11).setNumber(cardShare);
        sheet.getRangeByIndex(rowIndex, 12).setNumber(couponColValue);
        sheet.getRangeByIndex(rowIndex, 13).setText(i == 0 ? (row['totalAmount'] ?? 0).toStringAsFixed(2) : '');
        sheet.getRangeByIndex(rowIndex, 14).setText(timeStr);

        for (int col = 1; col <= headers.length; col++) {
          final cell = sheet.getRangeByIndex(rowIndex, col);
          cell.cellStyle.hAlign = xlsio.HAlignType.center;
          cell.cellStyle.vAlign = xlsio.VAlignType.center;
        }

        rowIndex++;
      }
      slNo++;
    }

    final bytes = workbook.saveAsStream();
    workbook.dispose();

    final blob = html.Blob([bytes]);
    final url = html.Url.createObjectUrlFromBlob(blob);

    html.AnchorElement(href: url)
      ..setAttribute('download', 'Total_Received_Amount_Report.xlsx')
      ..click();

    html.Url.revokeObjectUrl(url);
  }
}
