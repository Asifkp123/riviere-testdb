
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Store%20Manager/views/currentStatus/views/view/editMOQScreen.dart';
import 'package:riviere/Modules/Store%20Manager/views/stockTransferScreen/view/StockTrandfer_StoreManager.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/dashboardScreenControllerForStoreManager.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/store_manager_web_controller.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/views/Inventory%20Report/inventory_report_for_smweb.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/views/Inventory%20Transfer/inventory_transfer_home_for_smweb.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/views/Inventory%20Transfer/inventory_warehouse_transfer_for_sm_web.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/views/Stock%20Transfer/dailyClosingPageSecond.dart';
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
import 'package:riviere/Modules/store%20manager%20(Web)/views/widgets/sideBar.dart'
    hide StoreManagerWebProvider;
import '../../../../Constants/myColors.dart';
import '../../../Store Operator/views/DashBoard/dashBoardScreen.dart';
import '../CouponTransfer/CouponTrasnferScreen.dart';
import '../DamageReport/DamageReportScreen.dart';
import '../DeliveryOrderReport/deliveryOrderReportScreen.dart';
import '../Inventory Transfer/inventory_warehouse_transferPreview.dart';
import '../NotificationsScreen/NotificationsScreen.dart';
import '../Stock Transfer/dailyClosingPageForStoreManager.dart';
import '../Vendors/vendorList_Screen.dart';
import '../profile/views/profile_screen.dart';

class HomeScreenForStoreManagerWeb extends StatefulWidget {
  final String? regionId;
  final String? routeId;

  const HomeScreenForStoreManagerWeb({super.key, this.regionId, this.routeId});

  @override
  State<HomeScreenForStoreManagerWeb> createState() =>
      _HomeScreenForStoreManagerWebState();
}

