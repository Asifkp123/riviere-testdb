import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Cashier(Web)/Controllers/casher_controller.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/HeadCashierMainProvider.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/headCashierDashboardScreenController.dart';
import 'package:riviere/Modules/Head%20Cashier/views/DashboardScreen/widgets/statCard.dart';
import 'package:riviere/Modules/Head%20Cashier/views/DashboardScreen/widgets/totalAmountCard.dart';

class StatsGridForHeadCashier extends StatelessWidget {
  String  adminRegionId;
   StatsGridForHeadCashier({super.key,required this.adminRegionId});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<HeadCashierDashboardScreenProvider>(context);
    final mainprovider = Provider.of<HeadCashierMainProvider>(context);
    return GridView(
      shrinkWrap: true,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          mainAxisExtent: 120),
      children: [
        Consumer2<HeadCashierMainProvider,CashierProvider>(
            builder: (context58,mainPro,cashierPro,child) {
            return InkWell(
              onTap: () async {
                cashierPro.totalSalesAmount = mainPro.totalSalesAmount;
                await cashierPro.fetchTotalProductsFromTotalSalesForHC(adminRegionId);
                provider.showTotalSalesAmountScreen();
              },
              child: TotalAmountCardForHeadCashier(
                  title: "Total Sales Amount",
                  amount: amountFormat(mainPro.totalSalesAmount),
                  amountColor: blue3F9D),
            );
          }
        ),
        Consumer2<HeadCashierMainProvider,CashierProvider>(
            builder: (context58,mainPro,cashierPro,child) {
            return InkWell(
              onTap: () async{
                cashierPro.totalSalesByCashAmount = mainPro.totalSalesByCashAmount;
                cashierPro.totalSalesByCardAmount = mainPro.totalSalesByCardAmount;
                await cashierPro.fetchCustomersByCashReceivedForHC(adminRegionId);
                provider.showTotalReceivedScreen();
              },
              child: TotalAmountCardForHeadCashier(
                  title: "Total Received Amount",
                  amount: amountFormat(mainPro.totalSalesByCashAmount + mainPro.totalSalesByCardAmount),
                  amountColor: Colors.green),
            );
          }
        ),
        InkWell(
          onTap: () {
            DateTime day = DateTime.now();
            DateTime firstDate = DateTime(day.year, day.month, day.day);
            DateTime endDate = DateTime(day.year, day.month, day.day, 23, 59, 59, 999);
            mainprovider.fetchCustomersByPaymentTypeForHeadCashier('CASH',adminRegionId,firstDate,endDate);
            // mainprovider.fetchSeOrRouteSalesReportForHeadCashier(firstDate,endDate);
            provider.showSalesByCashScreen();

          },
          child: StatCardForHeadCashier(
            color: Color(0xFFFFF7F1),
            title: 'Sales By Cash',
            count: mainprovider.totalSalesByCashAmountCount.toString(),
            amount: mainprovider.totalSalesByCashAmount.toString(),
            icon: "assets/finantialManager/salesbycash.png",
            themeColor: orange770A,
          ),
        ),
        // InkWell(
        //   onTap: () {
        //     provider.showOfflineCouponScreen();
        //   },
        //   child: StatCardForHeadCashier(
        //     color: Color(0xFFFDFAFF),
        //     title: 'Sales By Offline Coupon',
        //     count: '265',
        //     amount: '4526',
        //     icon: "assets/finantialManager/salesbyofflinecoupon.png",
        //     themeColor: blue51C2,
        //   ),
        // ),
        // InkWell(
        //   onTap: () {
        //     provider.showOnlineCouponScreen();
        //   },
        //   child: StatCardForHeadCashier(
        //     color: Color(0xFFFBF6F3),
        //     title: 'Sales By Online Coupon',
        //     count: '659',
        //     amount: '48512',
        //     icon: "assets/finantialManager/salesbyonlinecoupon.png",
        //     themeColor: yellowB500,
        //   ),
        // ),
        InkWell(
          onTap: () {
            DateTime day = DateTime.now();
            DateTime firstDate = DateTime(day.year, day.month, day.day);
            DateTime endDate = DateTime(day.year, day.month, day.day, 23, 59, 59, 999);
            mainprovider.fetchCustomersByPaymentTypeForHeadCashier('CARD',adminRegionId,firstDate,endDate);
            // mainprovider.fetchSeOrRouteSalesReportForHeadCashier(firstDate,endDate);
            provider.showSalesByCardScreen();

          },
          child: StatCardForHeadCashier(
            color: Color(0xFFE6FAFF),
            title: 'Sales By Card',
            count: mainprovider.totalCountByCard.toString(),
            amount: mainprovider.totalSalesByCardAmount.toString(),
            icon: "assets/finantialManager/salesbycard.png",
            themeColor: green7100,
          ),
        ),
        InkWell(
          onTap: () {
            DateTime day = DateTime.now();
            DateTime firstDate = DateTime(day.year, day.month, day.day);
            DateTime endDate = DateTime(day.year, day.month, day.day, 23, 59, 59, 999);
            mainprovider.fetchCustomersByPaymentTypeForHeadCashier('LOST',adminRegionId,firstDate,endDate);
            // mainprovider.fetchSeOrRouteSalesReportForHeadCashier(firstDate,endDate);
            provider.showPenaltyScreen();
          },
          child: StatCardForHeadCashier(
              icon: "assets/finantialManager/penalty.png",
              themeColor: red70000,
              title: 'Bottle Lost',
              count: mainprovider.totalPenaltyCount.toString(),
              amount: mainprovider.totalPenalty.toString(),
              color: Color(0xFFFFF0F0)),
        ),
        // InkWell(
        //   onTap: () {
        //     provider.showCompanyAdjustmentScreen();
        //   },
        //   child: StatCardForHeadCashier(
        //       color: Color(0xFFF7FFFF),
        //       icon: "assets/finantialManager/companyadjustment.png",
        //       themeColor: greenC500,
        //       title: 'Company Adjustment',
        //       count: '325',
        //       amount: '170'),
        // ),
        // InkWell(
        //   onTap: () {
        //     provider.showSalesByCreditScreen();
        //   },
        //   child: StatCardForHeadCashier(
        //       color: Color(0xFFF0F0FF),
        //       icon: "assets/finantialManager/salesbycredit.png",
        //       themeColor: blueAFC2,
        //       title: 'Sales By Credit',
        //       count: '362',
        //       amount: '12354'),
        // ),
        InkWell(
          onTap: () {
            DateTime day = DateTime.now();
            DateTime firstDate = DateTime(day.year, day.month, day.day);
            DateTime endDate = DateTime(day.year, day.month, day.day, 23, 59, 59, 999);
            mainprovider.fetchCustomersByPaymentTypeForHeadCashier('CREDIT',adminRegionId,firstDate,endDate);
            // mainprovider.fetchSeOrRouteSalesReportForHeadCashier(firstDate,endDate);
            provider.showCorporateCustomersScreen();
          },
          child: StatCardForHeadCashier(
              color: Color(0xFFF0FCFF),
              icon: "assets/finantialManager/corporatecustomer.png",
              themeColor: blue8ED0,
              title: 'Corporate Customers',
              subTitle2: 'Bottle Quantity',
              count: mainprovider.totalSalesByCorporateCustomersCount.toString(),
              notShowAED: true,
              amount: mainprovider.totalSalesByCorporateCustomers.toString()),
        ),
        // InkWell(
        //   onTap: () {
        //     provider.showMaintenanceChargeScreen();
        //   },
        //   child: StatCardForHeadCashier(
        //       color: Color(0xFFFDf8FE),
        //       icon: "assets/finantialManager/maintenancecharge.png",
        //       themeColor: greenA500,
        //       title: 'Maintenance Charge',
        //       count: '10',
        //       amount: '170'),
        // ),
        // InkWell(
        //   onTap: () {
        //     provider.showCouponBookSaleScreen();
        //   },
        //   child: StatCardForHeadCashier(
        //       color: Color(0xFFFDFAFE),
        //       icon: 'assets/icons/coupan.png',
        //       themeColor: Color(0xFF9913A2),
        //       title: 'Coupon Book Sale',
        //       count: '60',
        //       amount: '1875 AED'),
        // ),
      ],
    );
  }
}
