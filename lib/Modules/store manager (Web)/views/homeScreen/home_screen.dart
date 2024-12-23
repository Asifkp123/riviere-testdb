import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Store%20Manager/views/currentStatus/views/view/editMOQScreen.dart';
import 'package:riviere/Modules/Store%20Manager/views/stockTransferScreen/view/StockTrandfer_StoreManager.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/dashboardScreenControllerForStoreManager.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/views/Inventory%20Report/inventory_report_for_smweb.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/views/Inventory%20Transfer/inventory_transfer_home_for_smweb.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/views/Inventory%20Transfer/inventory_warehouse_transfer_for_sm_web.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/views/Stock%20Transfer/stock_transfer_tab_storeweb.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/views/Stock%20Transfer/transfer_preview_storeweb.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/views/Stock%20Transfer/transfer_status_storeweb.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/views/Stock%20Transfer/transfer_storeweb.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/views/currentStatusScreen/current_status_storemanager.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/views/currentStatusScreen/minimun_order_storeweb.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/views/routsScreen/route_bottle_storeweb.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/views/routsScreen/route_storeweb.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/views/storeOperator/store_operators_info_screen.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/views/storeOperator/store_operators_screen.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/views/widgets/sideBar.dart';

import '../../../../Constants/myColors.dart';

class HomeScreenHorStoreManagerWeb extends StatelessWidget {
  final List<Widget> sections = [
    RouteStoreweb(),
    StockTransferTabStoreweb(),
    InventoryTransferHomeForSMWeb(),
    InventoryReportForSMWeb(),
    CurrentStatusStoremanager(),
    StoreOperatorsScreen()
  ];

