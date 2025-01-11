import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/dashboardScreenControllerForBM.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/DashboardScreen/widgets/statCard.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/DashboardScreen/widgets/totalAmountCard.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Accounts/widget/status_crd.dart';

class status_Grid extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenControllerForBM>(context);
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
              amount: '13,360',
              amountColor: blue3F9D),
        ),
        InkWell(
          onTap: () {
            provider.showTotalReceivedScreen();
          },
          child: TotalAmountCard(
              title: "Total Received Amount",
              amount: '10,460',
              amountColor: Colors.green),
        ),
        InkWell(
          onTap: () {
            provider.showSalesByCashScreen();
          },
          child: status_crd(
            color: whiteFFFF,
            title: 'Sales By Cash',
            count: '20',
            amount: '170',
            icon: "assets/finantialManager/salesbycash.png",
            themeColor: orange770A,
          ),
        ),
        //credit
        InkWell(
          onTap: () {
            provider.showSalesByCreditScreen();
          },
          child: status_crd(
              color: whiteFFFF,
              icon: "assets/finantialManager/salesbycredit.png",
              themeColor: blueAFC2,
              title: 'Sales By Credit',
              count: '20',
              amount: '170'),
        ),
        InkWell(
          onTap: () {
            provider.showOfflineCouponScreen();
          },
          child: status_crd(
            color: whiteFFFF,
            title: 'Sales By Offline Coupon',
            count: '20',
            amount: '170',
            icon: "assets/finantialManager/salesbyofflinecoupon.png",
            themeColor: blue51C2,
          ),
        ),
        InkWell(
          onTap: () {
            provider.showOnlineCouponScreen();
          },
          child: status_crd(
            color: whiteFFFF,
            title: 'Sales By Online Coupon',
            count: '20',
            amount: '170',
            icon: "assets/finantialManager/salesbyonlinecoupon.png",
            themeColor: yellowB500,
          ),
        ),
        InkWell(
          onTap: () {
            provider.showSalesByCardScreen();
          },
          child: status_crd(
            color: whiteFFFF,
            title: 'Sales By Card',
            count: '20',
            amount: '170',
            icon: "assets/finantialManager/salesbycard.png",
            themeColor: green7100,
          ),
        ),
        InkWell(
          onTap: () {
            provider.showPenaltyScreen();
          },
          child: status_crd(
            color: whiteFFFF,
              icon: "assets/finantialManager/penalty.png",
              themeColor: red70000,
              title: 'Penalty',
              count: '452',
              amount: '45253',
             ),
        ),
        InkWell(
          onTap: () {
            provider.showCompanyAdjustmentScreen();
          },
          child: status_crd(
              color: whiteFFFF,
              icon: "assets/finantialManager/companyadjustment.png",
              themeColor: greenC500,
              title: 'Company Adjustment',
              count: '325',
              amount: '170'),
        ),

        InkWell(
          onTap: () {
            provider.showCorporateCustomersScreen();
          },
          child: status_crd(
              color: whiteFFFF,
              icon: "assets/finantialManager/corporatecustomer.png",
              themeColor: blue8ED0,
              title: 'Corporate Customers',
              subTitle2: 'Bottle Quantity',
              count: '20',
              notShowAED: true,
              amount: '280'),
        ),
        // InkWell(
        //   onTap: () {
        //     provider.showMaintenanceChargeScreen();
        //   },
        //   child: StatCard(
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
        //   child: StatCard(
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
