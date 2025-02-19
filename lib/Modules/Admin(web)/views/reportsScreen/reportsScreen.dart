import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/allCustomersScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/serviceAgreementReportScreen.dart';
import 'package:riviere/Modules/Admin(web)/widgets/sideBar.dart';

class ReportsScreen extends StatelessWidget {
  final List<Widget> sections = [
    AllCustomersScreen(),
    ServiceAgreementReportScreen(),
    Center(
      child: Text('Company Adjustment Report'),
    ),
    Center(
      child: Text('Customer Consumption Report'),
    ),
    Center(
      child: Text('Deposit Report'),
    ),
    Center(
      child: Text('Shifted Customers Report'),
    ),
    Center(
      child: Text('Daily Sales Report'),
    ),
    Center(
      child: Text('New Enquiries Report'),
    ),
    Center(
      child: Text('New Refferals Report'),
    ),
    Center(
      child: Text('Service Report'),
    ),
    Center(
      child: Text('Complaints Report'),
    ),
    Center(
      child: Text('Accessories Tracking Report'),
    ),
    Center(
      child: Text('Coupon Customers Report'),
    ),
    Center(
      child: Text('Coupon Redemption Report'),
    ),
    Center(
      child: Text('Coupon Issue Report'),
    ),
    Center(
      child: Text('DSR Clearance Report'),
    ),
    Center(
      child: Text('Store Report'),
    ),
    Center(
      child: Text('Customer Details Changes Report'),
    ),
    Center(
      child: Text('Sales Commission Report'),
    ),
    Center(
      child: Text('Executive Commission Report'),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final sidebarProvider =
        Provider.of<DashboardScreenProviderForAdmin>(context);

    Widget getReportsContent() {
      switch (sidebarProvider.selectedReportIndex) {
        default:
          return sections[sidebarProvider.selectedReportIndex];
      }
    }

    return Scaffold(
      backgroundColor: whiteF7F7,
      body: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AnimatedContainer(
              duration: Duration(milliseconds: 800),
              curve: Curves.easeInOut,
              width: sidebarProvider.isReportSidebarVisible ? 320.0 : 0.0,
              child: ReportSidebarForAdmin()),

          sizedBoxWT10,
          // Main Content
          Expanded(
            child: getReportsContent(),
          ),
        ],
      ),
    );
  }
}
