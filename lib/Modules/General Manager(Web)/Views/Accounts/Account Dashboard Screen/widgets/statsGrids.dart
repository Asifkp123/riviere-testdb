import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Controllers/dashboardScreenControllerForGM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Accounts/Account%20Dashboard%20Screen/widgets/statCard.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Accounts/Account%20Dashboard%20Screen/widgets/totalAmountCard.dart';
import 'package:riviere/Providers/MainProvider.dart';

class StatsGridGM extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenControllerForGM>(context);
    return Consumer<MainProvider>(builder: (context, value, child) {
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
              provider.showTotalSalesAmountScreen();
            },
            child: TotalAmountCard(
                title: "Total Sales Amount",
                amount: value.currentAccountTab == 'All'
                    ? '13,360'
                    : value.currentAccountTab == 'Abu Dhabi'
                        ? '10,000'
                        : value.currentAccountTab == 'Dubai'
                            ? '23,000'
                            : value.currentAccountTab == 'Sharjah'
                                ? '21,000'
                                : value.currentAccountTab == 'Ajman'
                                    ? '09,000'
                                    : '06,000',
                amountColor: blue3F9D),
          ),
          InkWell(
            onTap: () {
              provider.showTotalReceivedScreen();
            },
            child: TotalAmountCard(
                title: "Total Received Amount",
                amount: value.currentAccountTab == 'All'
                    ? '13,360'
                    : value.currentAccountTab == 'Abu Dhabi'
                        ? '10,000'
                        : value.currentAccountTab == 'Dubai'
                            ? '23,000'
                            : value.currentAccountTab == 'Sharjah'
                                ? '21,000'
                                : value.currentAccountTab == 'Ajman'
                                    ? '09,000'
                                    : '06,000',
                amountColor: Colors.green),
          ),
          InkWell(
            onTap: () {
              provider.showSalesByCashScreen();
            },
            child: StatCardGM(
              color: Color(0xFFFFF7F1),
              title: 'Sales By Cash',
              count: '562',
              amount: '4513',
              icon: "assets/finantialManager/salesbycash.png",
              themeColor: orange770A,
            ),
          ),
          InkWell(
            onTap: () {
              provider.showOfflineCouponScreen();
            },
            child: StatCardGM(
              color: Color(0xFFFDFAFF),
              title: 'Sales By Offline Coupon',
              count: '265',
              amount: '4526',
              icon: "assets/finantialManager/salesbyofflinecoupon.png",
              themeColor: blue51C2,
            ),
          ),
          InkWell(
            onTap: () {
              provider.showOnlineCouponScreen();
            },
            child: StatCardGM(
              color: Color(0xFFFBF6F3),
              title: 'Sales By Online Coupon',
              count: '659',
              amount: '48512',
              icon: "assets/finantialManager/salesbyonlinecoupon.png",
              themeColor: yellowB500,
            ),
          ),
          InkWell(
            onTap: () {
              provider.showSalesByCardScreen();
            },
            child: StatCardGM(
              color: Color(0xFFE6FAFF),
              title: 'Sales By Card',
              count: '236',
              amount: '2562',
              icon: "assets/finantialManager/salesbycard.png",
              themeColor: green7100,
            ),
          ),
          InkWell(
            onTap: () {
              provider.showPenaltyScreen();
            },
            child: StatCardGM(
                icon: "assets/finantialManager/penalty.png",
                themeColor: red70000,
                title: 'Penalty',
                count: '452',
                amount: '45253',
                color: Color(0xFFFFF0F0)),
          ),
          InkWell(
            onTap: () {
              provider.showCompanyAdjustmentScreen();
            },
            child: StatCardGM(
                color: Color(0xFFF7FFFF),
                icon: "assets/finantialManager/companyadjustment.png",
                themeColor: greenC500,
                title: 'Company Adjustment',
                count: '325',
                amount: '170'),
          ),
          InkWell(
            onTap: () {
              provider.showSalesByCreditScreen();
            },
            child: StatCardGM(
                color: Color(0xFFF0F0FF),
                icon: "assets/finantialManager/salesbycredit.png",
                themeColor: blueAFC2,
                title: 'Sales By Credit',
                count: '362',
                amount: '12354'),
          ),
          InkWell(
            onTap: () {
              provider.showCorporateCustomersScreen();
            },
            child: StatCardGM(
                color: Color(0xFFF0FCFF),
                icon: "assets/finantialManager/corporatecustomer.png",
                themeColor: blue8ED0,
                title: 'Corporate Customers',
                subTitle2: 'Bottle Quantity',
                count: '20',
                notShowAED: true,
                amount: '280'),
          ),
          InkWell(
            onTap: () {
              provider.showMaintenanceChargeScreen();
            },
            child: StatCardGM(
                color: Color(0xFFFDf8FE),
                icon: "assets/finantialManager/maintenancecharge.png",
                themeColor: greenA500,
                title: 'Maintenance Charge',
                count: '10',
                amount: '170'),
          ),
          InkWell(
            onTap: () {
              provider.showCouponBookSaleScreen();
            },
            child: StatCardGM(
                color: Color(0xFFFDFAFE),
                icon: 'assets/icons/coupan.png',
                themeColor: Color(0xFF9913A2),
                title: 'Coupon Book Sale',
                count: '60',
                amount: '1875 AED'),
          ),
        ],
      );
    });
  }
}
