import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/Controllers/dashboardScreenController.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/Corporate%20Customers/views/corporate_customer_detail_screen.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/Corporate%20Customers/views/corporate_customers_screen.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/Corporate%20Customers/views/payment_history.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/DashboardScreen/views/companyAdjustmentDetailScreen.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/DashboardScreen/views/corporateCustomerDetailScreen.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/DashboardScreen/views/couponBookDetailScreen.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/DashboardScreen/views/dashboardSection.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/DashboardScreen/views/maintananceChargeDetailScreen.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/DashboardScreen/views/penaltyDetailScreen.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/DashboardScreen/views/salesByCardDetailScreen.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/DashboardScreen/views/salesByCashDetailScreen.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/DashboardScreen/views/salesByCreditScreen.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/DashboardScreen/views/salesByOfflineCuponDetailScreen.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/DashboardScreen/views/salesByOnlineDetailScreen.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/head_cashiers/head_cashiers_home.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/head_cashiers/head_cashiers_info.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/head_cashiers/total_recieved_amount_screen.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/head_cashiers/total_sales_amount_for_head_cashiers.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../credit_settlement.dart';
import '../finance_routes.dart';
import '../finance_settlement_report.dart';

class DashboardScreen extends StatelessWidget {
  final List<Widget> sections = [
    Dashboardsection(),
    HeadCashiersHome(),
    FinanceRoutes(),
    FinanceSettlementTab(),
    CreditSettlement(),
    CorporateCustomersScreen()
  ];

