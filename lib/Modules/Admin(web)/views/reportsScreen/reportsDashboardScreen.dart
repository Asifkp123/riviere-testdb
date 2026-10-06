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
import 're_active_report_screen.dart';

class ReportsDashboardScreen extends StatefulWidget {
  const ReportsDashboardScreen({super.key});

  @override
  State<ReportsDashboardScreen> createState() => _ReportsDashboardScreenState();
}

class _ReportsDashboardScreenState extends State<ReportsDashboardScreen> {
  static const Map<int, String> _reportIndexToKey = {
    0: 'all_customers_report',
    1: 'existing_customers_report',
    2: 'service_agreements_report',
    3: 'company_adjustment_report',
    4: 'customer_consumption_report',
    5: 'deposit_report',
    6: 'shifted_customers_report',
    7: 'daily_sales_report',
    8: 'new_enquiries_report',
    9: 'service_report',
    10: 'complaints_report',
    11: 'coupon_customers_report',
    12: 'coupon_redemption_report',
    13: 'coupon_issue_report',
    14: 'dsr_clearance_report',
    15: 'store_report',
    16: 'lost_adjustment_report',
    17: 'price_request_report',
    18: 'foc_request_report',
    19: 'cancelled_dsr_report',
    20: 'performance_report',
    21: 're_active_report',
  };

  Widget _getReportScreen(int index, AdminProvider adminPro) {
    final reportKey = _reportIndexToKey[index];
    if (reportKey != null && !adminPro.canViewReport(reportKey)) {
      return Center(
        child: Container(
          padding: const EdgeInsets.all(32),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: greyEAED),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.lock_outline_rounded, size: 48, color: grey7070),
              const SizedBox(height: 16),
              Text(
                'Access Denied',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: black0000,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'You do not have permission to view this report.',
                style: TextStyle(fontSize: 14, color: grey7070),
              ),
            ],
          ),
        ),
      );
    }

    switch (index) {
      case 0:
        return AllCustomersScreen();
      case 1:
        return ExistingCustomersScreen();
      case 2:
        return ServiceAgreementReportScreen();
      case 3:
        return const CompanyAdjustmentReportScreen();
      case 4:
        return const ReportFileScreen();
      case 5:
        return const DepositReportScreen();
      case 6:
        return ShiftedCustomersReportScreen();
      case 7:
        return DailySalesReportScreen();
      case 8:
        return const NewEnquiriesReportScreen();
      case 9:
        return ServiceReportScreen();
      case 10:
        return ComplaintsReportScreen();
      case 11:
        return CouponCustomersReport();
      case 12:
        return CouponRedemptionReport();
      case 13:
        return CouponIssueReport();
      case 14:
        return DSRClearanceReportScreen();
      case 15:
        return StoreReportScreen();
      case 16:
        return LostAdjustmentReportScreen();
      case 17:
        return const PriceRequestReportScreen();
      case 18:
        return const FocRequestReportScreen();
      case 19:
        return DsrCancelledReportScreen();
      case 20:
        return const PerformanceReportScreen();
      case 21:
        return const ReActiveReportScreen();
      default:
        return AllCustomersScreen();
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final adminProvider = Provider.of<AdminProvider>(context, listen: false);
      final sidebarProvider =
          Provider.of<DashboardScreenProviderForAdmin>(context, listen: false);

      // Auto-select first permitted report if current selected index is not permitted
      final currentKey = _reportIndexToKey[sidebarProvider.selectedReportIndex];
      if (currentKey != null && !adminProvider.canViewReport(currentKey)) {
        for (var entry in _reportIndexToKey.entries) {
          if (adminProvider.canViewReport(entry.value)) {
            sidebarProvider.setSelectedReportIndex(entry.key);
            break;
          }
        }
      }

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
    final adminProvider = Provider.of<AdminProvider>(context);

    Widget getReportsContent() {
      return _getReportScreen(sidebarProvider.selectedReportIndex, adminProvider);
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
              child: const ReportSidebarForAdmin(userRole: 'admin')),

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