class _HomeScreenForStoreManagerWebState
    extends State<HomeScreenForStoreManagerWeb> {
  @override
  void initState() {
    super.initState();
    print(
        '🏠 [HOME] initState() called | regionId: ${widget.regionId} | routeId: ${widget.routeId} | time: ${DateTime.now()}');
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    print('🏠 [HOME] didChangeDependencies() called | time: ${DateTime.now()}');
  }

  String? get _effectiveRegionId {
    if (widget.regionId != null && widget.regionId!.isNotEmpty) {
      return widget.regionId;
    }
    try {
      final otherProvider =
          Provider.of<StoreManagerWebProvider>(context, listen: false);
      if (otherProvider.currentStaffDetails?.staffRegionId != null &&
          otherProvider.currentStaffDetails!.staffRegionId.isNotEmpty) {
        return otherProvider.currentStaffDetails!.staffRegionId;
      }
    } catch (_) {}
    return widget.regionId;
  }

  Widget _getSectionByIndex(int index) {
    final stopwatch = Stopwatch()..start();
    final effectiveRegion = _effectiveRegionId;
    print(
        '🟡 [_getSectionByIndex] START — index: $index | effectiveRegion: $effectiveRegion | time: ${DateTime.now()}');

    Widget result;
    switch (index) {
      case 0:
        print(
            '🟡 [_getSectionByIndex] Building RouteStoreweb | regionId: $effectiveRegion | time: ${DateTime.now()}');
        result = RouteStoreweb(regionId: effectiveRegion);
        break;
      case 1:
        print(
            '🟡 [_getSectionByIndex] Building StockTransferTabStoreweb | time: ${DateTime.now()}');
        result = const StockTransferTabStoreweb();
        break;
      case 2:
        print(
            '🟡 [_getSectionByIndex] Building InventoryTransferHomeForSMWeb | time: ${DateTime.now()}');
        result = const InventoryTransferHomeForSMWeb();
        break;
      case 3:
        print(
            '🟡 [_getSectionByIndex] Building InventoryReportForSMWeb | time: ${DateTime.now()}');
        result = InventoryReportForSMWeb();
        break;
      case 4:
        print(
            '🟡 [_getSectionByIndex] Building CurrentStatusStoremanager | time: ${DateTime.now()}');
        result = const CurrentStatusStoremanager();
        break;
      case 5:
        print(
            '🟡 [_getSectionByIndex] Building VendorsListScreen | time: ${DateTime.now()}');
        result = const VendorsListScreen();
        break;
      case 6:
        print(
            '🟡 [_getSectionByIndex] Building StoreOperatorsScreen | time: ${DateTime.now()}');
        result = const StoreOperatorsScreen();
        break;
      case 7:
        print(
            '🟡 [_getSectionByIndex] Building DeliveryOrderReportScreen | time: ${DateTime.now()}');
        result = DeliveryOrderReportScreen();
        break;
      case 8:
        print(
            '🟡 [_getSectionByIndex] Building StoreManagerNotificationScreen | time: ${DateTime.now()}');
        result = const StoreManagerNotificationScreen();
        break;
      case 9:
        print(
            '🟡 [_getSectionByIndex] Building dashBoardScreenManager | regionId: $effectiveRegion | time: ${DateTime.now()}');
        result = dashBoardScreenManager(regionId: effectiveRegion ?? '');
        break;
      case 10:
        print(
            '🟡 [_getSectionByIndex] Building CouponTransferScreen | regionId: $effectiveRegion | time: ${DateTime.now()}');
        result = CouponTransferScreen(regionId: effectiveRegion ?? '');
        break;
      case 11:
        print(
            '🟡 [_getSectionByIndex] Building DamageReportScreen | time: ${DateTime.now()}');
        result = const DamageReportScreen();
        break;
      case 12:
        print(
            '🟡 [_getSectionByIndex] Building ProfileScreenForStoreManager | time: ${DateTime.now()}');
        result = const ProfileScreen();
        break;
      default:
        print(
            '🔴 [_getSectionByIndex] UNKNOWN index: $index — showing default widget | time: ${DateTime.now()}');
        result = const Center(child: Text("Select a section"));
    }

    stopwatch.stop();
    print(
        '✅ [_getSectionByIndex] END — index: $index | elapsed: ${stopwatch.elapsedMilliseconds}ms | time: ${DateTime.now()}');
    return result;
  }

  @override
  Widget build(BuildContext context) {
    final effectiveRegion = _effectiveRegionId;
    print(
        '🏠 [HOME build] START | regionId: ${widget.regionId} | effectiveRegion: $effectiveRegion | routeId: ${widget.routeId} | time: ${DateTime.now()}');

    final sidebarProvider =
        Provider.of<DashboardScreenProviderForStoreManager>(context);
    print(
        '🏠 [HOME build] sidebarProvider obtained | selectedIndex: ${sidebarProvider.selectedIndex} | time: ${DateTime.now()}');

    final otherProvider =
        Provider.of<StoreManagerWebProvider>(context, listen: false);
    print(
        '🏠 [HOME build] otherProvider obtained | currentStaffDetails: ${otherProvider.currentStaffDetails?.staffName} |  | time: ${DateTime.now()}');

    print('🏠 [HOME build] Building Scaffold... | time: ${DateTime.now()}');
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 15),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Sidebar(regionId: effectiveRegion),
            sizedBoxWT10,
            Expanded(
              child: _buildContent(sidebarProvider, otherProvider),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContent(
    DashboardScreenProviderForStoreManager sidebarProvider,
    StoreManagerWebProvider otherProvider,
  ) {
    final index = sidebarProvider.selectedIndex;
    print('🏠 [_buildContent] START — index: $index | time: ${DateTime.now()}');

    // Vendors data is pre-loaded by splash screen _loadNonCriticalDataAsync

    Widget result;

    switch (index) {
      case 0:
        print('🏠 [_buildContent] case 0 entered | time: ${DateTime.now()}');
        if (sidebarProvider.showTransferPreviewForRoute ?? false) {
          print(
              '🏠 [_buildContent] → TransferPreviewStoreweb | time: ${DateTime.now()}');
          result = TransferPreviewStoreweb();
        } else if (sidebarProvider.showTransferStatusForRoute ?? false) {
          print(
              '🏠 [_buildContent] → StockTransferPageStoreManagerWeb (route) | routeNumber: ${sidebarProvider.currentRouteNumber} | time: ${DateTime.now()}');
          result = StockTransferPageStoreManagerWeb(
            routeNumber: sidebarProvider.currentRouteNumber,
            executiveVisible: sidebarProvider.routeVisible,
            executiveName: sidebarProvider.currentExecutiveName,
          );
        } else if (sidebarProvider.showDailyClosingSecond ?? false) {
          print(
              '🏠 [_buildContent] → DailyClosingPageSecond | time: ${DateTime.now()}');
          result = DailyClosingPageSecond(
            executive: sidebarProvider.isExecutiveClosing,
            regionId: _effectiveRegionId,
            routeID: widget.routeId,
            executiveName: sidebarProvider.selectedExecutiveName,
            routenumber: sidebarProvider.routeNo,
          );
        } else if (sidebarProvider.showDailyClosing ?? false) {
          print(
              '🏠 [_buildContent] → DailyClosingPageStoreManagerWeb | routeId: ${sidebarProvider.routeId} | time: ${DateTime.now()}');
          result = DailyClosingPageStoreManagerWeb(
            executive: sidebarProvider.isExecutiveClosing,
            regionId: _effectiveRegionId,
            routeID: sidebarProvider.routeId,
            executiveName: sidebarProvider.selectedExecutiveName,
            routenumber: sidebarProvider.routeNo,
            executiveId: sidebarProvider.executiveId,
          );
        } else if (sidebarProvider.showRouteBottleStoreWeb ?? false) {
          print(
              '🏠 [_buildContent] → RouteDetailsPageSM | executiveId: ${sidebarProvider.executiveId} | time: ${DateTime.now()}');
          result = RouteDetailsPageSM(
            routeNumber: sidebarProvider.routeNo,
            executiveName: sidebarProvider.selectedExecutiveName,
            executive: sidebarProvider.isExecutive,
            regionId: otherProvider.currentStaffDetails?.staffRegionId,
            executiveId: sidebarProvider.executiveId,
            routeId: sidebarProvider.routeId,
          );
        } else {
          print(
              '🏠 [_buildContent] → _getSectionByIndex(0) | time: ${DateTime.now()}');
          result = _getSectionByIndex(0);
        }
        break;

      case 1:
        print('🏠 [_buildContent] case 1 entered | time: ${DateTime.now()}');
        if (sidebarProvider.showTransferPreview ?? false) {
          print(
              '🏠 [_buildContent] → TransferPreviewStoreweb | time: ${DateTime.now()}');
          result = TransferPreviewStoreweb();
        } else if (sidebarProvider.showTransferStatus ?? false) {
          print(
              '🏠 [_buildContent] → StockTransferPageStoreManagerWeb (default) | time: ${DateTime.now()}');
          result = const StockTransferPageStoreManagerWeb();
        } else if ((sidebarProvider.showPendingTransferStatus ?? false) ||
            (sidebarProvider.showApprovedTransferStatus ?? false)) {
          print(
              '🏠 [_buildContent] → TransferStatusStoreweb | time: ${DateTime.now()}');
          result = TransferStatusStoreweb();
        } else {
          print(
              '🏠 [_buildContent] → _getSectionByIndex(1) | time: ${DateTime.now()}');
          result = _getSectionByIndex(1);
        }
        break;

      case 2:
        print('🏠 [_buildContent] case 2 entered | time: ${DateTime.now()}');
        if (sidebarProvider.showTransferPreviewForWareHouse ?? false) {
          print(
              '🏠 [_buildContent] → WareHouseTransferPreviewStoreManager | time: ${DateTime.now()}');
          result = WareHouseTransferPreviewStoreManager();
        } else if (sidebarProvider.showInventoryTransfer ?? false) {
          print(
              '🏠 [_buildContent] → wareHouseTransferScreen | time: ${DateTime.now()}');
          result = wareHouseTransferScreen();
        } else {
          print(
              '🏠 [_buildContent] → _getSectionByIndex(2) | time: ${DateTime.now()}');
          result = _getSectionByIndex(2);
        }
        break;

      case 4:
        print('🏠 [_buildContent] case 4 entered | time: ${DateTime.now()}');
        if (sidebarProvider.showEditMOQ ?? false) {
          print(
              '🏠 [_buildContent] → EditMoqScreen_storeManager | time: ${DateTime.now()}');
          result = const EditMoqScreen_storeManager();
        } else if (sidebarProvider.showMinimumOrder ?? false) {
          print(
              '🏠 [_buildContent] → MinimunOrderStoreweb | time: ${DateTime.now()}');
          result = MinimunOrderStoreweb();
        } else {
          print(
              '🏠 [_buildContent] → _getSectionByIndex(4) | time: ${DateTime.now()}');
          result = _getSectionByIndex(4);
        }
        break;

      case 6:
        print('🏠 [_buildContent] case 6 entered | time: ${DateTime.now()}');
        if (sidebarProvider.showStockTransfer ?? false) {
          print(
              '🏠 [_buildContent] → StockTransfer_StoreManager | time: ${DateTime.now()}');
          result = const StockTransfer_StoreManager();
        } else if (sidebarProvider.showStoreOperator ?? false) {
          print(
              '🏠 [_buildContent] → StoreOperatorsInfoScreen | time: ${DateTime.now()}');
          result = const StoreOperatorsInfoScreen();
        } else {
          print(
              '🏠 [_buildContent] → _getSectionByIndex(6) | time: ${DateTime.now()}');
          result = _getSectionByIndex(6);
        }
        break;

      default:
        print(
            '🏠 [_buildContent] default case — index: $index → _getSectionByIndex($index) | time: ${DateTime.now()}');
        result = _getSectionByIndex(index);
    }

    print('🏠 [_buildContent] END — index: $index | time: ${DateTime.now()}');
    return result;
  }
}
