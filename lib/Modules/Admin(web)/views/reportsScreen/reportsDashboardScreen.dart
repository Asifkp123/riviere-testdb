import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/DSRClearanceReportScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/allCustomersScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/companyAdjustmentReportScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/complaintsReportScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/couponCustomersReport.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/couponIssueReport.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/couponRedemptionReport.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/dailySalesReportScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/depositReportScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/newEnquiriesReportScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/serviceAgreementReportScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/serviceReportScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/shiftedCustomersReportScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/storeReportScreen.dart';
import 'package:riviere/Modules/Admin(web)/widgets/sideBar.dart';

import 'existing_customers_screen.dart';
import 'foc_request_report_screen.dart';
import 'lost_adjustment_report_screen.dart';
import 'price_request_report_screen.dart';

import 'dsrCancelledReportScreen.dart';
import 'performanceReportScreen.dart';
import 'customer_consumption_report_new.dart';

class ReportsDashboardScreen extends StatefulWidget {
  const ReportsDashboardScreen({super.key});

  @override
  State<ReportsDashboardScreen> createState() => _ReportsDashboardScreenState();
}

class _ReportsDashboardScreenState extends State<ReportsDashboardScreen> {
  final List<Widget> sections = [
    AllCustomersScreen(),
    ExistingCustomersScreen(),
    ServiceAgreementReportScreen(),

    ///comment for future
    //     ComingSoonScreen(),
    CompanyAdjustmentReportScreen(),
    // CustomerConsumptionReportScreen(),
    const ReportFileScreen(),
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
    PriceRequestReportScreen(),
    FocRequestReportScreen(),
    DsrCancelledReportScreen(),
    const PerformanceReportScreen(),
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final adminProvider = Provider.of<AdminProvider>(context, listen: false);
      if (adminProvider.existingCustomersProductList.length <= 1) {
        adminProvider.getAllProducts();
      }
      if (adminProvider.regionListForRepost.length <= 1) {
        adminProvider.fetchRegionsFromFirestore();
      }
    });
  }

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
              duration: const Duration(milliseconds: 800),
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
