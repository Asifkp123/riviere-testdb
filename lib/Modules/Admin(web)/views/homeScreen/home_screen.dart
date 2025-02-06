import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/views/FOC%20RequestScreen/FOC%20RequestScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/addBuildingScreen/addBuildingScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/addCustomerTypeScreen/addCustomerType.dart';
import 'package:riviere/Modules/Admin(web)/views/addRegionScreen/addRegionScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/addRoutesScreen/addRoutesScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/couponsScreen/addCouponScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/couponsScreen/couponsScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/customersScreen/customerDetailScreenForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/views/new%20enquiry/new_enquiry_details_for_admin.dart';
import 'package:riviere/Modules/Admin(web)/views/offersScreen/offersScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/phoneOrders/phone_orders_home_for_admin.dart';
import 'package:riviere/Modules/Admin(web)/views/productsScreen/addProductScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/productsScreen/productsScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/reportsScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/routes/building_settings_for_admin.dart';
import 'package:riviere/Modules/Admin(web)/views/routes/missing_adjustments_for_admin.dart';
import 'package:riviere/Modules/Admin(web)/views/routes/product_wise_sales_report_for_admin.dart';
import 'package:riviere/Modules/Admin(web)/views/routes/route_home_screen_for_admin.dart';
import 'package:riviere/Modules/Admin(web)/views/routes/views_serviceAgreements/ServiceAgreementScreen_for_admin.dart';
import 'package:riviere/Modules/Admin(web)/widgets/sideBar.dart';

import '../addStaffScreen/addStaffScreen.dart';
import '../companyAdjustmentScreen/companyAdjustmentScreen.dart';
import '../customersScreen/cusomerScreen.dart';
import '../manageNotificationScreen/manageNotificationsScreee.dart';
import '../new enquiry/new_enquires_for_admin.dart';
import '../routes/routeDetailScreen_for_admin.dart';

class HomeScreenForAdmin extends StatelessWidget {
  final List<Widget> sections = [
    NewEnquiresForAdmin(),
    PhoneOrdersHomeForAdmin(),
    RouteHomeScreenForAdmin(),
    AddStaffScreen(),
    CouponsScreen(),
    ProductScreen(),
    CompanyAdjustmentsForAdmin(),
    FOCRequestScreen(),
    ManageNotificationsScreen(),
    OffersScreen(),
    ReportsScreen(),
    CustomerScreen(),
    AddRoutesScreen(),
    Consumer<AdminController>(
      builder: (context,regValue,child) {
        regValue.getRegionsForAdmin();
        return AddRegionScreen(
          // from: 'NEW',
          // oldId: '',

        );
      }
    ),
    AddBuildingScreen(),
    Consumer<AdminController>(
      builder: (context,custValue,child) {
        custValue.getCustomerType();
        return AddCustomerTypeScreen();
      }
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final sidebarProvider =
        Provider.of<DashboardScreenControllerForAdmin>(context);

    return Scaffold(
      backgroundColor: whiteF7F7,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 15),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SidebarForAdmin(),
            sizedBoxWT10,
            // Main Content
            Expanded(
              child: sidebarProvider.showCustomerDetails == true &&
                      sidebarProvider.selectedIndex == 11
                  ? CustomerDetailsForAdmin()
                  : sidebarProvider.showAddProduct == true &&
                          sidebarProvider.selectedIndex == 5
                      ? AddProductScreen()
                      : sidebarProvider.showAddCoupon == true &&
                              sidebarProvider.selectedIndex == 4
                          ? AddCouponScreen()
                          : sidebarProvider.showEnquiryDetail == true &&
                                  sidebarProvider.selectedIndex == 0
                              ? NewEnquiryDetailsForAdmin()
                              : sidebarProvider.showServiceAgreement == true &&
                                      sidebarProvider.selectedIndex == 2
                                  ? ServiceAgreementScreenForAdmin()
                                  : sidebarProvider.showMissingAdjustment ==
                                              true &&
                                          sidebarProvider.selectedIndex == 2
                                      ? MissingAdjustmentsForAdmin()
                                      : sidebarProvider
                                                      .showProductSalesReport ==
                                                  true &&
                                              sidebarProvider.selectedIndex == 2
                                          ? ProductWiseSalesReportForAdmin()
                                          : sidebarProvider.showBuildSettings ==
                                                      true &&
                                                  sidebarProvider
                                                          .selectedIndex ==
                                                      2
                                              ? BuildingSettingsForAdmin()
                                              : sidebarProvider
                                                              .showRouteDetail ==
                                                          true &&
                                                      sidebarProvider
                                                              .selectedIndex ==
                                                          2
                                                  ? RouteDetailScreenForAdmin()
                                                  :
                                                  // : sidebarProvider.showTransferPreview == true &&
                                                  // sidebarProvider.selectedIndex == 1
                                                  // ? TransferPreviewStoreweb()
                                                  // : sidebarProvider.showTransferStatus == true &&
                                                  // sidebarProvider.selectedIndex == 1
                                                  // ? TransferStoreWeb()
                                                  // : sidebarProvider.showPendingTransferStatus ==
                                                  // true &&
                                                  // sidebarProvider.selectedIndex == 1
                                                  // ? TransferStatusStoreweb()
                                                  // : sidebarProvider.showApprovedTransferStatus ==
                                                  // true &&
                                                  // sidebarProvider.selectedIndex == 1
                                                  // ? TransferStatusStoreweb()
                                                  // : sidebarProvider.showInventoryTransfer ==
                                                  // true &&
                                                  // sidebarProvider.selectedIndex ==
                                                  //     2
                                                  // ? InventoryWarehouseTransferForSmWeb()
                                                  // : sidebarProvider.showStockTransfer ==
                                                  // true &&
                                                  // sidebarProvider
                                                  //     .selectedIndex ==
                                                  //     5
                                                  // ? StockTransfer_StoreManager()
                                                  // : sidebarProvider.showStoreOperator ==
                                                  // true &&
                                                  // sidebarProvider
                                                  //     .selectedIndex ==
                                                  //     5
                                                  // ? StoreOperatorsInfoScreen()
                                                  //  :
                                                  sections[sidebarProvider
                                                      .selectedIndex],
            ),
          ],
        ),
      ),
    );
  }
}