  @override
  Widget build(BuildContext context) {
    final sidebarProvider =
        Provider.of<DashboardScreenControllerForStoreManager>(context);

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
              child: sidebarProvider.showRouteBottleStoreWeb == true &&
                      sidebarProvider.selectedIndex == 0
                  ? RouteBottleStoreweb()
                  : sidebarProvider.showEditMOQ == true &&
                          sidebarProvider.selectedIndex == 4
                      ? EditMoqScreen_storeManager()
                      : sidebarProvider.showMinimumOrder == true &&
                              sidebarProvider.selectedIndex == 4
                          ? MinimunOrderStoreweb()
                          : sidebarProvider.showTransferPreview == true &&
                                  sidebarProvider.selectedIndex == 1
                              ? TransferPreviewStoreweb()
                              : sidebarProvider.showTransferStatus == true &&
                                      sidebarProvider.selectedIndex == 1
                                  ? TransferStoreWeb()
                                  : sidebarProvider.showPendingTransferStatus ==
                                              true &&
                                          sidebarProvider.selectedIndex == 1
                                      ? TransferStatusStoreweb()
                                      : sidebarProvider.showApprovedTransferStatus ==
                                                  true &&
                                              sidebarProvider.selectedIndex == 1
                                          ? TransferStatusStoreweb()
                                          : sidebarProvider.showInventoryTransfer ==
                                                      true &&
                                                  sidebarProvider.selectedIndex ==
                                                      2
                                              ? InventoryWarehouseTransferForSmWeb()
                                              : sidebarProvider.showStockTransfer ==
                                                          true &&
                                                      sidebarProvider
                                                              .selectedIndex ==
                                                          5
                                                  ? StockTransfer_StoreManager()
                                                  : sidebarProvider.showStoreOperator ==
                                                              true &&
                                                          sidebarProvider
                                                                  .selectedIndex ==
                                                              5
                                                      ? StoreOperatorsInfoScreen()
                                                      :
                                                      //                                 : sidebarProvider.showMaintenanceChargeDetailScreen ==
                                                      //                                             true &&
                                                      //                                         sidebarProvider.selectedIndex ==
                                                      //                                             0
                                                      //                                     ? MaintenanceChargeDetailScreen()
                                                      //                                     : sidebarProvider.showCouponBookSaleDetailScreen ==
                                                      //                                                 true &&
                                                      //                                             sidebarProvider.selectedIndex == 0
                                                      //                                         ? CouponBookSaleDetailScreen()
                                                      //                                         : sidebarProvider.showTotalSalesAmountDetailScreen == true && sidebarProvider.selectedIndex == 0
                                                      //                                             ? TotalSalesAmountDetailScreenForFM()
                                                      //                                             : sidebarProvider.showTotalReceivedDetailScreen == true && sidebarProvider.selectedIndex == 0
                                                      //                                                 ? TotalRecievedAmountDetailScreenForFM()
                                                      //                                                 : sidebarProvider.showPaymentHistoryScreen == true && sidebarProvider.selectedIndex == 5
                                                      //                                                     ? PaymentHistory()
                                                      //                                                     : sidebarProvider.showCorporateCustomer2DetailScreen == true && sidebarProvider.selectedIndex == 5
                                                      //                                                         ? CorporateCustomer2DetailScreen()
                                                      //                                                         : sidebarProvider.showHeadCashierTotalSalesScreen == true && sidebarProvider.selectedIndex == 1
                                                      //                                                             ? TotalSalesAmountForHeadCashiers()
                                                      //                                                             : sidebarProvider.showHeadCashierTotalReceivedScreen == true && sidebarProvider.selectedIndex == 1
                                                      //                                                                 ? TotalRecievedAmountAll()
                                                      //                                                                 : sidebarProvider.showSalesByCardHC == true && sidebarProvider.selectedIndex == 1
                                                      //                                                                     ? SalesByCardDetailScreenHC()
                                                      //                                                                     : sidebarProvider.showSalesByCashHC == true && sidebarProvider.selectedIndex == 1
                                                      //                                                                         ? SalesByCashDetailScreenHC()
                                                      //                                                                         : sidebarProvider.showSalesByCreditDetailScreenHC == true && sidebarProvider.selectedIndex == 1
                                                      //                                                                             ? SalesByCreditDetailScreenHC()
                                                      //                                                                             : sidebarProvider.showSalesByOnlineCouponDetailScreenHC == true && sidebarProvider.selectedIndex == 1
                                                      //                                                                                 ? SalesByOnlineDetailScreenHC()
                                                      //                                                                                 : sidebarProvider.showCompanyAdjustmentDetailScreenHC == true && sidebarProvider.selectedIndex == 1
                                                      //                                                                                     ? CompanyAdjustmentDetailScreenHC()
                                                      //                                                                                     : sidebarProvider.showPenaltyDetailScreenHC == true && sidebarProvider.selectedIndex == 1
                                                      //                                                                                         ? PenaltyDetailScreenHC()
                                                      //                                                                                         : sidebarProvider.showSalesByOfflineCouponDetailScreenHC == true && sidebarProvider.selectedIndex == 1
                                                      //                                                                                             ? SalesByOfflineDetailScreenHC()
                                                      //                                                                                             : sidebarProvider.showCorporateCustomersDetailScreenHC == true && sidebarProvider.selectedIndex == 1
                                                      //                                                                                                 ? CorporateCustomerDetailScreenHC()
                                                      //                                                                                                 : sidebarProvider.showMaintenanceChargeDetailScreenHC == true && sidebarProvider.selectedIndex == 1
                                                      //                                                                                                     ? MaintenanceChargeDetailScreenHC()
                                                      //                                                                                                     : sidebarProvider.showCouponBookSaleDetailScreenHC == true && sidebarProvider.selectedIndex == 1
                                                      //                                                                                                         ? CouponBookSaleDetailScreenHC()
                                                      //                                                                                                         : sidebarProvider.showHeadCashierInfoScreen == true && sidebarProvider.selectedIndex == 1
                                                      //                                                                                                             ? HeadCashiersInfo():
                                                      sections[sidebarProvider
                                                          .selectedIndex],
            ),
          ],
        ),
      ),
    );
  }
}

// Sidebar Widget

