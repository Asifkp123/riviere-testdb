import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/Controllers/dashboardScreenController.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/DashboardScreen/widgets/statCard.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/DashboardScreen/widgets/totalAmountCard.dart';

import '../../../../../Constants/my_functions.dart';
import '../../../../Head Cashier/views/DashboardScreen/widgets/totalAmountCard.dart';
import '../../../Controllers/financeManagerMainProvider.dart';

class StatsGrid extends StatelessWidget {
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
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  mainAxisExtent: 120),
              children: [

                InkWell(
                  onTap: () {
                    DateTime day = DateTime.now();
                    DateTime firstDate = DateTime(day.year, day.month, day.day);
                    DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));

                    provider.fetchTotalProductsFromTotalSalesForHC(firstDate,endDate);
                    value2.showTotalSalesAmountScreen();
                  },
                  child: TotalAmountCardForHeadCashier(
                      title: "Total Sales Amount",
                      amount: amountFormat(provider.totalSalesAmount),
                      amountColor: blue3F9D),
                ),

                InkWell(
                  onTap: () {
                    value2.showTotalReceivedScreen();
                  },
                  child: TotalAmountCardForHeadCashier(
                      title: "Total Received Amount",
                      amount: totalReceivedAmount.toString(),
                      amountColor: Colors.green),
                ),
                InkWell(
                  onTap: () {
                    value2.showSalesByCashScreen();
                  },
                  child: StatCard(
                    color: Color(0xFFFFF7F1),
                    title: 'Sales By Cash',
                    count: provider.salesByCashCount?.toString() ?? '0',
                    amount: provider.salesByCash?.toStringAsFixed(1) ?? '0',
                    icon: "assets/finantialManager/salesbycash.png",
                    themeColor: orange770A,
                  ),
                ),
                InkWell(
                  onTap: () {
                    value2.showOfflineCouponScreen();
                  },
                  child: StatCard(
                    color: Color(0xFFFDFAFF),
                    title: 'Sales By Offline Coupon',
                    count: provider.salesByOfflineCouponCount?.toString() ?? '0',
                    amount: provider.salesByOfflineCoupon?.toStringAsFixed(1) ?? '0',
                    icon: "assets/finantialManager/salesbyofflinecoupon.png",
                    themeColor: blue51C2,
                  ),
                ),
                InkWell(
                  onTap: () {
                    value2.showOnlineCouponScreen();
                  },
                  child: StatCard(
                    color: Color(0xFFFBF6F3),
                    title: 'Sales By Online Coupon',
                    count: provider.salesByOnlineCouponCount?.toString() ?? '0',
                    amount: provider.salesByOnlineCoupon?.toStringAsFixed(1) ?? '0',
                    icon: "assets/finantialManager/salesbyonlinecoupon.png",
                    themeColor: yellowB500,
                  ),
                ),
                InkWell(
                  onTap: () {
                    value2.showSalesByCardScreen();
                  },
                  child: StatCard(
                    color: Color(0xFFE6FAFF),
                    title: 'Sales By Card',
                    count: provider.salesByCardCount?.toString() ?? '0',
                    amount: provider.salesByCard?.toStringAsFixed(1) ?? '0',
                    icon: "assets/finantialManager/salesbycard.png",
                    themeColor: green7100,
                  ),
                ),
                InkWell(
                  onTap: () {
                    value2.showPenaltyScreen();
                  },
                  child: StatCard(
                      icon: "assets/finantialManager/penalty.png",
                      themeColor: red70000,
                      title: 'Bottle Loose',
                      count: provider.penaltyCount?.toString() ?? '0',
                      amount: provider.penalty?.toStringAsFixed(1) ?? '0',
                      color: Color(0xFFFFF0F0)),
                ),
                InkWell(
                  onTap: () {
                    value2.showCompanyAdjustmentScreen();
                  },
                  child: StatCard(
                      color: Color(0xFFF7FFFF),
                      icon: "assets/finantialManager/companyadjustment.png",
                      themeColor: greenC500,
                      title: 'Company Adjustment',
                      count: provider.companyAdjustmentCount?.toString() ?? '0',
                      amount: provider.companyAdjustment?.toStringAsFixed(1) ?? '0'),
                ),
                InkWell(
                  onTap: () {
                    value2.showSalesByCreditScreen();
                  },
                  child: StatCard(
                      color: Color(0xFFF0F0FF),
                      icon: "assets/finantialManager/salesbycredit.png",
                      themeColor: blueAFC2,
                      title: 'Sales By Credit',
                      count: provider.salesByCreditCount?.toString() ?? '0',
                      amount: provider.salesByCredit?.toStringAsFixed(1) ?? '0'),
                ),
                InkWell(
                  onTap: () {
                    value2.showCorporateCustomersScreen();
                  },
                  child: StatCard(
                      color: Color(0xFFF0FCFF),
                      icon: "assets/finantialManager/corporatecustomer.png",
                      themeColor: blue8ED0,
                      title: 'Corporate Customers',
                      subTitle2: 'Bottle Quantity',
                      count: provider.corporateCustomerCount?.toString() ?? '0',
                      notShowAED: true,
                      amount: provider.corporateCustomerAmount?.toStringAsFixed(1) ?? '0'),
                ),
                InkWell(
                  onTap: () {
                    value2.showMaintenanceChargeScreen();
                  },
                  child: StatCard(
                      color: Color(0xFFFDf8FE),
                      icon: "assets/finantialManager/maintenancecharge.png",
                      themeColor: greenA500,
                      title: 'Maintenance Charge',
                      count: provider.maintenanceChargeCount?.toString() ?? '0',
                      amount: provider.maintenanceChargeAmount?.toStringAsFixed(1) ?? '0'),
                ),
                InkWell(
                  onTap: () {
                    value2.showCouponBookSaleScreen();
                  },
                  child: StatCard(
                      color: Color(0xFFFDFAFE),
                      icon: 'assets/icons/coupan.png',
                      themeColor: Color(0xFF9913A2),
                      title: 'Coupon Book Sale',
                      count: provider.couponBookSaleCount?.toString() ?? '0',
                      amount: '${provider.couponBookSaleAmount?.toStringAsFixed(1) ?? '0'} AED'),
                ),
              ],
            );
          },
        );
      }
    );
  }
}
