import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/views/FOC%20RequestScreen/FOC%20RequestScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/addBuildingScreen/addBuildingScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/addCustomerTypeScreen/addCustomerType.dart';
import 'package:riviere/Modules/Admin(web)/views/addRegionScreen/addRegionScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/addRoutesScreen/addRoutesScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/couponsScreen/addCouponScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/couponsScreen/couponsScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/offersScreen/addOfferScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/offersScreen/offersScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/productsScreen/addProductScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/productsScreen/productsScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/reportsScreen.dart';
import 'package:riviere/Modules/Admin(web)/widgets/sideBar.dart';

import '../addStaffScreen/addStaffScreen.dart';
import '../companyAdjustmentScreen/companyAdjustmentScreen.dart';
import '../customersScreen/cusomerScreen.dart';
import '../manageNotificationScreen/manageNotificationsScreee.dart';

class HomeScreenForAdmin extends StatelessWidget {
  final List<Widget> sections = [
    AddProductScreen(),
    AddCouponScreen(),
    AddOfferScreen(),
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
    AddRegionScreen(),
    AddBuildingScreen(),
    AddCustomerTypeScreen(),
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
              child:
                  // sidebarProvider.showRouteBottleStoreWeb == true &&
                  //     sidebarProvider.selectedIndex == 0
                  // ? RouteBottleStoreweb()
                  // : sidebarProvider.showEditMOQ == true &&
                  // sidebarProvider.selectedIndex == 4
                  // ? EditMoqScreen_storeManager()
                  // : sidebarProvider.showMinimumOrder == true &&
                  // sidebarProvider.selectedIndex == 4
                  // ? MinimunOrderStoreweb()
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
                  sections[sidebarProvider.selectedIndex],
            ),
          ],
        ),
      ),
    );
  }
}
