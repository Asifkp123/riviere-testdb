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

class StatsGrid extends StatelessWidget {
  String fromWhere;
  DateTime selectedDate;
  String selectedRegionId;
  StatsGrid({super.key,required this.fromWhere, required this.selectedDate,required this.selectedRegionId,});

  @override
  Widget build(BuildContext context) {
    DashboardScreenProvider headProvider = Provider.of<DashboardScreenProvider>(context);
    return Consumer<DashboardScreenProvider>(
      builder: (context2,value2,child) {
        return Consumer<FinanaceManagerMainProvider>(
          builder: (context, provider, child) {
            print("UI Coupon Amount: ${provider.totalCouponBookSaleAmount}");
            print(fromWhere);
            double totalReceivedAmount = (provider.totalSalesByCashAmount +
                provider.totalSalesByCardAmount +
                provider.couponReceivedCash) -
                provider.depositReturnedAmount.abs();
            return SingleChildScrollView(
              child: Column(
                children: [
                 if(fromWhere=="BM")...[
                   Consumer<HeadCashierDashboardScreenProvider>(
                     builder: (context, cashierMainPro, child) {
                       // print("UI: completedSettlementCount = ${cashierMainPro.completedSettlementCount}");
                       return Row(
                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
                         children: [
                           Expanded(child: StatusCard(title: 'Total Routes', count: cashierMainPro.totalRouteCount)),
                           sizedBoxWT15,
                           Expanded(child: StatusCard(title: 'Closed', count: cashierMainPro.completedSettlementCount)),
                           sizedBoxWT15,
                           Expanded(child: StatusCard(title: 'Pending Routes', count: cashierMainPro.pendingSettlementCount)),
                         ],
                       );
                     },
                   ),
                   sizedBoxHT10,
                   Consumer<HeadCashierDashboardScreenProvider>(
                     builder: (context, cashierMainPro, child) {
                       // print("UI: completedSettlementCount = ${cashierMainPro.completedSettlementCount}");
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
                                   const SizedBox(
                                     height: 25,
                                     width: 25,
                                     child: CircularProgressIndicator(strokeWidth: 2),
                                   ),
                                 ],
                               ),
                             )
                                 : StatusCard(
                                 title: 'Total Executives',
                                 count: cashierMainPro.totalExecutiveCount
                             ),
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
                                   const SizedBox(
                                     height: 25,
                                     width: 25,
                                     child: CircularProgressIndicator(strokeWidth: 2),
                                   ),
                                 ],
                               ),
                             )
                                 : StatusCard(
                                 title: 'Executive Closed',
                                 count: cashierMainPro.executiveClosedCount
                             ),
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
                                   const SizedBox(
                                     height: 25,
                                     width: 25,
                                     child: CircularProgressIndicator(strokeWidth: 2),
                                   ),
                                 ],
                               ),
                             )
                                 : StatusCard(
                                 title: 'Executive Pending',
                                 count: cashierMainPro.executivePendingCount
                             ),
                           ),
                         ],
                       );
                     },
                   ),
                 ],
                  sizedBoxHT10,
                  GridView(
                    shrinkWrap: true,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        mainAxisSpacing: 16,
                        crossAxisSpacing: 16,
                        mainAxisExtent: 120),
                    children: [
                      InkWell(
                        onTap: () {
                          print('$fromWhere KMRFKLRMFERLKFMER ');
                          DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                          DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));

                          if(fromWhere=="BM"){
                            provider.fetchTotalProductsFromTotalSalesForBM(firstDate,endDate,selectedRegionId);

                            callNext(TotalSalesAmountForCashier(fromWhere: 'BM',), context);
                          }
                          else if (fromWhere == "GM") {
                            if (selectedRegionId == "All") {
                              provider.fetchTotalProductsFromTotalSalesForHC(firstDate, endDate);
                            } else {
                              provider.fetchTotalProductsFromTotalSalesForBM(firstDate, endDate, selectedRegionId);
                            }
                            callNext(TotalSalesAmountForCashier(fromWhere: 'GM',), context);
                          }
                          else{
                            if (selectedRegionId == "All") {
                              provider.fetchTotalProductsFromTotalSalesForHC(firstDate,endDate);
                            }else{
                              provider.fetchTotalProductsFromTotalSalesForBM(firstDate,endDate,selectedRegionId);
                            }

                            value2.showTotalSalesAmountScreen();
                          }

                        },
                        child: TotalAmountCardForHeadCashier(
                            title: "Total Sales Amount",
                            amount: amountFormat(provider.totalSalesAmount),
                            amountColor: blue3F9D),
                      ),
                      InkWell(
                        onTap: () {
                        DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                          DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));

                          if(fromWhere=="BM"){
                            provider.fetchCustomersByCashReceivedForBM(firstDate,endDate,selectedRegionId);
                            callNext(TotalReceivedAmountForCashier(fromWhere: 'BM',), context);
                          }  else if(fromWhere=="GM"){
                            if(selectedRegionId=="All"){
                              provider.fetchCustomersByCashReceivedForHC(firstDate,endDate);
                            }else{
                              provider.fetchCustomersByCashReceivedForBM(firstDate,endDate,selectedRegionId);
                            }
                            callNext(TotalReceivedAmountForCashier(fromWhere: 'GM'), context);
                          }
                          else{
                            if (selectedRegionId == "All") {
                              provider.fetchCustomersByCashReceivedForHC(firstDate,endDate);
                            }else{
                              provider.fetchCustomersByCashReceivedForBM(firstDate,endDate,selectedRegionId);
                            }

                            value2.showTotalReceivedScreen();
                          }
                        },
                        child: TotalAmountCardForHeadCashier(
                            title: "Total Received Amount",
                            amount: totalReceivedAmount.toStringAsFixed(4),
                            amountColor: Colors.green),
                      ),
                      InkWell(
                        onTap: () {
                        DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                          DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
                          if(fromWhere=="BM"){
                            provider.fetchCustomersByPaymentTypeForBM(firstDate,endDate,'CASH',selectedRegionId);
                            callNext(SalesByCashForCashier(fromWhere: 'BM',), context);
                          }else if(fromWhere=="GM"){
                            if(selectedRegionId=="All"){
                              provider.fetchCustomersByPaymentType(firstDate,endDate,'CASH');
                            }else{
                              provider.fetchCustomersByPaymentTypeForBM(firstDate,endDate,'CASH',selectedRegionId);
                            }
                            callNext(SalesByCashForCashier(fromWhere: 'GM'), context);
                          }else{
                            if (selectedRegionId == "All") {
                              provider.fetchCustomersByPaymentType(firstDate,endDate,'CASH');
                            }else{
                              provider.fetchCustomersByPaymentTypeForBM(firstDate,endDate,'CASH',selectedRegionId);
                            }

                            value2.showSalesByCashScreen();
                          }
                        },
                        child:  StatCardForHeadCashier(
                          color: Color(0xFFFFF7F1),
                          title: 'Sales By Cash',
                          count: provider.totalSalesByCashAmountCount.toString(),
                          // amount: provider.totalSalesByCashAmount.toStringAsFixed(2),
                          amount: (provider.totalSalesByCashAmount + provider.couponReceivedCash).toStringAsFixed(4),
                          icon: "assets/finantialManager/salesbycash.png",
                          themeColor: orange770A,
                        ),
                      ),
                      InkWell(
                        onTap: () {
                        DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                          DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
                          if(fromWhere=="BM"){
                            provider.fetchCustomersByPaymentTypeForBM(firstDate,endDate,'CARD',selectedRegionId);
                            callNext(SalesByCardForCashier(fromWhere: 'BM',), context);
                          } else if(fromWhere=="GM"){
                            if(selectedRegionId=="All"){
                              provider.fetchCustomersByPaymentType(firstDate,endDate,'CARD');
                            }else{
                              provider.fetchCustomersByPaymentTypeForBM(firstDate,endDate,'CARD',selectedRegionId);
                            }
                            callNext(SalesByCardForCashier(fromWhere: 'GM'), context);
                          }else{
                            if (selectedRegionId == "All") {
                              provider.fetchCustomersByPaymentType(firstDate,endDate,'CARD');
                            }else{
                              provider.fetchCustomersByPaymentTypeForBM(firstDate,endDate,'CARD',selectedRegionId);
                            }

                            value2.showCardScreen();
                          }

                        },
                        child: StatCardForHeadCashier(
                          color: Color(0xFFE6FAFF),
                          title: 'Sales By Card',
                          count: provider.totalCountByCard.toString(),
                          amount: provider.totalSalesByCardAmount.toStringAsFixed(4),
                          icon: "assets/finantialManager/salesbycard.png",
                          themeColor: green7100,
                        ),
                      ),
                      InkWell(
                        onTap: () {
                        DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                          DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
                          if(fromWhere=="BM"){
                            provider.fetchCustomersByPaymentTypeForBM(firstDate,endDate,'CREDIT',selectedRegionId);
                            callNext(CorporateCustomersForCashier(fromWhere: 'BM',), context);
                          }else if(fromWhere=="GM"){
                            if(selectedRegionId=="All"){
                              provider.fetchCustomersByPaymentType(firstDate,endDate,'CREDIT');
                            }else{
                              provider.fetchCustomersByPaymentTypeForBM(firstDate,endDate,'CREDIT',selectedRegionId);
                            }
                            callNext(CorporateCustomersForCashier(fromWhere: 'GM'), context);
                          }else{
                            if (selectedRegionId == "All") {
                              provider.fetchCustomersByPaymentType(firstDate,endDate,'CREDIT');
                            }else{
                              provider.fetchCustomersByPaymentTypeForBM(firstDate,endDate,'CREDIT',selectedRegionId);
                            }

                            value2.showCorporateCutomerScreen();
                          }

                        },
                        child: StatCardForHeadCashier(
                            color: Color(0xFFF0FCFF),
                            icon: "assets/finantialManager/corporatecustomer.png",
                            themeColor: blue8ED0,
                            title: 'Corporate Customers',
                            count: provider.totalSalesByCorporateCustomersCount.toString(),
                            notShowAED: true,
                            amount: provider.totalSalesByCorporateCustomers.toStringAsFixed(4)),
                      ),
                      InkWell(
                        onTap: () {
                        DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                          DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
                          if(fromWhere=="BM"){
                            provider.fetchCustomersByPaymentTypeForBM(firstDate,endDate,'LOST',selectedRegionId);
                            callNext(BottleLossForCashier(fromWhere: 'BM',), context);
                          } else if(fromWhere=="GM"){
                            if(selectedRegionId=="All"){
                              provider.fetchCustomersByPaymentType(firstDate,endDate,'LOST');
                            }else{
                              provider.fetchCustomersByPaymentTypeForBM(firstDate,endDate,'LOST',selectedRegionId);
                            }
                            callNext(BottleLossForCashier(fromWhere: 'GM'), context);
                          }else{
                            if (selectedRegionId == "All") {
                              provider.fetchCustomersByPaymentType(firstDate,endDate,'LOST');
                            }else{
                              provider.fetchCustomersByPaymentTypeForBM(firstDate,endDate,'LOST',selectedRegionId);
                            }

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
                      InkWell(
                        onTap: () {
                        DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                          DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
                          if(fromWhere=="BM"){
                            provider.fetchShortageOrExcessForBM(firstDate,endDate,'Shortage',selectedRegionId);
                            callNext(shortageExcess(fromWhere: 'BM',dataType: 'Shortage',), context);
                          }  else if(fromWhere=="GM"){
                            if(selectedRegionId=="All"){
                              provider.fetchShortageOrExcess(firstDate,endDate,'Shortage');
                            }else{
                              provider.fetchShortageOrExcessForBM(firstDate,endDate,'Shortage',selectedRegionId);
                            }
                            callNext(shortageExcess(fromWhere: 'GM', dataType: 'Shortage'), context);
                          }else{
                            if (selectedRegionId == "All") {
                              provider.fetchShortageOrExcess(firstDate,endDate,'Shortage');
                            }else{
                              provider.fetchShortageOrExcessForBM(firstDate,endDate,'Shortage',selectedRegionId);
                            }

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
                      InkWell(
                        onTap: () {
                          CashierProvider cashierProvider=Provider.of<CashierProvider>(context,listen: false);

                          print(' FIJRIFRFRFR ');
                          DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                          DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
                        if(fromWhere=="BM"){
                          provider.fetchCouponSalesForBM(firstDate,endDate,selectedRegionId);
                          cashierProvider.fetchCouponReportsByRouteHeadCashier(firstDate,endDate,'','FM');
                          cashierProvider.resetDateFiltertext();
                          callNext(CouponSaleForCashier(fromWhere: 'BM',), context);
                        }
                        else if(fromWhere=="GM"){
                          if(selectedRegionId=="All"){
                            provider.fetchCouponSales(firstDate,endDate);
                          }else{
                            provider.fetchCouponSalesForBM(firstDate,endDate,selectedRegionId);
                          }
                          DateTime now = headProvider.selectedDate;
                          DateTime startOfDay = DateTime(now.year, now.month, now.day, 0, 0, 0);
                          DateTime endOfDay = DateTime(now.year, now.month, now.day, 23, 59, 59);
                          cashierProvider.fetchCouponReportsByRouteHeadCashier(startOfDay,endOfDay,'','FM');
                          cashierProvider.resetDateFiltertext();

                          callNext(CouponSaleForCashier(fromWhere: 'GM'), context);
                        }
                        else{
                          if (selectedRegionId == "All") {
                            DateTime now = headProvider.selectedDate;
                            DateTime startOfDay = DateTime(now.year, now.month, now.day, 0, 0, 0);
                            DateTime endOfDay = DateTime(now.year, now.month, now.day, 23, 59, 59);
                            // provider.fetchCouponSales(firstDate,endDate,);
                            cashierProvider.fetchCouponReportsByRouteHeadCashier(startOfDay,endOfDay,'','FM');
                          }
                          else{
                            DateTime now = headProvider.selectedDate;
                            DateTime startOfDay = DateTime(now.year, now.month, now.day, 0, 0, 0);
                            DateTime endOfDay = DateTime(now.year, now.month, now.day, 23, 59, 59);
                            cashierProvider.fetchCouponReportsByRouteHeadCashier(startOfDay,endOfDay,selectedRegionId,'sale');
                            // provider.fetchCouponSalesForBM(firstDate,endDate,selectedRegionId);

                          }
                          print(' FIJRIFRFRFR ${headProvider.selectedDate}');
                          DateTime now = headProvider.selectedDate;
                          DateTime startOfDay = DateTime(now.year, now.month, now.day, 0, 0, 0);
                          DateTime endOfDay = DateTime(now.year, now.month, now.day, 23, 59, 59);
                          // cashierProvider.fetchCouponReportsByRouteHeadCashier(startOfDay,endOfDay,'','FM');
                          cashierProvider.resetDateFiltertext();

                          value2.showCouponSale();
                        }

                        },
                        child: StatCardForHeadCashier(
                          color: Color(0xFFF5F0FF),
                          title: 'Sales By Coupon',
                          count: provider.totalSalesCouponCount.toString(),
                          amount: provider.totalSalesCouponAmount.toStringAsFixed(4),
                          icon: "assets/finantialManager/couponbooksale.png",
                          themeColor: violet13A2,
                        ),
                      ),
                      InkWell(
                        onTap: () {
                        DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                          DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
                        if(fromWhere=="BM"){
                          provider.fetchCustomersCreditForBM(firstDate,endDate,selectedRegionId);
                          callNext( SalesByCreditCutomersForCashier(fromWhere: 'FINANCE'), context);
                        } else if(fromWhere=="GM"){
                          if(selectedRegionId=="All"){
                            provider.fetchCustomersCredit(firstDate,endDate);
                          }else{
                            provider.fetchCustomersCreditForBM(firstDate,endDate,selectedRegionId);
                          }
                          callNext(SalesByCreditCutomersForCashier(fromWhere: 'GM'), context);
                        }else{
                          if (selectedRegionId == "All") {
                            print("ifasllllllllllllllllllllllll");
                            provider.fetchCustomersCredit(firstDate,endDate,);
                          }else{
                            print("elseeeeeeeeeeeeeeeee");
                            provider.fetchCustomersCreditForBM(firstDate,endDate,selectedRegionId);
                          }


                          value2.showSalesByCreditScreen();
                        }


                        },
                        child:  StatCardForHeadCashier(
                          icon: "assets/images/company-enterprise-icon 1.png",
                          themeColor: Colors.blueAccent,
                          title: "Sales By Credit",
                          count: provider.salesByCreditCountInfo.toString(),
                          amount: provider.salesByCreditInfo?.toStringAsFixed(4),
                          color: const Color(0xFFEFF6FF),
                        ),
                      ),
                      InkWell(
                        onTap: () {
                        DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                          DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
                        if(fromWhere=="BM"){
                          print(fromWhere);
                          print(' DEPOSIT RETURNED BM ');
                          provider.fetchDepositReturnsForBM(firstDate,endDate,selectedRegionId);
                          callNext( DepositReturn(fromWhere: 'BM'), context);
                        }else if(fromWhere=="GM"){
                          if(selectedRegionId=="All"){
                            provider.fetchDepositReturns('',firstDate,endDate);
                          }else{
                            provider.fetchDepositReturnsForBM(firstDate,endDate,selectedRegionId);
                          }
                          callNext(DepositReturn(fromWhere: 'GM'), context);
                        }else{
                          if (selectedRegionId == "All"){
                            provider.fetchDepositReturns('',firstDate,endDate);
                          }else{
                            provider.fetchDepositReturnsForBM(firstDate,endDate,selectedRegionId);
                          }

                          value2.showDepositReturnScreen();
                        }

                        },
                        child: StatCardForHeadCashier(
                          icon: "assets/images/company-enterprise-icon 1.png",
                          themeColor: Colors.blueAccent,
                          title: 'Deposit Returned',
                          count: provider.depositReturnedCount.toString(),
                          amount: provider.depositReturnedAmount.toStringAsFixed(4),
                          color: const Color(0xFFEFF6FF), // light background
                          bottleCount: provider.totalDepositReturnBottles.toString(),
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                          DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
                          final cashierProvider = Provider.of<CashierProvider>(context, listen: false);

                          if(fromWhere=="BM"){
                            cashierProvider.fetchCouponBookSalesForCash(selectedRegionId,'',firstDate,endDate,);
                            callNext(CouponBookSaleForCashier(fromWhere: 'BM',), context);
                          }else if(fromWhere=="GM"){
                            if(selectedRegionId=="All"){
                              cashierProvider.fetchCouponBookSalesForFinAll(firstDate,endDate);
                            }else{
                              cashierProvider.fetchCouponBookSalesForCash(selectedRegionId,'',firstDate,endDate);
                            }
                            callNext(CouponBookSaleForCashier(fromWhere: 'GM'), context);
                          }else{
                            if (selectedRegionId == "All") {
                              cashierProvider.fetchCouponBookSalesForFinAll(firstDate,endDate,);
                            }else{
                              cashierProvider.fetchCouponBookSalesForCash(selectedRegionId,'',firstDate,endDate,);
                            }

                            value2.showCouponBookSaleScreen();
                          }

                        },
                        child: StatCardForHeadCashier(
                          color: Color(0xFFF5F0FF),
                          title: 'Coupon Book Sale',
                          count: provider.totalCouponBookSaleCount.toString(),
                          amount: provider.totalCouponBookSaleAmount.toStringAsFixed(4),
                          icon: "assets/finantialManager/couponbooksale.png",
                          themeColor: Colors.black,
                          payment: provider.totalCouponsFromData.toString(),
                        ),
                      ),
                      // InkWell(
                      //   onTap: () {
                      //     value2.showMaintenanceChargeScreen();
                      //   },
                      //   child: StatCard(
                      //       color: Color(0xFFFDf8FE),
                      //       icon: "assets/finantialManager/maintenancecharge.png",
                      //       themeColor: greenA500,
                      //       title: 'Maintenance Charge',
                      //       count: provider.maintenanceChargeCount?.toString() ?? '0',
                      //       amount: provider.maintenanceChargeAmount?.toStringAsFixed(1) ?? '0'),
                      // ),
                      // InkWell(
                      //   onTap: () {
                      //     value2.showCouponBookSaleScreen();
                      //   },
                      //   child: StatCard(
                      //       color: Color(0xFFFDFAFE),
                      //       icon: 'assets/icons/coupan.png',
                      //       themeColor: Color(0xFF9913A2),
                      //       title: 'Coupon Book Sale',
                      //       count: provider.couponBookSaleCount?.toString() ?? '0',
                      //       amount: '${provider.couponBookSaleAmount?.toStringAsFixed(1) ?? '0'} AED'),
                      // ),
                    ],
                  ),
                ],
              ),
            );
          },
        );
      }
    );
  }
}