// Sidebar Item Widget

// Filter Buttons Widget

// Sale Amount Cards Widget

// Amount Card Widget

// Stats Grid Widget

// Stat Card Widget

class CouponCard extends StatelessWidget {
  const CouponCard({super.key, required this.couponCode, required this.count});
  final String couponCode;
  final String count;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        image: DecorationImage(
            image: AssetImage(
              'assets/icons/FrameBg1.png',
            ),
            fit: BoxFit.cover),
        color: Color(0xFFFDf8FE),
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            spreadRadius: 1,
            blurRadius: 7,
            offset: Offset(0, 1), // changes position of shadow
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Coupon $couponCode AED",
              style: TextStyle(
                  fontSize: 14, color: black0000, fontWeight: FontWeight.w600)),
          sizedBoxHT10,
          Row(
            children: [
              CircleAvatar(
                radius: 16,
                child: Center(
                  child: Image.asset(
                    'assets/icons/coupan.png',
                    scale: 4,
                    color: Color(0xFF9913A2),
                  ),
                ),
              ),
              Text(count,
                  style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF9913A2))),
            ],
          ),
        ],
      ),
    );
  }
}

class CouponCardSection extends StatelessWidget {
  const CouponCardSection({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView(
      shrinkWrap: true,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4, mainAxisExtent: 100, crossAxisSpacing: 16),
      children: [
        CouponCard(couponCode: '375', count: '180'),
        CouponCard(couponCode: '380', count: '180'),
        CouponCard(couponCode: '385', count: '180'),
        CouponCard(couponCode: '390', count: '180'),
      ],
    );
  }
}

class AnimatedMenuButton extends StatefulWidget {
  const AnimatedMenuButton({super.key});

  @override
  State<AnimatedMenuButton> createState() => _AnimatedMenuButtonState();
}

class _AnimatedMenuButtonState extends State<AnimatedMenuButton> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Stack(
        children: [
          AnimatedPositioned(
            top: 6 + selectedIndex * 70,
            duration: const Duration(
              milliseconds: 500,
            ),
            curve: Curves.elasticOut,
            child: Container(
              height: 56,
              width: 250,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.deepPurpleAccent),
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              NavigationItem(
                isSelected: selectedIndex == 0,
                onClick: () {
                  setState(() {
                    selectedIndex = 0;
                  });
                },
              ),
              NavigationItem(
                isSelected: selectedIndex == 1,
                onClick: () {
                  setState(() {
                    selectedIndex = 1;
                  });
                },
              ),
              NavigationItem(
                isSelected: selectedIndex == 2,
                onClick: () {
                  setState(() {
                    selectedIndex = 2;
                  });
                },
              )
            ],
          )
        ],
      ),
    );
  }
}

class NavigationItem extends StatelessWidget {
  final bool isSelected;
  final Function()? onClick;

  const NavigationItem({super.key, this.isSelected = false, this.onClick});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: InkWell(
        onTap: onClick,
        borderRadius: BorderRadius.circular(16),
        child: SizedBox(
          height: 50,
          width: MediaQuery.of(context).size.width,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              TweenAnimationBuilder(
                  tween: ColorTween(
                    begin: isSelected ? Colors.grey : Colors.white,
                    end: isSelected ? Colors.white : Colors.grey,
                  ),
                  duration: const Duration(milliseconds: 100),
                  builder: (context, value, _) => Icon(
                        Icons.account_balance_outlined,
                        color: value as Color,
                      )),
              const SizedBox(
                width: 16,
              ),

              /// Same Following
              Expanded(
                child: TweenAnimationBuilder(
                    tween: ColorTween(
                      begin: isSelected ? Colors.grey : Colors.white,
                      end: isSelected ? Colors.white : Colors.grey,
                    ),
                    duration: const Duration(milliseconds: 100),
                    builder: (context, value, _) => Text(
                          "Navigation Item",
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(color: value as Color),
                        )),
              )
            ],
          ),
        ),
      ),
    );
  }
}
