import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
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
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/lost_adjustment_report_screen.dart';
import 'package:riviere/Modules/Admin(web)/widgets/sideBar.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/HomeScreen/ReportScreen/focrequestreport.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/HomeScreen/ReportScreen/pricerequestreport.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Home/ReportScreen/FOCReportGM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Home/ReportScreen/PriceRequestReportGM.dart';

import '../../../../../Constants/comingSoon_view.dart';
import '../../../../Admin(web)/controllers/admin_controllers.dart';
import '../../../Providers/branch_manager_provider.dart';
import 'CompanyAdjustmentReportScreen.dart';
import 'ComplaintsReportScreen.dart';
import 'CouponCustomersReport.dart';
import 'CustomerConsumptionReportScreen.dart';
import 'DailySalesReportScreen.dart';
import 'DepositReportScreen.dart';
import 'NewEnquiriesReportScreen.dart';
import 'ServiceAgreementReportScreenBM.dart';
import 'ServiceReportScreen.dart';
import 'ShiftedCustomersReportScreen.dart';
import '../../../../Admin(web)/views/reportsScreen/existing_customers_screen.dart';
import '../../../../Admin(web)/views/reportsScreen/dsrCancelledReportScreen.dart';
import '../../../../Admin(web)/views/reportsScreen/performanceReportScreen.dart';

class ReportScreen_BM extends StatelessWidget {
  final String userRole;
  final String? regionId;
  final String? regionName;
  ReportScreen_BM({
    Key? key,
    required this.userRole,
    this.regionId,
    this.regionName,
  }) : super(key: key);
  // final List<Widget> sections = [
  //   Consumer<BranchManagerProvider>(builder: (context, adminPro, child) {
  //     // adminPro.searchControllerforCustomerReport.clear();
  //     return AllCustomersScreen();
  //   }
  //   ),
  //   ServiceAgreementReportScreenBM(),
  //   ///comment for future
  //   //     ComingSoonScreen(),
  //   // CompanyAdjustmentReportScreenBM(),
  //   CustomerConsumptionReportScreenBM(),
  //   DepositReportScreenBM(),
  //   // ShiftedCustomersReportScreenBM(),
  //   DailySalesReportScreenBM(),
  //   NewEnquiriesReportScreenBM(),
  //   // NewReferalsReportScreen(),
  //   ComingSoonScreen(),
  //   // NewReferalsReportScreen(),
  //   // ComingSoonScreen(),
  //   // ComingSoonScreen(),
  //
  //   // ServiceReportScreen(),
  //   ComplaintsReportScreenBM(),
  //   // AccessoriesTrackingReportScreen(),
  //   // ComingSoonScreen(),
  //   CouponCustomersReport(),
  //   // ComingSoonScreen(),
  //   // ComingSoonScreen(),
  //   // ComingSoonScreen(),
  //   // ComingSoonScreen(),
  //   // ComingSoonScreen(),
  //
  //
  //   // CouponRedemptionReport(),
  //   // CouponIssueReport(),
  //   // DSRClearanceReportScreen(),
  //   StoreReportScreen(),
  //   // ComingSoonScreen(),
  //   // ComingSoonScreen(),
  //   // ComingSoonScreen(),
  //
  //   // Center(
  //   //   child: Text('Customer Details Changes Report'),
  //   // ),
  //   // Center(
  //   //   child: Text('Sales Commission Report'),
  //   // ),
  //   // Center(
  //   //   child: Text('Executive Commission Report'),
  //   // ),
  // ];
  // final List<Widget> sections = [...];
  List<Widget> get sections => [
        AllCustomersScreen(),
        ExistingCustomersScreen(),
        ServiceAgreementReportScreen(),

        ///comment for future
        //     ComingSoonScreen(),
        CompanyAdjustmentReportScreen(),
        CustomerConsumptionReportScreen(),
        DepositReportScreen(),
         // ShiftedCustomersReportScreen(),
        ShiftedCustomersReportScreen(),
        DailySalesReportScreen(),
        NewEnquiriesReportScreen(),
          // NewReferalsReportScreen(),
        // ComingSoonScreen(),
        // ComingSoonScreen(),

        // ServiceReportScreen(),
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

        // CouponRedemptionReport(),
        // CouponIssueReport(),
          // StoreReportScreen(),
             // ComingSoonScreen(),
        // ComingSoonScreen(),
        CouponRedemptionReport(),
        CouponIssueReport(),
        DSRClearanceReportScreen(
          userRole: userRole,
          branchRegion: regionName,
        ),
        StoreReportScreen(
          userRole: userRole,
          branchRegionId: regionId,
          branchRegionName: regionName,
        ),
        LostAdjustmentReportScreen(
          userRole: userRole,
          branchRegion: regionName,
        ),
        userRole == 'General Manager'
            ? const PriceRequestReportGM()
            : const PriceRequestReportBM(), // index 17
        userRole == 'General Manager'
            ? FOCReportGM()
            : FOCReportBM(), // index 18
        DsrCancelledReportScreen(), // index 19
        const PerformanceReportScreen(), // index 20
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
              child: ReportSidebarForAdmin(userRole: userRole)),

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
