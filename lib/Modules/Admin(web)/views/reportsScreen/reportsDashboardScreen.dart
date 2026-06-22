import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/views/companyAdjustmentScreen/lostAdjustmentTabScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/DSRClearanceReportScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/accessoriesTrackingReportScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/allCustomersScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/companyAdjustmentReportScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/complaintsReportScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/couponCustomersReport.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/couponIssueReport.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/couponRedemptionReport.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/customerConsumptionReportScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/dailySalesReportScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/depositReportScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/newEnquiriesReportScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/newReferalsReportScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/serviceAgreementReportScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/serviceReportScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/shiftedCustomersReportScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/storeReportScreen.dart';
import 'package:riviere/Modules/Admin(web)/widgets/sideBar.dart';

import '../../../../Constants/comingSoon_view.dart';
import '../../controllers/admin_controllers.dart';
import '../companyAdjustmentScreen/companyAdjustmentScreen.dart';
import 'existing_customers_screen.dart';
import 'lost_adjustment_report_screen.dart';
import '../../../../Modules/Branch Manager (web)/views/HomeScreen/ReportScreen/pricerequestreport.dart';
import '../../../../Modules/Branch Manager (web)/views/HomeScreen/ReportScreen/focrequestreport.dart';
import 'dsrCancelledReportScreen.dart';

class ReportsDashboardScreen extends StatelessWidget {
  final List<Widget> sections = [
    AllCustomersScreen(),
    ExistingCustomersScreen(),
    ServiceAgreementReportScreen(),

    ///comment for future
    //     ComingSoonScreen(),
    CompanyAdjustmentReportScreen(),
    CustomerConsumptionReportScreen(),
    DepositReportScreen(),
    ShiftedCustomersReportScreen(),
    DailySalesReportScreen(),
    NewEnquiriesReportScreen(),
    // NewReferalsReportScreen(),
    // ComingSoonScreen(),
    // ComingSoonScreen(),

    ServiceReportScreen(),
    ComplaintsReportScreen(),
    // AccessoriesTrackingReportScreen(),
    // ComingSoonScreen(),
    CouponCustomersReport(),
    // ComingSoonScreen(),
    // ComingSoonScreen(),
    // ComingSoonScreen(),
    // ComingSoonScreen(),
    // ComingSoonScreen(),

    CouponRedemptionReport(),
    CouponIssueReport(),
    DSRClearanceReportScreen(),
    StoreReportScreen(),
    LostAdjustmentReportScreen(),
    PriceRequestReportBM(),
    FOCReportBM(),
    DsrCancelledReportScreen(),
    // ComingSoonScreen(),
    // ComingSoonScreen(),
    // ComingSoonScreen(),

    // Center(
    //   child: Text('Customer Details Changes Report'),
    // ),
    // Center(
    //   child: Text('Sales Commission Report'),
    // ),
    // Center(
    //   child: Text('Executive Commission Report'),
    // ),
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
              width: sidebarProvider.isReportSidebarVisible ? 260.0 : 0.0,
              child: ReportSidebarForAdmin(userRole: 'admin')),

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
