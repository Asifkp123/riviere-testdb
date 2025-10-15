import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/Controllers/dashboardScreenController.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/DashboardScreen/widgets/statCard.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/DashboardScreen/widgets/totalAmountCard.dart';

import '../../../../../Constants/my_functions.dart';
import '../../../../Cashier(Web)/Views/corporate_ customers_for_cashier.dart';
import '../../../../Cashier(Web)/Views/coupon_book_sale_for_cashier.dart';
import '../../../../Cashier(Web)/Views/penalty_for_cashier.dart';
import '../../../../Cashier(Web)/Views/sales_by_card_for_cashier.dart';
import '../../../../Cashier(Web)/Views/sales_by_cash_for_cashier.dart';
import '../../../../Cashier(Web)/Views/sales_by_creditCustomers.dart';
import '../../../../Cashier(Web)/Views/total_recieved_amount_for_cashier.dart';
import '../../../../Cashier(Web)/Views/total_sales_amount_for_cashier.dart';
import '../../../../Head Cashier/views/DashboardScreen/widgets/statCard.dart';
import '../../../../Head Cashier/views/DashboardScreen/widgets/totalAmountCard.dart';
import '../../../Controllers/financeManagerMainProvider.dart';

class StatsGrid extends StatelessWidget {
  String fromWhere;
  DateTime selectedDate;
  StatsGrid({super.key,required this.fromWhere, required this.selectedDate,});


