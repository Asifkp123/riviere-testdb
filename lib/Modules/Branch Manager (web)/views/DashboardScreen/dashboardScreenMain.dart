import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/dashboardScreenControllerForBM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/DashboardScreen/views/companyAdjustmentDetailScreen.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/DashboardScreen/views/corporateCustomerDetailScreen.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/DashboardScreen/views/couponBookDetailScreen.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/DashboardScreen/views/dashboardSection.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/DashboardScreen/views/maintananceChargeDetailScreen.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/DashboardScreen/views/penaltyDetailScreen.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/DashboardScreen/views/salesByCardDetailScreen.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/DashboardScreen/views/salesByCashDetailScreen.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/DashboardScreen/views/salesByCreditScreen.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/DashboardScreen/views/salesByOfflineCuponDetailScreen.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/DashboardScreen/views/salesByOnlineDetailScreen.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/DashboardScreen/views/totalReceivedAmountScreenForFM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/DashboardScreen/views/totalSalesAmountDetailScreenForFM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/CRM/views/agentScreen/agentScreen.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/CRM/views/dashboardScreen/dashboardScreenForCMR.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/DashboardScreen/widgets/sideBarForBM.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/myColors.dart';

class DashboardScreenForBM extends StatelessWidget {
  final List<Widget> sections = [
    AgentScreen(),
    DashboardScreenForAccInBM(),
    Center(
      child: Text('Routes'),
    ),
    Center(
      child: Text('Sales Executives'),
    ),
    Center(
      child: Text('Salesmen'),
    ),
    Center(
      child: Text('Drivers'),
    ),
    Center(
      child: Text('Customers'),
    ),
    Center(
      child: Text('New Customers'),
    ),
    Center(
      child: Text('Create Route'),
    ),
    DashboardScreenForCMR(),
    Center(
      child: Text('Total Raised Tickets'),
    ),
    Center(
      child: Text('Phon orders'),
    ),
    Center(
      child: Text('service'),
    ),
    Center(
      child: Text('local'),
    ),
    Center(
      child: Text('new customer'),
    ),
    Center(
      child: Text('on vacation'),
    ),
    Center(
      child: Text('split account'),
    ),
    Center(
      child: Text('other call'),
    ),
    Center(
      child: Text('Existing customer'),
    ),
    Center(
      child: Text('pending task'),
    ),
    Center(
      child: Text('agents'),
    ),
    DashboardScreenForAccInBM(),
    Center(
      child: Text('Head vcashier'),
    ),
    Center(
      child: Text('Seetlmner redpcas'),
    ),
    Center(
      child: Text('create '),
    ),
    Center(
      child: Text('corporas'),
    ),
    Center(
      child: Text('current'),
    ),
    Center(
      child: Text('route'),
    ),
    Center(
      child: Text('inventory'),
    ),
    Center(
      child: Text('store'),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final sidebarProvider =
        Provider.of<DashboardScreenControllerForBM>(context);

    return Scaffold(
      backgroundColor: whiteF7F7,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 15),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SidebarForBM(),
            sizedBoxWT10,
            // Main Content
            Expanded(
              child:
                  // sidebarProvider.showCustomerDetails == true &&
                  //     sidebarProvider.selectedIndex == 11
                  //     ? CustomerDetailsForAdmin()
                  //     : sidebarProvider.showAddProduct == true &&
                  //     sidebarProvider.selectedIndex == 5
                  //     ? AddProductScreen()
                  //     : sidebarProvider.showAddCoupon == true &&
                  //     sidebarProvider.selectedIndex == 4
                  //     ? AddCouponScreen()
                  //     : sidebarProvider.showEnquiryDetail == true &&
                  //     sidebarProvider.selectedIndex == 0
                  //     ? NewEnquiryDetailsForAdmin()
                  //     : sidebarProvider.showServiceAgreement == true &&
                  //     sidebarProvider.selectedIndex == 2
                  //     ? ServiceAgreementScreenForAdmin()
                  //     : sidebarProvider.showMissingAdjustment ==
                  //     true &&
                  //     sidebarProvider.selectedIndex == 2
                  //     ? MissingAdjustmentsForAdmin()
                  //     : sidebarProvider
                  //     .showProductSalesReport ==
                  //     true &&
                  //     sidebarProvider.selectedIndex == 2
                  //     ? ProductWiseSalesReportForAdmin()
                  //     : sidebarProvider.showBuildSettings ==
                  //     true &&
                  //     sidebarProvider
                  //         .selectedIndex ==
                  //         2
                  //     ? BuildingSettingsForAdmin()
                  //     : sidebarProvider
                  //     .showRouteDetail ==
                  //     true &&
                  //     sidebarProvider
                  //         .selectedIndex ==
                  //         2
                  //     ? RouteDetailScreenForAdmin()
                  //     :
                  sidebarProvider.showSalesByCard == true &&
                          sidebarProvider.selectedIndex == 21
                      ? SalesByCardDetailScreen()
                      : sidebarProvider.showSalesByCash == true &&
                              sidebarProvider.selectedIndex == 21
                          ? SalesByCashDetailScreen()
                          : sidebarProvider.showSalesByCreditDetailScreen == true &&
                                  sidebarProvider.selectedIndex == 21
                              ? SalesByCreditDetailScreen()
                              : sidebarProvider.showSalesByOnlineCouponDetailScreen ==
                                          true &&
                                      sidebarProvider.selectedIndex == 21
                                  ? SalesByOnlineDetailScreen()
                                  : sidebarProvider.showCompanyAdjustmentDetailScreen ==
                                              true &&
                                          sidebarProvider.selectedIndex == 21
                                      ? CompanyAdjustmentDetailScreen()
                                      : sidebarProvider.showPenaltyDetailScreen ==
                                                  true &&
                                              sidebarProvider.selectedIndex ==
                                                  21
                                          ? PenaltyDetailScreen()
                                          : sidebarProvider.showSalesByOfflineCouponDetailScreen ==
                                                      true &&
                                                  sidebarProvider.selectedIndex ==
                                                      21
                                              ? SalesByOfflineDetailScreen()
                                              : sidebarProvider.showCorporateCustomersDetailScreen ==
                                                          true &&
                                                      sidebarProvider.selectedIndex ==
                                                          21
                                                  ? CorporateCustomerDetailScreen()
                                                  : sidebarProvider.showMaintenanceChargeDetailScreen ==
                                                              true &&
                                                          sidebarProvider
                                                                  .selectedIndex ==
                                                              21
                                                      ? MaintenanceChargeDetailScreen()
                                                      : sidebarProvider.showCouponBookSaleDetailScreen ==
                                                                  true &&
                                                              sidebarProvider
                                                                      .selectedIndex ==
                                                                  21
                                                          ? CouponBookSaleDetailScreen()
                                                          : sidebarProvider.showTotalSalesAmountDetailScreen ==
                                                                      true &&
                                                                  sidebarProvider.selectedIndex == 21
                                                              ? TotalSalesAmountDetailScreenForBM()
                                                              : sidebarProvider.showTotalReceivedDetailScreen == true && sidebarProvider.selectedIndex == 21
                                                                  ? TotalRecievedAmountDetailScreenForBM()
                                                                  : sections[sidebarProvider.selectedIndex],
              //     Center(
              //   child: Text('Main Content'),
              // ),
            ),
          ],
        ),
      ),
    );
  }
}
