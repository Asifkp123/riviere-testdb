import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/Controllers/dashboardScreenController.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/DashboardScreen/widgets/statCard.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/DashboardScreen/widgets/totalAmountCard.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/my_functions.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Cashier(Web)/Controllers/casher_controller.dart';
import '../../../../Cashier(Web)/Views/corporate_ customers_for_cashier.dart';
import '../../../../Cashier(Web)/Views/coupon_book_sale_details_for_cashier.dart';
import '../../../../Cashier(Web)/Views/coupon_book_sale_for_cashier.dart';
import '../../../../Cashier(Web)/Views/penalty_for_cashier.dart';
import '../../../../Cashier(Web)/Views/regionSalesReport.dart';
import '../../../../Cashier(Web)/Views/sales_by_card_for_cashier.dart';
import '../../../../Cashier(Web)/Views/sales_by_cash_for_cashier.dart';
import '../../../../Cashier(Web)/Views/sales_by_creditCustomers.dart';
import '../../../../Cashier(Web)/Views/total_recieved_amount_for_cashier.dart';
import '../../../../Cashier(Web)/Views/total_sales_amount_for_cashier.dart';
import '../../../../Head Cashier/Controllers/headCashierDashboardScreenController.dart';
import '../../../../Head Cashier/views/DashboardScreen/widgets/statCard.dart';
import '../../../../Head Cashier/views/DashboardScreen/widgets/totalAmountCard.dart';
import '../../../Controllers/financeManagerMainProvider.dart';

class StatsGrid extends StatefulWidget {
  String fromWhere;
  DateTime selectedDate;
  String selectedRegionId;
  DateTime? endDate;
  StatsGrid({
    super.key,
    required this.fromWhere,
    required this.selectedDate,
    required this.selectedRegionId,
    this.endDate,
  });

  @override
  State<StatsGrid> createState() => _StatsGridState();
}