  @override
  Widget build(BuildContext context) {
    return Consumer<DashboardScreenProvider>(
      builder: (context2,value2,child) {
        return Consumer<FinanaceManagerMainProvider>(
          builder: (context, provider, child) {
            double totalReceivedAmount = (provider.totalSalesByCashAmount + provider.totalSalesByCardAmount +
                provider.shortageAmount) - provider.depositReturnedAmount.abs();
            return GridView(
              shrinkWrap: true,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  mainAxisExtent: 120),
              children: [
                InkWell(
                  onTap: () {
                    DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                    DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
                    if(fromWhere=="BM"){
                      provider.fetchTotalProductsFromTotalSalesForBM(firstDate,endDate);
                      callNext(TotalSalesAmountForCashier(fromWhere: 'BM',), context);
                    }else{
                      provider.fetchTotalProductsFromTotalSalesForHC(firstDate,endDate);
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
                      provider.fetchCustomersByCashReceivedForBM(firstDate,endDate);
                      callNext(TotalReceivedAmountForCashier(fromWhere: 'BM',), context);
                    }else{
                      provider.fetchCustomersByCashReceivedForHC(firstDate,endDate);
                      value2.showTotalReceivedScreen();
                    }
                  },
                  child: TotalAmountCardForHeadCashier(
                      title: "Total Received Amount",
                      amount: totalReceivedAmount.toString(),
                      amountColor: Colors.green),
                ),
                InkWell(
                  onTap: () {
                  DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                    DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
                    if(fromWhere=="BM"){
                      provider.fetchCustomersByPaymentTypeForBM(firstDate,endDate,'CASH');
                      callNext(SalesByCashForCashier(fromWhere: 'BM',), context);
                    }else{
                      provider.fetchCustomersByPaymentType(firstDate,endDate,'CASH');
                      value2.showSalesByCashScreen();
                    }
                  },
                  child:  StatCardForHeadCashier(
                    color: Color(0xFFFFF7F1),
                    title: 'Sales By Cash',
                    count: provider.totalSalesByCashAmountCount.toString(),
                    amount: provider.totalSalesByCashAmount.toString(),
                    icon: "assets/finantialManager/salesbycash.png",
                    themeColor: orange770A,
                  ),
                ),
                InkWell(
                  onTap: () {
                  DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                    DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
                    if(fromWhere=="BM"){
                      provider.fetchCustomersByPaymentTypeForBM(firstDate,endDate,'CARD');
                      callNext(SalesByCardForCashier(fromWhere: 'BM',), context);
                    }else{
                      provider.fetchCustomersByPaymentType(firstDate,endDate,'CARD');
                      value2.showCardScreen();
                    }

                  },
                  child: StatCardForHeadCashier(
                    color: Color(0xFFE6FAFF),
                    title: 'Sales By Card',
                    count: provider.totalCountByCard.toString(),
                    amount: provider.totalSalesByCardAmount.toString(),
                    icon: "assets/finantialManager/salesbycard.png",
                    themeColor: green7100,
                  ),
                ),
                InkWell(
                  onTap: () {
                  DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                    DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
                    if(fromWhere=="BM"){
                      provider.fetchCustomersByPaymentTypeForBM(firstDate,endDate,'CREDIT');
                      callNext(CorporateCustomersForCashier(fromWhere: 'BM',), context);
                    }else{
                      provider.fetchCustomersByPaymentType(firstDate,endDate,'CREDIT');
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
                      amount: provider.totalSalesByCorporateCustomers.toString()),
                ),
                InkWell(
                  onTap: () {
                  DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                    DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
                    if(fromWhere=="BM"){
                      provider.fetchCustomersByPaymentTypeForBM(firstDate,endDate,'LOST');
                      callNext(BottleLossForCashier(fromWhere: 'BM',), context);
                    }else{
                      provider.fetchCustomersByPaymentType(firstDate,endDate,'LOST');
                      value2.showBottleLoseScreen();
                    }

                  },
                  child: StatCardForHeadCashier(
                      icon: "assets/finantialManager/penalty.png",
                      themeColor: red70000,
                      title: 'Bottle Lost',
                      count: provider.totalPenaltyCount.toString(),
                      amount: provider.totalPenalty.toString(),
                      color: Color(0xFFFFF0F0)),
                ),
                InkWell(
                  onTap: () {
                  DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                    DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
                    if(fromWhere=="BM"){
                      provider.fetchShortageOrExcessForBM(firstDate,endDate,'Shortage');
                      callNext(shortageExcess(fromWhere: 'BM',dataType: 'Shortage',), context);
                    }else{
                      provider.fetchShortageOrExcess(firstDate,endDate,'Shortage');
                      value2.showShortageScreen();
                    }

                  },
                  child: StatCardForHeadCashier(
                      icon: "assets/finantialManager/penalty.png",
                      themeColor: Colors.redAccent,
                      title: 'Shortage',
                      count: provider.shortageCount.toString(),
                      amount: provider.shortageAmount.toString(),
                      color: Color(0xFFFFF5F5)),
                ),
                InkWell(
                  onTap: () {
                  DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                    DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
                  if(fromWhere=="BM"){
                    provider.fetchCouponSalesForBM(firstDate,endDate,);
                    callNext(CouponBookSaleForCashier(fromWhere: 'BM',), context);
                  }else{
                    provider.fetchCouponSales(firstDate,endDate,);
                    value2.showCouponSale();
                  }

                  },
                  child: StatCardForHeadCashier(
                    color: Color(0xFFF5F0FF),
                    title: 'Sales By Coupon',
                    count: provider.totalSalesCouponCount.toString(),
                    amount: provider.totalSalesCouponAmount.toString(),
                    icon: "assets/finantialManager/couponbooksale.png",
                    themeColor: violet13A2,
                  ),
                ),
                InkWell(
                  onTap: () {
                  DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                    DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
                  if(fromWhere=="BM"){
                    provider.fetchCustomersCreditForBM(firstDate,endDate,);
                    callNext( SalesByCreditCutomersForCashier(fromWhere: 'BM'), context);
                  }else{
                    provider.fetchCustomersCredit(firstDate,endDate,);
                    value2.showSalesByCreditScreen();
                  }


                  },
                  child:  StatCardForHeadCashier(
                    icon: "assets/images/company-enterprise-icon 1.png",
                    themeColor: Colors.blueAccent,
                    title: "Sales By Credit",
                    count: provider.salesByCreditCountInfo.toString(),
                    amount: provider.salesByCreditInfo.toString(),
                    color: const Color(0xFFEFF6FF),
                  ),
                ),
                InkWell(
                  onTap: () {
                  DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                    DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
                  if(fromWhere=="BM"){
                    provider.fetchDepositReturnsForBM(firstDate,endDate);
                    callNext( DepositReturn(fromWhere: 'BM'), context);
                  }else{
                    provider.fetchDepositReturns('',firstDate,endDate);
                    value2.showDepositReturnScreen();
                  }

                  },
                  child: StatCardForHeadCashier(
                    icon: "assets/images/company-enterprise-icon 1.png",
                    themeColor: Colors.blueAccent,
                    title: 'Deposit Returned',
                    count: provider.depositReturnedCount.toString(),
                    amount: provider.depositReturnedAmount.toString(),
                    color: const Color(0xFFEFF6FF), // light background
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
            );
          },
        );
      }
    );
  }
}
