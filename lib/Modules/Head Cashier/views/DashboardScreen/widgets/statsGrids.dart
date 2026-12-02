import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Cashier(Web)/Controllers/casher_controller.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/HeadCashierMainProvider.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/headCashierDashboardScreenController.dart';
import 'package:riviere/Modules/Head%20Cashier/views/DashboardScreen/widgets/statCard.dart';
import 'package:riviere/Modules/Head%20Cashier/views/DashboardScreen/widgets/totalAmountCard.dart';

import '../../../../Cashier(Web)/Views/penalty_for_cashier.dart';
import '../../../../Cashier(Web)/Views/sales_by_card_for_cashier.dart';
import '../../../../Cashier(Web)/Views/sales_by_cash_for_cashier.dart';
import '../../../../Cashier(Web)/Views/sales_by_creditCustomers.dart';
import '../../../../Sales Executive/models/salesReportModelForSe.dart';

class StatsGridForHeadCashier extends StatelessWidget {
  String adminRegionId;
  StatsGridForHeadCashier({super.key, required this.adminRegionId});

  Future<void> _showLoadingAndExecute(
      BuildContext context, Future<void> Function() action) async {
    bool isDialogOpen = true;
    showDialog(
      context: context,
      barrierDismissible: false,
      useRootNavigator: true,
      builder: (_) {
        return Center(
          child: Image.asset(  'assets/loading-ezgif.com-gif-to-webp-converter.webp',),
        );
      },
    ).then((_) {
      isDialogOpen = false;
    });

    // Yield control to let dialog mount and paint smoothly before heavy tasks
    await Future.delayed(const Duration(milliseconds: 100));

    final stopwatch = Stopwatch()..start();
    print("⏳ [HC_STATS_GRID] Action started in _showLoadingAndExecute...");
    try {
      await action();
      print("⏱️ [HC_STATS_GRID] Action finished successfully in ${stopwatch.elapsedMilliseconds}ms");
    } catch (e, stackTrace) {
      print("❌ [HC_STATS_GRID] Error during fetch operation after ${stopwatch.elapsedMilliseconds}ms: $e");
      print(stackTrace);
    } finally {
      if (isDialogOpen && context.mounted) {
        Navigator.of(context, rootNavigator: true).pop();
        isDialogOpen = false;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<HeadCashierDashboardScreenProvider>(context);
    final mainprovider = Provider.of<HeadCashierMainProvider>(context);
    final cash = Provider.of<CashierProvider>(context);
    return GridView(
      shrinkWrap: true,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          mainAxisExtent: 120),
      children: [
        Consumer2<HeadCashierMainProvider, CashierProvider>(
            builder: (context58, mainPro, cashierPro, child) {
          return InkWell(
            onTap: () async {
              // cashierPro.totalSalesAmount = mainPro.totalSalesAmount;
              await _showLoadingAndExecute(context, () async {
                await cashierPro.fetchTotalProductsFromTotalSalesForHC(
                    adminRegionId, context,
                    routeNumber: mainPro.selectedSalesReportRoute);
              });
              provider.showTotalSalesAmountScreen();
            },
            child: TotalAmountCardForHeadCashier(
                title: "Total Sales Amount",
                amount: amountFormat(mainPro.totalSalesAmount),
                amountColor: blue3F9D),
          );
        }),
        Consumer2<HeadCashierMainProvider, CashierProvider>(
            builder: (context58, mainPro, cashierPro, child) {
              double totalReceivedAmount = (mainPro.totalSalesByCashAmount +
                  mainPro.totalSalesByCardAmount +mainPro.totalSalesByOnlineAmount+
                  mainPro.couponReceivedCash) -
                  mainPro.depositReturnedAmount.abs();
          return InkWell(
            onTap: () async {
              print(' IFIRJFIRFRF ');
              await _showLoadingAndExecute(context, () async {
                await cashierPro.fetchCustomersByCashReceivedForHC(
                    adminRegionId, context,
                    routeNumber: mainPro.selectedSalesReportRoute);
              });
              provider.showTotalReceivedScreen();
            },
            child: TotalAmountCardForHeadCashier(
                title: "Total Received Amount",
                amount: totalReceivedAmount.toStringAsFixed(4),
                amountColor: Colors.green),
          );
        }),
        InkWell(
          onTap: () async {
            final dateProvider =
                Provider.of<HeadCashierDashboardScreenProvider>(context,
                    listen: false);
            DateTime firstDate = DateTime(dateProvider.selectedDate.year,
                dateProvider.selectedDate.month, dateProvider.selectedDate.day);
            DateTime endDate = DateTime(
                dateProvider.selectedDate.year,
                dateProvider.selectedDate.month,
                dateProvider.selectedDate.day,
                23,
                59,
                59,
                999);

            await _showLoadingAndExecute(context, () async {
              await mainprovider.fetchCustomersByPaymentTypeForHeadCashier(
                  'CASH', adminRegionId, firstDate, endDate,
                  routeNumber: mainprovider.selectedSalesReportRoute);
            });
            // mainprovider.fetchSeOrRouteSalesReportForHeadCashier(firstDate,endDate);
            provider.showSalesByCashScreen();
          },
          child: StatCardForHeadCashier(
            color: Color(0xFFFFF7F1),
            title: 'Sales By Cash',
            count: mainprovider.totalSalesByCashAmountCount.toString(),
            // amount: mainprovider.totalSalesByCashAmount.toString(),
            amount: (mainprovider.totalSalesByCashAmount + mainprovider.couponReceivedCash).toStringAsFixed(4),
            icon: "assets/finantialManager/salesbycash.png",
            themeColor: orange770A,
          ),
        ),
        InkWell(
          onTap: () async {
            final dateProvider =
                Provider.of<HeadCashierDashboardScreenProvider>(context,
                    listen: false);
            DateTime firstDate = DateTime(dateProvider.selectedDate.year,
                dateProvider.selectedDate.month, dateProvider.selectedDate.day);
            DateTime endDate = DateTime(
                dateProvider.selectedDate.year,
                dateProvider.selectedDate.month,
                dateProvider.selectedDate.day,
                23,
                59,
                59,
                999);

            await _showLoadingAndExecute(context, () async {
              await mainprovider.fetchCustomersByPaymentTypeForHeadCashier(
                  'CARD', adminRegionId, firstDate, endDate,
                  routeNumber: mainprovider.selectedSalesReportRoute);
            });
            // mainprovider.fetchSeOrRouteSalesReportForHeadCashier(firstDate,endDate);
            provider.showSalesByCardScreen();
          },
          child: StatCardForHeadCashier(
            color: Color(0xFFE6FAFF),
            title: 'Sales By Card',
            count: mainprovider.totalCountByCard.toString(),
            amount: mainprovider.totalSalesByCardAmount.toStringAsFixed(4),
            icon: "assets/finantialManager/salesbycard.png",
            themeColor: green7100,
          ),
        ),
        InkWell(                                                             // ★ NEW BLOCK
          onTap: () async {
            final dateProvider =
            Provider.of<HeadCashierDashboardScreenProvider>(context,
                listen: false);
            DateTime firstDate = DateTime(dateProvider.selectedDate.year,
                dateProvider.selectedDate.month, dateProvider.selectedDate.day);
            DateTime endDate = DateTime(
                dateProvider.selectedDate.year,
                dateProvider.selectedDate.month,
                dateProvider.selectedDate.day,
                23,
                59,
                59,
                999);

            await _showLoadingAndExecute(context, () async {
              await mainprovider.fetchCustomersByPaymentTypeForHeadCashier(
                  'ONLINE', adminRegionId, firstDate, endDate,
                  routeNumber: mainprovider.selectedSalesReportRoute);
            });
            callNext(SalesByOnlineForCashier(fromWhere: "HC"), context);
          },
          child: StatCardForHeadCashier(
            color: const Color(0xFFFCE4F5),
            title: 'Online Payments',
            count: mainprovider.totalCountByOnline.toString(),
            amount: mainprovider.totalSalesByOnlineAmount.toStringAsFixed(4),
            icon: "assets/finantialManager/salesbycard.png",
            themeColor: pink1fFA0,
          ),
        ),
        InkWell(
          onTap: () async {
            final dateProvider =
                Provider.of<HeadCashierDashboardScreenProvider>(context,
                    listen: false);
            DateTime firstDate = DateTime(dateProvider.selectedDate.year,
                dateProvider.selectedDate.month, dateProvider.selectedDate.day);
            DateTime endDate = DateTime(
                dateProvider.selectedDate.year,
                dateProvider.selectedDate.month,
                dateProvider.selectedDate.day,
                23,
                59,
                59,
                999);

            await _showLoadingAndExecute(context, () async {
              await mainprovider.fetchCustomersByPaymentTypeForHeadCashier(
                  'LOST', adminRegionId, firstDate, endDate,
                  routeNumber: mainprovider.selectedSalesReportRoute);
            });
            // mainprovider.fetchSeOrRouteSalesReportForHeadCashier(firstDate,endDate);
            provider.showPenaltyScreen();
          },
          child: StatCardForHeadCashier(
              icon: "assets/finantialManager/penalty.png",
              themeColor: red70000,
              title: 'Bottle Lost',
              count: mainprovider.totalPenaltyCount.toString(),
              amount: mainprovider.totalPenalty.toStringAsFixed(4),
              color: Color(0xFFFFF0F0)),
        ),

        InkWell(
          onTap: () async {
            final dateProvider =
                Provider.of<HeadCashierDashboardScreenProvider>(context,
                    listen: false);
            DateTime firstDate = DateTime(dateProvider.selectedDate.year,
                dateProvider.selectedDate.month, dateProvider.selectedDate.day);
            DateTime endDate = DateTime(
                (dateProvider.selectedEndDate ?? dateProvider.selectedDate).year,
                (dateProvider.selectedEndDate ?? dateProvider.selectedDate).month,
                (dateProvider.selectedEndDate ?? dateProvider.selectedDate).day,
                23,
                59,
                59,
                999);

            await _showLoadingAndExecute(context, () async {
              await mainprovider.fetchShortageOrExcessForHeadCashier(
                  adminRegionId, 'Shortage',
                  routeNumber: mainprovider.selectedSalesReportRoute,
                  startDate: firstDate,
                  endDate: endDate);
            });
            callNext(
                HeadCashierShortageExcess(
                    dataType: 'Shortage', adminRegionId: adminRegionId),
                context);
          },
          child: StatCardForHeadCashier(
              icon: "assets/finantialManager/penalty.png",
              themeColor: Colors.redAccent,
              title: 'Shortage',
              count: mainprovider.shortageCount.toString(),
              amount: mainprovider.shortageAmount.toStringAsFixed(4),
              color: Color(0xFFFFF5F5)),
        ),

        InkWell(
          onTap: () async {
            print(' JR FHJBRHJRF ');
            CashierProvider cashierProvider =
                Provider.of<CashierProvider>(context, listen: false);
            final dateProvider =
                Provider.of<HeadCashierDashboardScreenProvider>(context,
                    listen: false);
            DateTime firstDate = DateTime(dateProvider.selectedDate.year,
                dateProvider.selectedDate.month, dateProvider.selectedDate.day);
            DateTime endDate = DateTime(
                dateProvider.selectedDate.year,
                dateProvider.selectedDate.month,
                dateProvider.selectedDate.day,
                23,
                59,
                59,
                999);

            // mainprovider.fetchCouponSalesForHeadCashier(adminRegionId,
            //     firstDate, endDate, mainprovider.selectedSalesReportRoute);

            print(dateProvider.selectedDate.toString() + ' FJRFNRJKFRNF ');

            DateTime now = dateProvider.selectedDate;
            DateTime startOfDay =
                DateTime(now.year, now.month, now.day, 0, 0, 0);
            DateTime endOfDay =
                DateTime(now.year, now.month, now.day, 23, 59, 59);

            HeadCashierMainProvider headMainPro =
                Provider.of<HeadCashierMainProvider>(context, listen: false);

            await _showLoadingAndExecute(context, () async {
              await headMainPro.fetchCouponReportsByRouteHeadCashier(
                  startOfDay, endOfDay, adminRegionId, 'CASHIER',
                  staffId: cashierProvider.selectedSalesExecutiveId);
            });
            provider.showSaleByCoupenScreen(adminRegionId);
          },
          child:  Consumer<HeadCashierMainProvider>(
              builder: (context,cash,ccc) {
              return StatCardForHeadCashier(
                color: Color(0xFFF5F0FF),
                title: 'Sales By Coupon',
                count:
                    cash.couponLeafWiseReportMap.values.toList().length.toString(),
                amount: '',
                icon: "assets/finantialManager/couponbooksale.png",
                themeColor: violet13A2,
              );
            }
          ),
        ),
        Consumer<HeadCashierMainProvider>(
          builder: (context, mainprovider, child) {
            // Calculate VAT-inclusive total from coupon reports
            double totalAmountWithVat = 0.0;
            for (final report in mainprovider.couponReportListForHC) {
              if (report.couponData.isEmpty) continue;
              final couponMap = Map<String, dynamic>.from(report.couponData);

              double couponSubtotal = 0;
              for (final entry in couponMap.entries) {
                final couponData = Map<String, dynamic>.from(entry.value);
                final quantity = (couponData['QUANTITY'] ?? 0).toDouble();
                final price = (couponData['PRICE'] ?? 0).toDouble();
                couponSubtotal += quantity * price;
              }

              final String taxCategory = (report.taxCategory.isEmpty
                      ? 'INCLUDING'
                      : report.taxCategory)
                  .toUpperCase();
              final bool isExcluding = taxCategory == 'EXCLUDING';
              final double vatAmount = couponSubtotal * 0.05;

              if (isExcluding && couponSubtotal > 0 && vatAmount > 0) {
                totalAmountWithVat += couponSubtotal + vatAmount;
              } else {
                totalAmountWithVat += couponSubtotal;
              }
            }

            return InkWell(
              onTap: () async {
                CashierProvider cashierProvider =
                    Provider.of<CashierProvider>(context, listen: false);
                final dateProvider =
                    Provider.of<HeadCashierDashboardScreenProvider>(context,
                        listen: false);
                DateTime firstDate = DateTime(
                    dateProvider.selectedDate.year,
                    dateProvider.selectedDate.month,
                    dateProvider.selectedDate.day);
                DateTime endDate = DateTime(
                    dateProvider.selectedDate.year,
                    dateProvider.selectedDate.month,
                    dateProvider.selectedDate.day,
                    23,
                    59,
                    59,
                    999);

                await _showLoadingAndExecute(context, () async {
                  await mainprovider.fetchCouponSalesForHeadCashierNew(adminRegionId,
                      firstDate, endDate, mainprovider.selectedSalesReportRoute,
                      staffId: cashierProvider.selectedSalesExecutiveId);
                });
                provider.showCouponBookSaleScreen(adminRegionId);
              },
              child: StatCardForHeadCashier(
                color: Color(0xFFEFE9FF),
                title: 'Coupon Book Sale',
                count: mainprovider.totalCouponBookSaleCount.toString(),
                amount: amountFormat(totalAmountWithVat > 0
                    ? totalAmountWithVat
                    : mainprovider.totalCouponBookSaleAmount),
                subTitle2: 'Payments',
                icon: "assets/finantialManager/couponbooksale.png",
                themeColor: violet13A2,
              ),
            );
          },
        ),

        InkWell(
          onTap: () async {
            final dateProvider =
                Provider.of<HeadCashierDashboardScreenProvider>(context,
                    listen: false);
            DateTime firstDate = DateTime(dateProvider.selectedDate.year,
                dateProvider.selectedDate.month, dateProvider.selectedDate.day);
            DateTime endDate = DateTime(
                (dateProvider.selectedEndDate ?? dateProvider.selectedDate).year,
                (dateProvider.selectedEndDate ?? dateProvider.selectedDate)
                    .month,
                (dateProvider.selectedEndDate ?? dateProvider.selectedDate).day,
                23,
                59,
                59,
                999);
            final effectiveRegionId = mainprovider.selectedRegionFilterId ??
                (mainprovider.accessibleRegionIds.isNotEmpty
                    ? mainprovider.accessibleRegionIds.first
                    : adminRegionId);

            await _showLoadingAndExecute(context, () async {
              await cash.fetchDepositReturnsHeadCash(
                effectiveRegionId,
                routeNumber: mainprovider.selectedSalesReportRoute,
                startDate: firstDate,
                endDate: endDate,
              );
            });
            callNext(DepositReturn(fromWhere: 'HC'), context);
          },
          child: StatCardForHeadCashier(
            icon: "assets/images/company-enterprise-icon 1.png",
            themeColor: Colors.blueAccent,
            title: 'Deposit Returned',
            count: mainprovider.depositReturnedCount.toString(),
            amount: mainprovider.depositReturnedAmount.toStringAsFixed(4),
            color: const Color(0xFFEFF6FF), // light background
            bottleCount: mainprovider.totalDepositReturnBottles.toString(),
          ),
        ),
        InkWell(
          onTap: () async {
            final dateProvider =
                Provider.of<HeadCashierDashboardScreenProvider>(context,
                    listen: false);
            DateTime firstDate = DateTime(dateProvider.selectedDate.year,
                dateProvider.selectedDate.month, dateProvider.selectedDate.day);
            DateTime endDate = DateTime(
                dateProvider.selectedDate.year,
                dateProvider.selectedDate.month,
                dateProvider.selectedDate.day,
                23,
                59,
                59,
                999);
            await _showLoadingAndExecute(context, () async {
              await cash.fetchCustomersCreditDash(
                  adminRegionId, firstDate, endDate,
                  routeNumber: mainprovider.selectedSalesReportRoute);
            });
            callNext(SalesByCreditCutomersForCashier(fromWhere: 'HC'), context);
          },
          child: StatCardForHeadCashier(
            icon: "assets/images/company-enterprise-icon 1.png",
            themeColor: Colors.blueAccent,
            title: "Sales By Credit",
            count: mainprovider.salesByCreditCountInfo.toString(),
            amount: mainprovider.salesByCreditInfo?.toStringAsFixed(4),
            color: const Color(0xFFEFF6FF),
          ),
        ),
      ],
    );
  }
}
