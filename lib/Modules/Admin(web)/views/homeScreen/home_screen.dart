import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/Controller/dashboardScreenControllerForAdmin.dart';

import '../../../store manager (Web)/views/widgets/sideBar.dart';

class HomeScreenHorStoreManagerWeb extends StatelessWidget {
  final List<Widget> sections = [
    Center(
      child: Text(''),
    ),Center(
      child: Text(''),
    ),Center(
      child: Text(''),
    ),Center(
      child: Text(''),
    ),Center(
      child: Text(''),
    ),Center(
      child: Text(''),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final sidebarProvider =
    Provider.of<DashboardScreenControllerForAdmin>(context);

    return Scaffold(
      backgroundColor: whiteFFFF,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 15),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Sidebar(),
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