class _StatsGridState extends State<StatsGrid> {
  Future<void> _showLoadingAndExecute(
      BuildContext context, Future<void> Function() action) async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) {
        return Center(
          child: Image.asset('assets/loading.gif'),
        );
      },
    );
    try {
      await action();
    } catch (e) {
      print("Error during fetch operation: $e");
    } finally {
      if (context.mounted) {
        Navigator.of(context).pop();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    DashboardScreenProvider headProvider =
        Provider.of<DashboardScreenProvider>(context);
    return Consumer<DashboardScreenProvider>(
        builder: (context2, value2, child) {
      return Consumer<FinanaceManagerMainProvider>(
        builder: (context, provider, child) {
          print("UI Coupon Amount: ${provider.totalCouponBookSaleAmount}");
          print(widget.fromWhere);
          double totalReceivedAmount = (provider.totalSalesByCashAmount +
                  provider.totalSalesByCardAmount + provider.totalSalesByOnlineAmount+
                  provider.couponReceivedCash) -
              provider.depositReturnedAmount.abs();
          return SingleChildScrollView(
            child: Column(
              children: [
                if (widget.fromWhere == "BM") ...[
                  Consumer<HeadCashierDashboardScreenProvider>(
                    builder: (context, cashierMainPro, child) {
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                              child: StatusCard(
                                  title: 'Total Routes',
                                  count: cashierMainPro.totalRouteCount)),
                          sizedBoxWT15,
                          Expanded(
                              child: StatusCard(
                                  title: 'Closed',
                                  count:
                                      cashierMainPro.completedSettlementCount)),
                          sizedBoxWT15,
                          Expanded(
                              child: StatusCard(
                                  title: 'Pending Routes',
                                  count:
                                      cashierMainPro.pendingSettlementCount)),
                        ],
                      );
                    },
                  ),
                  sizedBoxHT10,
                  Consumer<HeadCashierDashboardScreenProvider>(
                    builder: (context, cashierMainPro, child) {
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: cashierMainPro.isExecutiveLoading
                                ? Container(
                                    padding: const EdgeInsets.all(15),
                                    decoration: BoxDecoration(
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.grey.withOpacity(0.5),
                                          spreadRadius: 1,
                                          blurRadius: 2,
                                          offset: const Offset(0, 1),
                                        ),
                                      ],
                                      borderRadius: BorderRadius.circular(13),
                                      color: whiteFFFF,
                                    ),
                                    child: Column(
                                      children: [
                                        Text_Widget(
                                          text: 'Total Executives',
                                          fontSize: 14,
                                          fontweight: wt500,
                                          color: black0000,
                                        ),
                                        sizedBoxHT10,
                                        Image.asset(
                                          'assets/loading.gif',
                                          height: 25,
                                          width: 25,
                                        ),
                                      ],
                                    ),
                                  )
                                : StatusCard(
                                    title: 'Total Executives',
                                    count: cashierMainPro.totalExecutiveCount),
                          ),
                          sizedBoxWT15,
                          Expanded(
                            child: cashierMainPro.isExecutiveLoading
                                ? Container(
                                    padding: const EdgeInsets.all(15),
                                    decoration: BoxDecoration(
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.grey.withOpacity(0.5),
                                          spreadRadius: 1,
                                          blurRadius: 2,
                                          offset: const Offset(0, 1),
                                        ),
                                      ],
                                      borderRadius: BorderRadius.circular(13),
                                      color: whiteFFFF,
                                    ),
                                    child: Column(
                                      children: [
                                        Text_Widget(
                                          text: 'Executive Closed',
                                          fontSize: 14,
                                          fontweight: wt500,
                                          color: black0000,
                                        ),
                                        sizedBoxHT10,
                                        Image.asset(
                                          'assets/loading.gif',
                                          height: 25,
                                          width: 25,
                                        ),
                                      ],
                                    ),
                                  )
                                : StatusCard(
                                    title: 'Executive Closed',
                                    count:
                                        cashierMainPro.executiveClosedCount),
                          ),
                          sizedBoxWT15,
                          Expanded(
                            child: cashierMainPro.isExecutiveLoading
                                ? Container(
                                    padding: const EdgeInsets.all(15),
                                    decoration: BoxDecoration(
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.grey.withOpacity(0.5),
                                          spreadRadius: 1,
                                          blurRadius: 2,
                                          offset: const Offset(0, 1),
                                        ),
                                      ],
                                      borderRadius: BorderRadius.circular(13),
                                      color: whiteFFFF,
                                    ),
                                    child: Column(
                                      children: [
                                        Text_Widget(
                                          text: 'Executive Pending',
                                          fontSize: 14,
                                          fontweight: wt500,
                                          color: black0000,
                                        ),
                                        sizedBoxHT10,
                                        Image.asset(
                                          'assets/loading.gif',
                                          height: 25,
                                          width: 25,
                                        ),
                                      ],
                                    ),
                                  )
                                : StatusCard(
                                    title: 'Executive Pending',
                                    count:
                                        cashierMainPro.executivePendingCount),
                          ),
                        ],
                      );
                    },
                  ),
                ],
                sizedBoxHT10,
                GridView(
                  shrinkWrap: true,
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          mainAxisSpacing: 16,
                          crossAxisSpacing: 16,
                          mainAxisExtent: 120),
                  children: [
                    // ── Total Sales Amount ──────────────────────────────────
                    InkWell(
                      onTap: () async {
                        print('${widget.fromWhere} KMRFKLRMFERLKFMER ');
                        DateTime firstDate = DateTime(widget.selectedDate.year,
                            widget.selectedDate.month, widget.selectedDate.day);
                        DateTime endDate = widget.endDate != null
                            ? DateTime(widget.endDate!.year, widget.endDate!.month, widget.endDate!.day, 23, 59, 59)
                            : firstDate.add(
                                const Duration(hours: 23, minutes: 59, seconds: 59));

                        if (widget.fromWhere == "BM") {
                          await _showLoadingAndExecute(context, () async {
                            await provider.fetchTotalProductsFromTotalSalesForBM(
                                firstDate, endDate, widget.selectedRegionId);
                          });
                          callNext(
                              TotalSalesAmountForCashier(fromWhere: 'BM'),
                              context);
                        } else if (widget.fromWhere == "GM") {
                          await _showLoadingAndExecute(context, () async {
                            if (widget.selectedRegionId == "All") {
                              await provider
                                  .fetchTotalProductsFromTotalSalesForHC(
                                      firstDate, endDate);
                            } else {
                              await provider
                                  .fetchTotalProductsFromTotalSalesForBM(
                                      firstDate, endDate, widget.selectedRegionId);
                            }
                          });
                          callNext(
                              TotalSalesAmountForCashier(fromWhere: 'GM'),
                              context);
                        } else {
                          print("adfjvnjwrhb ");
                          await _showLoadingAndExecute(context, () async {
                            if (widget.selectedRegionId == "All") {
                              await provider
                                  .fetchTotalProductsFromTotalSalesForHC(
                                      firstDate, endDate);
                            } else {
                              await provider
                                  .fetchTotalProductsFromTotalSalesForBM(
                                      firstDate, endDate, widget.selectedRegionId);
                            }
                          });
                          value2.showTotalSalesAmountScreen();
                        }
                      },
                      child: TotalAmountCardForHeadCashier(
                          title: "Total Sales Amount",
                          amount: amountFormat(provider.totalSalesAmount),
                          amountColor: blue3F9D),
                    ),

                    // ── Total Received Amount ───────────────────────────────
                    InkWell(
                      onTap: () async {
                        DateTime firstDate = DateTime(widget.selectedDate.year,
                            widget.selectedDate.month, widget.selectedDate.day);
                        DateTime endDate = widget.endDate != null
                            ? DateTime(widget.endDate!.year, widget.endDate!.month, widget.endDate!.day, 23, 59, 59)
                            : firstDate.add(
                                const Duration(hours: 23, minutes: 59, seconds: 59));

                        if (widget.fromWhere == "BM") {
                          await _showLoadingAndExecute(context, () async {
                            await provider.fetchCustomersByCashReceivedForBM(
                                firstDate, endDate, widget.selectedRegionId);
                          });
                          callNext(
                              TotalReceivedAmountForCashier(fromWhere: 'BM'),
                              context);
                        } else if (widget.fromWhere == "GM") {
                          await _showLoadingAndExecute(context, () async {
                            if (widget.selectedRegionId == "All") {
                              await provider.fetchCustomersByCashReceivedForHC(
                                  firstDate, endDate);
                            } else {
                              await provider.fetchCustomersByCashReceivedForBM(
                                  firstDate, endDate, widget.selectedRegionId);
                            }
                          });
                          callNext(
                              TotalReceivedAmountForCashier(fromWhere: 'GM'),
                              context);
                        } else {
                          await _showLoadingAndExecute(context, () async {
                            if (widget.selectedRegionId == "All") {
                              await provider.fetchCustomersByCashReceivedForHC(
                                  firstDate, endDate);
                            } else {
                              await provider.fetchCustomersByCashReceivedForBM(
                                  firstDate, endDate, widget.selectedRegionId);
                            }
                          });
                          value2.showTotalReceivedScreen();
                        }
                      },
                      child: TotalAmountCardForHeadCashier(
                          title: "Total Received Amount",
                          amount: totalReceivedAmount.toStringAsFixed(4),
                          amountColor: Colors.green),
                    ),

                    // ── Sales By Cash ───────────────────────────────────────
                    InkWell(
                      onTap: () async {
                        DateTime firstDate = DateTime(widget.selectedDate.year,
                            widget.selectedDate.month, widget.selectedDate.day);
                        DateTime endDate = widget.endDate != null
                            ? DateTime(widget.endDate!.year, widget.endDate!.month, widget.endDate!.day, 23, 59, 59)
                            : firstDate.add(
                                const Duration(hours: 23, minutes: 59, seconds: 59));

                        if (widget.fromWhere == "BM") {
                          await _showLoadingAndExecute(context, () async {
                            await provider.fetchCustomersByPaymentTypeForBM(
                                firstDate, endDate, 'CASH', widget.selectedRegionId);
                          });
                          callNext(
                              SalesByCashForCashier(fromWhere: 'BM'), context);
                        } else if (widget.fromWhere == "GM") {
                          await _showLoadingAndExecute(context, () async {
                            if (widget.selectedRegionId == "All") {
                              await provider.fetchCustomersByPaymentType(
                                  firstDate, endDate, 'CASH');
                            } else {
                              await provider.fetchCustomersByPaymentTypeForBM(
                                  firstDate, endDate, 'CASH',
                                  widget.selectedRegionId);
                            }
                          });
                          callNext(
                              SalesByCashForCashier(fromWhere: 'GM'), context);
                        } else {
                          await _showLoadingAndExecute(context, () async {
                            if (widget.selectedRegionId == "All") {
                              await provider.fetchCustomersByPaymentType(
                                  firstDate, endDate, 'CASH');
                            } else {
                              await provider.fetchCustomersByPaymentTypeForBM(
                                  firstDate, endDate, 'CASH',
                                  widget.selectedRegionId);
                            }
                          });
                          value2.showSalesByCashScreen();
                        }
                      },
                      child: StatCardForHeadCashier(
                        color: Color(0xFFFFF7F1),
                        title: 'Sales By Cash',
                        count: provider.totalSalesByCashAmountCount.toString(),
                        amount: (provider.totalSalesByCashAmount +
                                provider.couponReceivedCash)
                            .toStringAsFixed(4),
                        icon: "assets/finantialManager/salesbycash.png",
                        themeColor: orange770A,
                      ),
                    ),

                    // ── Sales By Card ───────────────────────────────────────
                    InkWell(
                      onTap: () async {
                        DateTime firstDate = DateTime(widget.selectedDate.year,
                            widget.selectedDate.month, widget.selectedDate.day);
                        DateTime endDate = widget.endDate != null
                            ? DateTime(widget.endDate!.year, widget.endDate!.month, widget.endDate!.day, 23, 59, 59)
                            : firstDate.add(
                                const Duration(hours: 23, minutes: 59, seconds: 59));

                        if (widget.fromWhere == "BM") {
                          await _showLoadingAndExecute(context, () async {
                            await provider.fetchCustomersByPaymentTypeForBM(
                                firstDate, endDate, 'CARD', widget.selectedRegionId);
                          });
                          callNext(
                              SalesByCardForCashier(fromWhere: 'BM'), context);
                        } else if (widget.fromWhere == "GM") {
                          await _showLoadingAndExecute(context, () async {
                            if (widget.selectedRegionId == "All") {
                              await provider.fetchCustomersByPaymentType(
                                  firstDate, endDate, 'CARD');
                            } else {
                              await provider.fetchCustomersByPaymentTypeForBM(
                                  firstDate, endDate, 'CARD',
                                  widget.selectedRegionId);
                            }
                          });
                          callNext(
                              SalesByCardForCashier(fromWhere: 'GM'), context);
                        } else {
                          await _showLoadingAndExecute(context, () async {
                            if (widget.selectedRegionId == "All") {
                              await provider.fetchCustomersByPaymentType(
                                  firstDate, endDate, 'CARD');
                            } else {
                              await provider.fetchCustomersByPaymentTypeForBM(
                                  firstDate, endDate, 'CARD',
                                  widget.selectedRegionId);
                            }
                          });
                          value2.showCardScreen();
                        }
                      },
                      child: StatCardForHeadCashier(
                        color: Color(0xFFE6FAFF),
                        title: 'Sales By Card',
                        count: provider.totalCountByCard.toString(),
                        amount:
                            provider.totalSalesByCardAmount.toStringAsFixed(4),
                        icon: "assets/finantialManager/salesbycard.png",
                        themeColor: green7100,
                      ),
                    ),
// ── Sales By Online ───────────────────────────────────────
                    InkWell(
                      onTap: () async {
                        print("DEBUG >>> selectedRegionId at tap: ${widget.selectedRegionId}");
                        DateTime firstDate = DateTime(widget.selectedDate.year, widget.selectedDate.month, widget.selectedDate.day);
                        DateTime endDate = widget.endDate != null
                            ? DateTime(widget.endDate!.year, widget.endDate!.month, widget.endDate!.day, 23, 59, 59)
                            : firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));

                        if (widget.fromWhere == "BM") {
                          await _showLoadingAndExecute(context, () async {
                            await provider.fetchCustomersByPaymentTypeForBM(
                                firstDate, endDate, 'ONLINE', widget.selectedRegionId);
                          });
                          callNext(SalesByOnlineForCashier(fromWhere: 'BM'), context);
                        } else if (widget.fromWhere == "GM") {
                          await _showLoadingAndExecute(context, () async {
                            if (widget.selectedRegionId == "All") {
                              await provider.fetchCustomersByPaymentType(firstDate, endDate, 'ONLINE');
                            } else {
                              await provider.fetchCustomersByPaymentTypeForBM(
                                  firstDate, endDate, 'ONLINE', widget.selectedRegionId);
                            }
                          });
                          callNext(SalesByOnlineForCashier(fromWhere: 'GM'), context);
                        } else {
                          await _showLoadingAndExecute(context, () async {
                            if (widget.selectedRegionId == "All") {
                              await provider.fetchCustomersByPaymentType(firstDate, endDate, 'ONLINE');
                            } else {
                              await provider.fetchCustomersByPaymentTypeForBM(
                                  firstDate, endDate, 'ONLINE', widget.selectedRegionId);
                            }
                          });
                          callNext(SalesByOnlineForCashier(fromWhere: 'BM'), context);
                        }
                      },
                      child: StatCardForHeadCashier(
                        color: Color(0xFFF0F4FF),
                        title: 'Sales By Online',
                        count: provider.totalCountByOnline.toString(),
                        amount: provider.totalSalesByOnlineAmount.toStringAsFixed(4),
                        icon: "assets/finantialManager/salesbycard.png",
                        themeColor: Colors.blue,           // theme color
                      ),
                    ),
                    // ── Corporate Customers ─────────────────────────────────
                    InkWell(
                      onTap: () async {
                        DateTime firstDate = DateTime(widget.selectedDate.year,
                            widget.selectedDate.month, widget.selectedDate.day);
                        DateTime endDate = widget.endDate != null
                            ? DateTime(widget.endDate!.year, widget.endDate!.month, widget.endDate!.day, 23, 59, 59)
                            : firstDate.add(
                                const Duration(hours: 23, minutes: 59, seconds: 59));

                        if (widget.fromWhere == "BM") {
                          await _showLoadingAndExecute(context, () async {
                            await provider.fetchCustomersByPaymentTypeForBM(
                                firstDate, endDate, 'CREDIT',
                                widget.selectedRegionId);
                          });
                          callNext(
                              CorporateCustomersForCashier(fromWhere: 'BM'),
                              context);
                        } else if (widget.fromWhere == "GM") {
                          await _showLoadingAndExecute(context, () async {
                            if (widget.selectedRegionId == "All") {
                              await provider.fetchCustomersByPaymentType(
                                  firstDate, endDate, 'CREDIT');
                            } else {
                              await provider.fetchCustomersByPaymentTypeForBM(
                                  firstDate, endDate, 'CREDIT',
                                  widget.selectedRegionId);
                            }
                          });
                          callNext(
                              CorporateCustomersForCashier(fromWhere: 'GM'),
                              context);
                        } else {
                          await _showLoadingAndExecute(context, () async {
                            if (widget.selectedRegionId == "All") {
                              await provider.fetchCustomersByPaymentType(
                                  firstDate, endDate, 'CREDIT');
                            } else {
                              await provider.fetchCustomersByPaymentTypeForBM(
                                  firstDate, endDate, 'CREDIT',
                                  widget.selectedRegionId);
                            }
                          });
                          value2.showCorporateCutomerScreen();
                        }
                      },
                      child: StatCardForHeadCashier(
                          color: Color(0xFFF0FCFF),
                          icon: "assets/finantialManager/corporatecustomer.png",
                          themeColor: blue8ED0,
                          title: 'Corporate Customers',
                          count: provider.totalSalesByCorporateCustomersCount
                              .toString(),
                          notShowAED: true,
                          amount: provider.totalSalesByCorporateCustomers
                              .toStringAsFixed(4)),
                    ),

                    // ── Bottle Lost ─────────────────────────────────────────
                    InkWell(
                      onTap: () async {
                        DateTime firstDate = DateTime(widget.selectedDate.year,
                            widget.selectedDate.month, widget.selectedDate.day);
                        DateTime endDate = widget.endDate != null
                            ? DateTime(widget.endDate!.year, widget.endDate!.month, widget.endDate!.day, 23, 59, 59)
                            : firstDate.add(
                                const Duration(hours: 23, minutes: 59, seconds: 59));

                        if (widget.fromWhere == "BM") {
                          await _showLoadingAndExecute(context, () async {
                            await provider.fetchCustomersByPaymentTypeForBM(
                                firstDate, endDate, 'LOST',
                                widget.selectedRegionId);
                          });
                          callNext(
                              BottleLossForCashier(fromWhere: 'BM'), context);
                        } else if (widget.fromWhere == "GM") {
                          await _showLoadingAndExecute(context, () async {
                            if (widget.selectedRegionId == "All") {
                              await provider.fetchCustomersByPaymentType(
                                  firstDate, endDate, 'LOST');
                            } else {
                              await provider.fetchCustomersByPaymentTypeForBM(
                                  firstDate, endDate, 'LOST',
                                  widget.selectedRegionId);
                            }
                          });
                          callNext(
                              BottleLossForCashier(fromWhere: 'GM'), context);
                        } else {
                          await _showLoadingAndExecute(context, () async {
                            if (widget.selectedRegionId == "All") {
                              await provider.fetchCustomersByPaymentType(
                                  firstDate, endDate, 'LOST');
                            } else {
                              await provider.fetchCustomersByPaymentTypeForBM(
                                  firstDate, endDate, 'LOST',
                                  widget.selectedRegionId);
                            }
                          });
                          value2.showBottleLoseScreen();
                        }
                      },
                      child: StatCardForHeadCashier(
                          icon: "assets/finantialManager/penalty.png",
                          themeColor: red70000,
                          title: 'Bottle Lost',
                          count: provider.totalPenaltyCount.toString(),
                          amount: provider.totalPenalty.toStringAsFixed(4),
                          color: Color(0xFFFFF0F0)),
                    ),

                    // ── Shortage ────────────────────────────────────────────
                    InkWell(
                      onTap: () async {
                        DateTime firstDate = DateTime(widget.selectedDate.year,
                            widget.selectedDate.month, widget.selectedDate.day);
                        DateTime endDate = widget.endDate != null
                            ? DateTime(widget.endDate!.year, widget.endDate!.month, widget.endDate!.day, 23, 59, 59)
                            : firstDate.add(
                                const Duration(hours: 23, minutes: 59, seconds: 59));

                        if (widget.fromWhere == "BM") {
                          await _showLoadingAndExecute(context, () async {
                            await provider.fetchShortageOrExcessForBM(firstDate,
                                endDate, 'Shortage', widget.selectedRegionId);
                          });
                          callNext(
                              shortageExcess(
                                  fromWhere: 'BM', dataType: 'Shortage'),
                              context);
                        } else if (widget.fromWhere == "GM") {
                          await _showLoadingAndExecute(context, () async {
                            if (widget.selectedRegionId == "All") {
                              await provider.fetchShortageOrExcess(
                                  firstDate, endDate, 'Shortage');
                            } else {
                              await provider.fetchShortageOrExcessForBM(
                                  firstDate, endDate, 'Shortage',
                                  widget.selectedRegionId);
                            }
                          });
                          callNext(
                              shortageExcess(
                                  fromWhere: 'GM', dataType: 'Shortage'),
                              context);
                        } else {
                          await _showLoadingAndExecute(context, () async {
                            if (widget.selectedRegionId == "All") {
                              await provider.fetchShortageOrExcess(
                                  firstDate, endDate, 'Shortage');
                            } else {
                              await provider.fetchShortageOrExcessForBM(
                                  firstDate, endDate, 'Shortage',
                                  widget.selectedRegionId);
                            }
                          });
                          value2.showShortageScreen();
                        }
                      },
                      child: StatCardForHeadCashier(
                          icon: "assets/finantialManager/penalty.png",
                          themeColor: Colors.redAccent,
                          title: 'Shortage',
                          count: provider.shortageCount.toString(),
                          amount: provider.shortageAmount.toStringAsFixed(4),
                          color: Color(0xFFFFF5F5)),
                    ),

                    // ── Sales By Coupon ─────────────────────────────────────
                    InkWell(
                      onTap: () async {
                        CashierProvider cashierProvider =
                            Provider.of<CashierProvider>(context, listen: false);

                        print(' FIJRIFRFRFR ');
                        DateTime firstDate = DateTime(widget.selectedDate.year,
                            widget.selectedDate.month, widget.selectedDate.day);
                        DateTime endDate = widget.endDate != null
                            ? DateTime(widget.endDate!.year, widget.endDate!.month, widget.endDate!.day, 23, 59, 59)
                            : firstDate.add(
                                const Duration(hours: 23, minutes: 59, seconds: 59));

                        if (widget.fromWhere == "BM") {
                          await _showLoadingAndExecute(context, () async {
                            await provider.fetchCouponSalesForBM(
                                firstDate, endDate, widget.selectedRegionId);
                            await cashierProvider
                                .fetchCouponReportsByRouteHeadCashier(
                                    firstDate, endDate, '', 'FM');
                            cashierProvider.resetDateFiltertext();
                          });
                          callNext(
                              CouponSaleForCashier(fromWhere: 'BM'), context);
                        }
                        else if (widget.fromWhere == "GM") {
                          await _showLoadingAndExecute(context, () async {
                            if (widget.selectedRegionId == "All") {
                              await provider.fetchCouponSales(
                                  firstDate, endDate);
                            } else {
                              await provider.fetchCouponSalesForBM(
                                  firstDate, endDate, widget.selectedRegionId);
                            }
                            DateTime startOfDay = headProvider.startCreditHeadDate != null
                                ? DateTime(headProvider.startCreditHeadDate!.year, headProvider.startCreditHeadDate!.month, headProvider.startCreditHeadDate!.day, 0, 0, 0)
                                : DateTime(headProvider.selectedDate.year, headProvider.selectedDate.month, headProvider.selectedDate.day, 0, 0, 0);
                            DateTime endOfDay = headProvider.endCreditHeadDate != null
                                ? DateTime(headProvider.endCreditHeadDate!.year, headProvider.endCreditHeadDate!.month, headProvider.endCreditHeadDate!.day, 23, 59, 59)
                                : startOfDay.add(const Duration(hours: 23, minutes: 59, seconds: 59));
                            await cashierProvider
                                .fetchCouponReportsByRouteHeadCashier(
                                    startOfDay, endOfDay, '', 'FM');
                            cashierProvider.resetDateFiltertext();
                          });
                          callNext(
                              CouponSaleForCashier(fromWhere: 'GM'), context);
                        } else {
                          await _showLoadingAndExecute(context, () async {
                            DateTime startOfDay = headProvider.startCreditHeadDate != null
                                ? DateTime(headProvider.startCreditHeadDate!.year, headProvider.startCreditHeadDate!.month, headProvider.startCreditHeadDate!.day, 0, 0, 0)
                                : DateTime(headProvider.selectedDate.year, headProvider.selectedDate.month, headProvider.selectedDate.day, 0, 0, 0);
                            DateTime endOfDay = headProvider.endCreditHeadDate != null
                                ? DateTime(headProvider.endCreditHeadDate!.year, headProvider.endCreditHeadDate!.month, headProvider.endCreditHeadDate!.day, 23, 59, 59)
                                : startOfDay.add(const Duration(hours: 23, minutes: 59, seconds: 59));
                            if (widget.selectedRegionId == "All") {
                              await cashierProvider
                                  .fetchCouponReportsByRouteHeadCashier(
                                      startOfDay, endOfDay, '', 'FM');
                            } else {
                              await cashierProvider
                                  .fetchCouponReportsByRouteHeadCashier(
                                      startOfDay, endOfDay,
                                      widget.selectedRegionId, 'sale');
                            }
                            cashierProvider.resetDateFiltertext();
                          });
                          print(' FIJRIFRFRFR ${headProvider.selectedDate}');
                          value2.showCouponSale();
                        }
                      },
                      child: StatCardForHeadCashier(
                        color: Color(0xFFF5F0FF),
                        title: 'Sales By Coupon',
                        count: provider.totalSalesCouponCount.toString(),
                        amount:
                            provider.totalSalesCouponAmount.toStringAsFixed(4),
                        icon: "assets/finantialManager/couponbooksale.png",
                        themeColor: violet13A2,
                      ),
                    ),

                    // ── Sales By Credit ─────────────────────────────────────
                    InkWell(
                      onTap: () async {
                        DateTime firstDate = DateTime(widget.selectedDate.year,
                            widget.selectedDate.month, widget.selectedDate.day);
                        DateTime endDate = widget.endDate != null
                            ? DateTime(widget.endDate!.year, widget.endDate!.month, widget.endDate!.day, 23, 59, 59)
                            : firstDate.add(
                                const Duration(hours: 23, minutes: 59, seconds: 59));

                        if (widget.fromWhere == "BM") {
                          await _showLoadingAndExecute(context, () async {
                            await provider.fetchCustomersCreditForBM(
                                firstDate, endDate, widget.selectedRegionId);
                          });
                          callNext(
                              SalesByCreditCutomersForCashier(
                                  fromWhere: 'FINANCE'),
                              context);
                        } else if (widget.fromWhere == "GM") {
                          await _showLoadingAndExecute(context, () async {
                            if (widget.selectedRegionId == "All") {
                              await provider.fetchCustomersCredit(
                                  firstDate, endDate);
                            } else {
                              await provider.fetchCustomersCreditForBM(
                                  firstDate, endDate, widget.selectedRegionId);
                            }
                          });
                          callNext(
                              SalesByCreditCutomersForCashier(fromWhere: 'GM'),
                              context);
                        } else {
                          await _showLoadingAndExecute(context, () async {
                            if (widget.selectedRegionId == "All") {
                              print("ifasllllllllllllllllllllllll");
                              await provider.fetchCustomersCredit(
                                  firstDate, endDate);
                            } else {
                              print("elseeeeeeeeeeeeeeeee");
                              await provider.fetchCustomersCreditForBM(
                                  firstDate, endDate, widget.selectedRegionId);
                            }
                          });
                          value2.showSalesByCreditScreen();
                        }
                      },
                      child: StatCardForHeadCashier(
                        icon: "assets/images/company-enterprise-icon 1.png",
                        themeColor: Colors.blueAccent,
                        title: "Sales By Credit",
                        count: provider.salesByCreditCountInfo.toString(),
                        amount: provider.salesByCreditInfo?.toStringAsFixed(4),
                        color: const Color(0xFFEFF6FF),
                      ),
                    ),

                    // ── Deposit Returned ────────────────────────────────────
                    InkWell(
                      onTap: () async {
                        DateTime firstDate = DateTime(widget.selectedDate.year,
                            widget.selectedDate.month, widget.selectedDate.day);
                        DateTime endDate = widget.endDate != null
                            ? DateTime(widget.endDate!.year, widget.endDate!.month, widget.endDate!.day, 23, 59, 59)
                            : firstDate.add(
                                const Duration(hours: 23, minutes: 59, seconds: 59));

                        if (widget.fromWhere == "BM") {
                          print(widget.fromWhere);
                          print(' DEPOSIT RETURNED BM ');
                          await _showLoadingAndExecute(context, () async {
                            await provider.fetchDepositReturnsForBM(
                                firstDate, endDate, widget.selectedRegionId);
                          });
                          callNext(DepositReturn(fromWhere: 'BM'), context);
                        } else if (widget.fromWhere == "GM") {
                          await _showLoadingAndExecute(context, () async {
                            if (widget.selectedRegionId == "All") {
                              await provider.fetchDepositReturns(
                                  '', firstDate, endDate);
                            } else {
                              await provider.fetchDepositReturnsForBM(
                                  firstDate, endDate, widget.selectedRegionId);
                            }
                          });
                          callNext(DepositReturn(fromWhere: 'GM'), context);
                        } else {
                          await _showLoadingAndExecute(context, () async {
                            if (widget.selectedRegionId == "All") {
                              await provider.fetchDepositReturns(
                                  '', firstDate, endDate);
                            } else {
                              await provider.fetchDepositReturnsForBM(
                                  firstDate, endDate, widget.selectedRegionId);
                            }
                          });
                          value2.showDepositReturnScreen();
                        }
                      },
                      child: StatCardForHeadCashier(
                        icon: "assets/images/company-enterprise-icon 1.png",
                        themeColor: Colors.blueAccent,
                        title: 'Deposit Returned',
                        count: provider.depositReturnedCount.toString(),
                        amount:
                            provider.depositReturnedAmount.toStringAsFixed(4),
                        color: const Color(0xFFEFF6FF),
                        bottleCount:
                            provider.totalDepositReturnBottles.toString(),
                      ),
                    ),

                    // ── Coupon Book Sale ────────────────────────────────────
                    InkWell(
                      onTap: () async {
                        DateTime firstDate = DateTime(widget.selectedDate.year,
                            widget.selectedDate.month, widget.selectedDate.day);
                        DateTime endDate = widget.endDate != null
                            ? DateTime(widget.endDate!.year, widget.endDate!.month, widget.endDate!.day, 23, 59, 59)
                            : firstDate.add(
                                const Duration(hours: 23, minutes: 59, seconds: 59));
                        final cashierProvider =
                            Provider.of<CashierProvider>(context, listen: false);

                        if (widget.fromWhere == "BM") {
                          await _showLoadingAndExecute(context, () async {
                            await cashierProvider.fetchCouponBookSalesForCash(
                                widget.selectedRegionId, '', firstDate, endDate);
                          });
                          callNext(
                              CouponBookSaleForCashier(fromWhere: 'BM'),
                              context);
                        } else if (widget.fromWhere == "GM") {
                          await _showLoadingAndExecute(context, () async {
                            if (widget.selectedRegionId == "All") {
                              await cashierProvider
                                  .fetchCouponBookSalesForFinAll(
                                      firstDate, endDate);
                            } else {
                              await cashierProvider.fetchCouponBookSalesForCash(
                                  widget.selectedRegionId, '', firstDate, endDate);
                            }
                          });
                          callNext(
                              CouponBookSaleForCashier(fromWhere: 'GM'),
                              context);
                        } else {
                          await _showLoadingAndExecute(context, () async {
                            if (widget.selectedRegionId == "All") {
                              await cashierProvider
                                  .fetchCouponBookSalesForFinAll(
                                      firstDate, endDate);
                            } else {
                              await cashierProvider.fetchCouponBookSalesForCash(
                                  widget.selectedRegionId, '', firstDate, endDate);
                            }
                          });
                          value2.showCouponBookSaleScreen();
                        }
                      },
                      child: StatCardForHeadCashier(
                        color: Color(0xFFF5F0FF),
                        title: 'Coupon Book Sale',
                        count: provider.totalCouponBookSaleCount.toString(),
                        amount: provider.totalCouponBookSaleAmount
                            .toStringAsFixed(4),
                        icon: "assets/finantialManager/couponbooksale.png",
                        themeColor: Colors.black,
                        payment: provider.totalCouponsFromData.toString(),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      );
    });
  }
}