  @override
  Widget build(BuildContext context) {
    final sidebarProvider = Provider.of<DashboardScreenController>(context);

    return Scaffold(
      backgroundColor: whiteFFFF,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 50.0, vertical: 15),
        child: Column(
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundColor: Colors.white,
                  backgroundImage: AssetImage('assets/person.png'),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text_Widget(
                      text: 'Muhammed Ameen',
                      fontSize: font14,
                      color: blue3F9D,
                      fontweight: wt600,
                    ),
                    Text_Widget(
                      text: 'Finance Manager',
                      fontSize: font14,
                      color: grey5454,
                      fontweight: wt600,
                    ),
                  ],
                ),
                Spacer(),
                Container(
                  width: 200,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(
                      Radius.circular(30.0),
                    ),
                    color: whiteFFFF,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.5),
                        spreadRadius: 1,
                        blurRadius: 2,
                        offset: Offset(0, 1), // changes position of shadow
                      ),
                    ],
                  ),
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Search...',
                      prefixIcon: Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderSide: BorderSide(color: grey5454),
                        borderRadius: BorderRadius.all(
                          Radius.circular(30.0),
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: grey5454),
                        borderRadius: BorderRadius.all(
                          Radius.circular(30.0),
                        ),
                      ),
                      disabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: grey5454),
                        borderRadius: BorderRadius.all(
                          Radius.circular(30.0),
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(30.0)),
                      ),
                    ),
                  ),
                )
              ],
            ),
            sizedBoxHT10,
            Expanded(
              child: Row(
                children: [
                  // Sidebar
                  //AnimatedMenuButton(),
                  Sidebar(),
                  sizedBoxWT10,
                  // Main Content
                  Expanded(
                    child: sidebarProvider.showSalesByCard == true &&
                            sidebarProvider.selectedIndex == 0
                        ? SalesByCardDetailScreen()
                        : sidebarProvider.showSalesByCash == true &&
                                sidebarProvider.selectedIndex == 0
                            ? SalesByCashDetailScreen()
                            : sidebarProvider.showSalesByCreditDetailScreen == true &&
                                    sidebarProvider.selectedIndex == 0
                                ? SalesByCreditDetailScreen()
                                : sidebarProvider.showSalesByOnlineCouponDetailScreen ==
                                            true &&
                                        sidebarProvider.selectedIndex == 0
                                    ? SalesByOnlineDetailScreen()
                                    : sidebarProvider.showCompanyAdjustmentDetailScreen ==
                                                true &&
                                            sidebarProvider.selectedIndex == 0
                                        ? CompanyAdjustmentDetailScreen()
                                        : sidebarProvider.showPenaltyDetailScreen ==
                                                    true &&
                                                sidebarProvider.selectedIndex ==
                                                    0
                                            ? PenaltyDetailScreen()
                                            : sidebarProvider.showSalesByOfflineCouponDetailScreen ==
                                                        true &&
                                                    sidebarProvider.selectedIndex ==
                                                        0
                                                ? SalesByOfflineDetailScreen()
                                                : sidebarProvider.showCorporateCustomersDetailScreen ==
                                                            true &&
                                                        sidebarProvider.selectedIndex ==
                                                            0
                                                    ? CorporateCustomerDetailScreen()
                                                    : sidebarProvider.showMaintenanceChargeDetailScreen ==
                                                                true &&
                                                            sidebarProvider.selectedIndex ==
                                                                0
                                                        ? MaintenanceChargeDetailScreen()
                                                        : sidebarProvider.showCouponBookSaleDetailScreen ==
                                                                    true &&
                                                                sidebarProvider.selectedIndex == 0
                                                            ? CouponBookSaleDetailScreen()
                                                            : sidebarProvider.showPaymentHistoryScreen == true && sidebarProvider.selectedIndex == 5
                                                                ? PaymentHistory()
                                                                : sidebarProvider.showCorporateCustomer2DetailScreen == true && sidebarProvider.selectedIndex == 5
                                                                    ? CorporateCustomer2DetailScreen()
                                                                    : sidebarProvider.showHeadCashierTotalSalesScreen == true && sidebarProvider.selectedIndex == 1
                                                                        ? TotalSalesAmountForHeadCashiers()
                                                                        : sidebarProvider.showTotalReceivedDetailScreen == true && sidebarProvider.selectedIndex == 1
                                                                            ? TotalReceivedAmountScreen()
                                                                            : sidebarProvider.showHeadCashierInfoScreen == true && sidebarProvider.selectedIndex == 1
                                                                                ? HeadCashiersInfo()

                                                                                // : sidebarProvider.showCompanyAdjustmentDetailScreen ==
                                                                                //         false
                                                                                //     ? Dashboardsection()
                                                                                : sections[sidebarProvider.selectedIndex],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Sidebar Widget
class Sidebar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final sidebarProvider = Provider.of<DashboardScreenController>(context);

    return Container(
      width: 250,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 2,
            offset: Offset(0, 3), // changes position of shadow
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        children: [
          SidebarItem(
            icon: Icons.dashboard,
            label: 'Dashboard',
            selected: sidebarProvider.selectedIndex == 0,
            onTap: () => sidebarProvider.setSelectedIndex(0),
          ),
          SidebarItem(
            icon: Icons.person,
            label: 'Head Cashiers',
            selected: sidebarProvider.selectedIndex == 1,
            onTap: () => sidebarProvider.setSelectedIndex(1),
          ),
          SidebarItem(
            icon: Icons.trending_up,
            label: 'Routs',
            selected: sidebarProvider.selectedIndex == 2,
            onTap: () => sidebarProvider.setSelectedIndex(2),
          ),
          SidebarItem(
            icon: Icons.receipt,
            label: 'Settlement Report',
            selected: sidebarProvider.selectedIndex == 3,
            onTap: () => sidebarProvider.setSelectedIndex(3),
          ),
          SidebarItem(
            icon: Icons.credit_card,
            label: 'Credit Settlement',
            selected: sidebarProvider.selectedIndex == 4,
            onTap: () => sidebarProvider.setSelectedIndex(4),
          ),
          SidebarItem(
            icon: Icons.business,
            label: 'Corporate Customers',
            selected: sidebarProvider.selectedIndex == 5,
            onTap: () => sidebarProvider.setSelectedIndex(5),
          ),
        ],
      ),
    );
  }
}

// Sidebar Item Widget
class SidebarItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  SidebarItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: 200, padding: EdgeInsets.symmetric(vertical: 5),
        margin: EdgeInsets.symmetric(
            vertical: 10, horizontal: 20), // Add spacing between items
        decoration: BoxDecoration(
          color: selected
              ? Color(0xFF2C4BA6)
              : Colors.transparent, // Background color
          borderRadius: selected
              ? BorderRadius.only(
                  topRight: Radius.circular(30),
                  bottomRight: Radius.circular(30))
              : BorderRadius.zero,
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: selected ? Colors.white : Colors.black87, // Icon color
            ),
            Text(
              label,
              style: TextStyle(
                fontSize: 16,
                color: selected ? Colors.white : Colors.black87, // Text color
                fontWeight: selected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Filter Buttons Widget
class FilterButtons extends StatelessWidget {
  FilterButtons({
    Key? key,
  }) : super(key: key);

  final List<String> cities = [
    'All',
    'Abu Dhabi',
    'Dubai',
    'Sharjah',
    'Ajman',
    'Al Ain'
  ];

  @override
  Widget build(BuildContext context) {
    final filterProvider = Provider.of<DashboardScreenController>(context);
    return Row(
      children: cities.map((city) {
        return Padding(
          padding: const EdgeInsets.only(right: 8),
          child: GestureDetector(
            onTap: () {
              filterProvider.setSelectedCity(city);
            },
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 15, vertical: 5),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                border: Border.all(
                    color: filterProvider.selectedCity == city
                        ? blue3F9D
                        : Colors.grey,
                    width: 1),
                color: filterProvider.selectedCity == city
                    ? blue3F9D
                    : Colors.white,
              ),
              child: Center(
                child: Text(
                  city,
                  style: TextStyle(
                    color: filterProvider.selectedCity == city
                        ? Colors.white
                        : Colors.black,
                  ),
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

// Sale Amount Cards Widget
class SaleAmountCards extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final filterProvider = Provider.of<DashboardScreenController>(context);
    return filterProvider.selectedCity == 'All'
        ? GridView(
            shrinkWrap: true,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 5, mainAxisExtent: 85, crossAxisSpacing: 16),
            children: [
              AmountCard(title: 'Abu Dhabi', amount: 'AED 20,000'),
              AmountCard(title: 'Dubai', amount: 'AED 20,000'),
              AmountCard(title: 'Sharjah', amount: 'AED 20,000'),
              AmountCard(title: 'Ajman', amount: 'AED 20,000'),
              AmountCard(title: 'Al Ain', amount: 'AED 20,000'),
            ],
          )
        : filterProvider.selectedCity == 'Abu Dhabi'
            ? Align(
                alignment: Alignment.centerLeft,
                child: AmountCard(title: 'Abu Dubai', amount: 'AED 20,000'))
            : filterProvider.selectedCity == 'Dubai'
                ? Align(
                    alignment: Alignment.centerLeft,
                    child: AmountCard(title: 'Dubai', amount: 'AED 20,000'))
                : filterProvider.selectedCity == 'Sharjah'
                    ? Align(
                        alignment: Alignment.centerLeft,
                        child:
                            AmountCard(title: 'Sharjah', amount: 'AED 20,000'))
                    : filterProvider.selectedCity == 'Ajman'
                        ? Align(
                            alignment: Alignment.centerLeft,
                            child: AmountCard(
                                title: 'Ajman', amount: 'AED 20,000'))
                        : Align(
                            alignment: Alignment.centerLeft,
                            child: AmountCard(
                                title: 'Al Ain', amount: 'AED 20,000'));
  }
}

// Amount Card Widget
class AmountCard extends StatelessWidget {
  final String title;
  final String amount;

  AmountCard({required this.title, required this.amount});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.withOpacity(0.1),
            spreadRadius: 3,
            blurRadius: 3,
            offset: Offset(0, 3), // changes position of shadow
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(title,
              style:
                  TextStyle(fontSize: 18, color: grey5454, fontWeight: wt400)),
          Text(amount,
              style: TextStyle(
                  fontSize: 20, fontWeight: FontWeight.w600, color: black0000)),
        ],
      ),
    );
  }
}

// Stats Grid Widget
class StatsGrid extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenController>(context);
    return GridView(
      shrinkWrap: true,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          mainAxisExtent: 120),
      children: [
        TotalAmountCard(
            title: "Total Sales Amount",
            amount: '13,360',
            amountColor: blue3F9D),
        TotalAmountCard(
            title: "Total Received Amount",
            amount: '13,060',
            amountColor: Colors.green),
        InkWell(
          onTap: () {
            provider.showSalesByCashScreen();
          },
          child: StatCard(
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
          child: StatCard(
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
          child: StatCard(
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
          child: StatCard(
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
          child: StatCard(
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
          child: StatCard(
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
          child: StatCard(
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
          child: StatCard(
              color: Color(0xFFF0FCFF),
              icon: "assets/finantialManager/corporatecustomer.png",
              themeColor: blue8ED0,
              title: 'Corporate Customers',
              count: '20',
              amount: '280 Bottles'),
        ),
        InkWell(
          onTap: () {
            provider.showMaintenanceChargeScreen();
          },
          child: StatCard(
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
          child: StatCard(
              color: Color(0xFFFDFAFE),
              icon: 'assets/icons/coupan.png',
              themeColor: Color(0xFF9913A2),
              title: 'Coupon Book Sale',
              count: '60',
              amount: '1875'),
        ),
      ],
    );
  }
}

class TotalAmountCard extends StatelessWidget {
  final String title;
  final String amount;
  final Color amountColor;

  TotalAmountCard(
      {required this.title, required this.amount, required this.amountColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        image: DecorationImage(
            image: AssetImage(
              'assets/icons/FrameBg1.png',
            ),
            fit: BoxFit.cover),
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            spreadRadius: 1,
            blurRadius: 7,
            offset: Offset(0, 1), // changes position of shadow
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text("$amount AED",
              style: TextStyle(
                  fontSize: 32,
                  color: amountColor,
                  fontWeight: FontWeight.w900)),
          Text(title,
              style: TextStyle(
                  fontSize: 12, fontWeight: FontWeight.w500, color: grey5454)),
        ],
      ),
    );
  }
}

// Stat Card Widget
class StatCard extends StatelessWidget {
  final String title;
  final String? count;
  final String? amount;
  final String value;
  final Color? color;
  final String icon;
  // final Color iconColor;
  final Color themeColor;

  StatCard({
    required this.title,
    this.count,
    this.amount,
    this.value = '',
    this.color,
    required this.icon,
    //required this.iconColor,
    required this.themeColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        image: DecorationImage(
            image: AssetImage(
              'assets/icons/FrameBg1.png',
            ),
            fit: BoxFit.cover),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            spreadRadius: 1,
            blurRadius: 7,
            offset: Offset(0, 1), // changes position of shadow
          ),
        ],
        color: color ?? Colors.grey.shade100,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            decoration: BoxDecoration(
                color: whiteEBEB, borderRadius: BorderRadius.circular(30)),
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(
                  scale: 4,
                  icon,
                  color: themeColor,
                ),
                sizedBoxWT10,
                Text(title,
                    style:
                        TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
              ],
            ),
          ),
          Spacer(),
          if (value.isNotEmpty)
            Text(value,
                style: TextStyle(fontSize: 16, color: color ?? Colors.black)),
          if (count != null && amount != null)
            Row(
              children: [
                Column(
                  children: [
                    Text('$count',
                        style: TextStyle(
                            fontSize: 24,
                            color: themeColor,
                            fontWeight: wt600)),
                    Text('Count',
                        style: TextStyle(
                            fontSize: 12, color: grey5454, fontWeight: wt500)),
                  ],
                ),
                Spacer(),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text('$amount',
                            style: TextStyle(
                                fontSize: 24,
                                color: themeColor,
                                fontWeight: wt600)),
                        Text(' AED',
                            style: TextStyle(
                                fontSize: 17,
                                color: grey5454,
                                fontWeight: wt600)),
                      ],
                    ),
                    Text('Amount',
                        style: TextStyle(
                            fontSize: 12, color: grey5454, fontWeight: wt500)),
                  ],
                ),
              ],
            ),
        ],
      ),
    );
  }
}

