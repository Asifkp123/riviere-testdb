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
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/customer_consumption_report_new.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/dailySalesReportScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/depositReportScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/newEnquiriesReportScreen.dart';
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
import '../../../../Admin(web)/views/reportsScreen/existing_customers_screen.dart';
import '../../../../Admin(web)/views/reportsScreen/dsrCancelledReportScreen.dart';
import '../../../../Admin(web)/views/reportsScreen/performanceReportScreen.dart';
import '../../../../Admin(web)/views/reportsScreen/re_active_report_screen.dart';

class ReportScreen_BM extends StatefulWidget {
  final String userRole;
  final String? regionId;
  final String? regionName;
  const ReportScreen_BM({
    Key? key,
    required this.userRole,
    this.regionId,
    this.regionName,
  }) : super(key: key);

  @override
  State<ReportScreen_BM> createState() => _ReportScreen_BMState();
}

class _ReportScreen_BMState extends State<ReportScreen_BM> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final adminProvider = Provider.of<AdminProvider>(context, listen: false);
      if (adminProvider.regionListForRepost.length <= 1) {
        adminProvider.fetchRegionsFromFirestore();
      }
    });
  }

  Widget _buildReportSection(int index) {
    switch (index) {
      case 0:
        return AllCustomersScreen(
          userRole: widget.userRole,
          branchRegion: widget.regionName,
          branchRegionId: widget.regionId,
        );
      case 1:
        return ExistingCustomersScreen(
          userRole: widget.userRole,
          branchRegion: widget.regionName,
          branchRegionId: widget.regionId,
        );
      case 2:
        return ServiceAgreementReportScreen(
          userRole: widget.userRole,
          branchRegion: widget.regionName,
          branchRegionId: widget.regionId,
        );
      case 3:
        return CompanyAdjustmentReportScreen(
          userRole: widget.userRole,
          branchRegion: widget.regionName,
          branchRegionId: widget.regionId,
        );
      case 4:
        return ReportFileScreen(
          userRole: widget.userRole,
          branchRegion: widget.regionName,
          branchRegionId: widget.regionId,
        );
      case 5:
        return DepositReportScreen(
          userRole: widget.userRole,
          branchRegion: widget.regionName,
          branchRegionId: widget.regionId,
        );
      case 6:
        return ShiftedCustomersReportScreen(
          userRole: widget.userRole,
          branchRegion: widget.regionName,
          branchRegionId: widget.regionId,
        );
      case 7:
        return DailySalesReportScreen(
          userRole: widget.userRole,
          branchRegion: widget.regionName,
          branchRegionId: widget.regionId,
        );
      case 8:
        return NewEnquiriesReportScreen(
          userRole: widget.userRole,
          branchRegion: widget.regionName,
          branchRegionId: widget.regionId,
        );
      case 9:
        return ServiceReportScreen(
          userRole: widget.userRole,
          branchRegion: widget.regionName,
          branchRegionId: widget.regionId,
        );
      case 10:
        return ComplaintsReportScreen(
          userRole: widget.userRole,
          branchRegion: widget.regionName,
          branchRegionId: widget.regionId,
        );
      case 11:
        return CouponCustomersReport(
          userRole: widget.userRole,
          branchRegion: widget.regionName,
          branchRegionId: widget.regionId,
        );
      case 12:
        return CouponRedemptionReport(
          userRole: widget.userRole,
          branchRegion: widget.regionName,
          branchRegionId: widget.regionId,
        );
      case 13:
        return CouponIssueReport(
          userRole: widget.userRole,
          branchRegion: widget.regionName,
          branchRegionId: widget.regionId,
        );
      case 14:
        return DSRClearanceReportScreen(
          userRole: widget.userRole,
          branchRegion: widget.regionName,
          branchRegionId: widget.regionId,
        );
      case 15:
        return StoreReportScreen(
          userRole: widget.userRole,
          branchRegionId: widget.regionId,
          branchRegionName: widget.regionName,
        );
      case 16:
        return LostAdjustmentReportScreen(
          userRole: widget.userRole,
          branchRegion: widget.regionName,
          branchRegionId: widget.regionId,
        );
      case 17:
        return widget.userRole == 'General Manager'
            ? const PriceRequestReportGM()
            : PriceRequestReportBM(
                userRole: widget.userRole,
                branchRegion: widget.regionName,
                branchRegionId: widget.regionId,
              );
      case 18:
        return widget.userRole == 'General Manager'
            ? FOCReportGM()
            : FOCReportBM(
                userRole: widget.userRole,
                branchRegion: widget.regionName,
                branchRegionId: widget.regionId,
              );
      case 19:
        return DsrCancelledReportScreen(
          userRole: widget.userRole,
          branchRegion: widget.regionName,
          branchRegionId: widget.regionId,
        );
      case 20:
        return PerformanceReportScreen(
          userRole: widget.userRole,
          branchRegion: widget.regionName,
          branchRegionId: widget.regionId,
        );
      case 21:
        return ReActiveReportScreen(
          userRole: widget.userRole,
          branchRegion: widget.regionName,
          branchRegionId: widget.regionId,
        );
      default:
        return AllCustomersScreen(
          userRole: widget.userRole,
          branchRegion: widget.regionName,
          branchRegionId: widget.regionId,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final sidebarProvider =
        Provider.of<DashboardScreenProviderForAdmin>(context);

    return Scaffold(
      backgroundColor: whiteF7F7,
      body: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AnimatedContainer(
              duration: const Duration(milliseconds: 800),
              curve: Curves.easeInOut,
              width: sidebarProvider.isReportSidebarVisible ? 260.0 : 0.0,
              child: ReportSidebarForAdmin(
                userRole: widget.userRole,
                branchRegion: widget.regionName,
              )),

          sizedBoxWT10,
          // Main Content
          Expanded(
            child: _buildReportSection(sidebarProvider.selectedReportIndex),
          ),
        ],
      ),
    );
  }
}