class CouponCard extends StatelessWidget {
  const CouponCard({super.key, required this.couponCode, required this.count});
  final String couponCode;
  final String count;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        image: DecorationImage(
            image: AssetImage(
              'assets/icons/FrameBg1.png',
            ),
            fit: BoxFit.cover),
        color: Color(0xFFFDf8FE),
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            spreadRadius: 1,
            blurRadius: 7,
            offset: Offset(0, 1), // changes position of shadow
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Coupon $couponCode AED",
              style: TextStyle(
                  fontSize: 14, color: black0000, fontWeight: FontWeight.w600)),
          sizedBoxHT10,
          Row(
            children: [
              CircleAvatar(
                radius: 16,
                child: Center(
                  child: Image.asset(
                    'assets/icons/coupan.png',
                    scale: 4,
                    color: Color(0xFF9913A2),
                  ),
                ),
              ),
              Text(count,
                  style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF9913A2))),
            ],
          ),
        ],
      ),
    );
  }
}

class CouponCardSection extends StatelessWidget {
  const CouponCardSection({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView(
      shrinkWrap: true,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4, mainAxisExtent: 100, crossAxisSpacing: 16),
      children: [
        CouponCard(couponCode: '375', count: '180'),
        CouponCard(couponCode: '380', count: '180'),
        CouponCard(couponCode: '385', count: '180'),
        CouponCard(couponCode: '390', count: '180'),
      ],
    );
  }
}

class AnimatedMenuButton extends StatefulWidget {
  const AnimatedMenuButton({super.key});

  @override
  State<AnimatedMenuButton> createState() => _AnimatedMenuButtonState();
}

class _AnimatedMenuButtonState extends State<AnimatedMenuButton> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Stack(
        children: [
          AnimatedPositioned(
            top: 6 + selectedIndex * 70,
            duration: const Duration(
              milliseconds: 500,
            ),
            curve: Curves.elasticOut,
            child: Container(
              height: 56,
              width: 250,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.deepPurpleAccent),
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              NavigationItem(
                isSelected: selectedIndex == 0,
                onClick: () {
                  setState(() {
                    selectedIndex = 0;
                  });
                },
              ),
              NavigationItem(
                isSelected: selectedIndex == 1,
                onClick: () {
                  setState(() {
                    selectedIndex = 1;
                  });
                },
              ),
              NavigationItem(
                isSelected: selectedIndex == 2,
                onClick: () {
                  setState(() {
                    selectedIndex = 2;
                  });
                },
              )
            ],
          )
        ],
      ),
    );
  }
}

class NavigationItem extends StatelessWidget {
  final bool isSelected;
  final Function()? onClick;

  const NavigationItem({super.key, this.isSelected = false, this.onClick});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: InkWell(
        onTap: onClick,
        borderRadius: BorderRadius.circular(16),
        child: SizedBox(
          height: 50,
          width: MediaQuery.of(context).size.width,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              TweenAnimationBuilder(
                  tween: ColorTween(
                    begin: isSelected ? Colors.grey : Colors.white,
                    end: isSelected ? Colors.white : Colors.grey,
                  ),
                  duration: const Duration(milliseconds: 100),
                  builder: (context, value, _) => Icon(
                        Icons.account_balance_outlined,
                        color: value as Color,
                      )),
              const SizedBox(
                width: 16,
              ),

              /// Same Following
              Expanded(
                child: TweenAnimationBuilder(
                    tween: ColorTween(
                      begin: isSelected ? Colors.grey : Colors.white,
                      end: isSelected ? Colors.white : Colors.grey,
                    ),
                    duration: const Duration(milliseconds: 100),
                    builder: (context, value, _) => Text(
                          "Navigation Item",
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(color: value as Color),
                        )),
              )
            ],
          ),
        ),
      ),
    );
  }
}
