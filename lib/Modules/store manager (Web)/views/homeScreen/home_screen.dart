// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:riviere/Constants/SizedBox.dart';
// import 'package:riviere/Modules/Store%20Manager/views/currentStatus/views/view/editMOQScreen.dart';
// import 'package:riviere/Modules/Store%20Manager/views/stockTransferScreen/view/StockTrandfer_StoreManager.dart';
// import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/dashboardScreenControllerForStoreManager.dart';
// import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/store_manager_web_controller.dart';
// import 'package:riviere/Modules/store%20manager%20(Web)/views/Inventory%20Report/inventory_report_for_smweb.dart';
// import 'package:riviere/Modules/store%20manager%20(Web)/views/Inventory%20Transfer/inventory_transfer_home_for_smweb.dart';
// import 'package:riviere/Modules/store%20manager%20(Web)/views/Inventory%20Transfer/inventory_warehouse_transfer_for_sm_web.dart';
// import 'package:riviere/Modules/store%20manager%20(Web)/views/Stock%20Transfer/dailyClosingPageSecond.dart';
// import 'package:riviere/Modules/store%20manager%20(Web)/views/Stock%20Transfer/stock_transfer_tab_storeweb.dart';
// import 'package:riviere/Modules/store%20manager%20(Web)/views/Stock%20Transfer/transfer_preview_storeweb.dart';

// import 'package:riviere/Modules/store%20manager%20(Web)/views/Stock%20Transfer/transfer_status_storeweb.dart';
// import 'package:riviere/Modules/store%20manager%20(Web)/views/Stock%20Transfer/transfer_storeweb.dart';
// import 'package:riviere/Modules/store%20manager%20(Web)/views/currentStatusScreen/current_status_storemanager.dart';
// import 'package:riviere/Modules/store%20manager%20(Web)/views/currentStatusScreen/minimun_order_storeweb.dart';
// import 'package:riviere/Modules/store%20manager%20(Web)/views/routsScreen/route_bottle_storeweb.dart';
// import 'package:riviere/Modules/store%20manager%20(Web)/views/routsScreen/route_storeweb.dart';
// import 'package:riviere/Modules/store%20manager%20(Web)/views/storeOperator/store_operators_info_screen.dart';
// import 'package:riviere/Modules/store%20manager%20(Web)/views/storeOperator/store_operators_screen.dart';
// import 'package:riviere/Modules/store%20manager%20(Web)/views/widgets/sideBar.dart' hide StoreManagerWebProvider;
// import '../../../../Constants/myColors.dart';
// import '../../../Store Operator/views/DashBoard/dashBoardScreen.dart';
// import '../CouponTransfer/CouponTrasnferScreen.dart';
// import '../DamageReport/DamageReportScreen.dart';
// import '../DeliveryOrderReport/deliveryOrderReportScreen.dart';
// import '../Inventory Transfer/inventory_warehouse_transferPreview.dart';
// import '../NotificationsScreen/NotificationsScreen.dart';
// import '../Stock Transfer/dailyClosingPageForStoreManager.dart';
// import '../Vendors/vendorList_Screen.dart';

// class HomeScreenForStoreManagerWeb extends StatefulWidget {
//   final String? regionId;
//   final String? routeId;

//   const HomeScreenForStoreManagerWeb({super.key, this.regionId, this.routeId});

//   @override
//   State<HomeScreenForStoreManagerWeb> createState() =>
//       _HomeScreenForStoreManagerWebState();
// }

// class _HomeScreenForStoreManagerWebState
//     extends State<HomeScreenForStoreManagerWeb> {
//   @override
//   void initState() {
//     super.initState();

//     // WidgetsBinding.instance.addPostFrameCallback((_) {
//     //   if (!mounted) return;
//     //   final otherProvider =
//     //       Provider.of<StoreManagerWebProvider>(context, listen: false);
//     //   if (otherProvider.currentStaffDetails != null) {
//     //     print('🔵 [HomeScreenForStoreManagerWeb] clearFormFields() called');
//     //     otherProvider.clearFormFields();
//     //   }
//     // });
//   }

//   Widget _getSectionByIndex(int index) {
//     final stopwatch = Stopwatch()..start();
//     print(
//         '🟡 [_getSectionByIndex] START — index: $index | time: ${DateTime.now()}');

//     Widget result;
//     switch (index) {
//       case 0:
//         result = RouteStoreweb(regionId: widget.regionId);
//         break;
//       case 1:
//         result = const StockTransferTabStoreweb();
//         break;
//       case 2:
//         result = const InventoryTransferHomeForSMWeb();
//         break;
//       case 3:
//         result = InventoryReportForSMWeb();
//         break;
//       case 4:
//         result = const CurrentStatusStoremanager();
//         break;
//       case 5:
//         result = const VendorsListScreen();
//         break;
//       case 6:
//         result = const StoreOperatorsScreen();
//         break;
//       case 7:
//         result = DeliveryOrderReportScreen();
//         break;
//       case 8:
//         result = const StoreManagerNotificationScreen();
//         break;
//       case 9:
//         result = dashBoardScreenManager(regionId: widget.regionId ?? '');
//         break;
//       case 10:
//         result = CouponTransferScreen(regionId: widget.regionId ?? '');
//         break;
//       case 11:
//         result = const DamageReportScreen();
//         break;
//       default:
//         result = const Center(child: Text("Select a section"));
//     }

//     stopwatch.stop();
//     print(
//         '✅ [_getSectionByIndex] END — index: $index | elapsed: ${stopwatch.elapsedMilliseconds}ms');
//     return result;
//   }

//   @override
//   Widget build(BuildContext context) {
//     print(
//         '🟡 [HomeScreenForStoreManagerWeb.build] START | regionId: ${widget.regionId} | time: ${DateTime.now()}');

//     final sidebarProvider =
//         Provider.of<DashboardScreenProviderForStoreManager>(context);
//     final otherProvider =
//         Provider.of<StoreManagerWebProvider>(context, listen: false);

//     return Scaffold(
//       backgroundColor: whiteFFFF,
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 15),
//         child: Row(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Sidebar(regionId: widget.regionId),
//             sizedBoxWT10,
//             Expanded(
//               child: _buildContent(sidebarProvider, otherProvider),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildContent(
//     DashboardScreenProviderForStoreManager sidebarProvider,
//     StoreManagerWebProvider otherProvider,
//   ) {
//     final index = sidebarProvider.selectedIndex;
//     print('🟡 [_buildContent] START — index: $index | time: ${DateTime.now()}');

//     switch (index) {
//       case 0:
//         if (sidebarProvider.showTransferPreviewForRoute ?? false) {
//           return TransferPreviewStoreweb();
//         }
//         if (sidebarProvider.showTransferStatusForRoute ?? false) {
//           return StockTransferPageStoreManagerWeb(
//             routeNumber: sidebarProvider.currentRouteNumber,
//             executiveVisible: sidebarProvider.routeVisible,
//             executiveName: sidebarProvider.currentExecutiveName,
//           );
//         }
//         if (sidebarProvider.showDailyClosingSecond ?? false) {
//           return DailyClosingPageSecond(
//             executive: sidebarProvider.isExecutiveClosing,
//             regionId: widget.regionId,
//             routeID: widget.routeId,
//             executiveName: sidebarProvider.selectedExecutiveName,
//             routenumber: sidebarProvider.routeNo,
//           );
//         }
//         if (sidebarProvider.showDailyClosing ?? false) {
//           return DailyClosingPageStoreManagerWeb(
//             executive: sidebarProvider.isExecutiveClosing,
//             regionId: widget.regionId,
//             routeID: sidebarProvider.routeId,
//             executiveName: sidebarProvider.selectedExecutiveName,
//             routenumber: sidebarProvider.routeNo,
//             executiveId: sidebarProvider.executiveId,
//           );
//         }
//         if (sidebarProvider.showRouteBottleStoreWeb ?? false) {
//           return RouteDetailsPageSM(
//             routeNumber: sidebarProvider.routeNo,
//             executiveName: sidebarProvider.selectedExecutiveName,
//             executive: sidebarProvider.isExecutive,
//             regionId: otherProvider.currentStaffDetails?.staffRegionId,
//             executiveId: sidebarProvider.executiveId,
//             routeId: sidebarProvider.routeId,
//           );
//         }
//         return _getSectionByIndex(0);

//       case 1:
//         if (sidebarProvider.showTransferPreview ?? false) {
//           return TransferPreviewStoreweb();
//         }
//         if (sidebarProvider.showTransferStatus ?? false) {
//           return const StockTransferPageStoreManagerWeb();
//         }
//         if ((sidebarProvider.showPendingTransferStatus ?? false) ||
//             (sidebarProvider.showApprovedTransferStatus ?? false)) {
//           return TransferStatusStoreweb();
//         }
//         return _getSectionByIndex(1);

//       case 2:
//         if (sidebarProvider.showTransferPreviewForWareHouse ?? false) {
//           return WareHouseTransferPreviewStoreManager();
//         }
//         if (sidebarProvider.showInventoryTransfer ?? false) {
//           return wareHouseTransferScreen();
//         }
//         return _getSectionByIndex(2);

//       case 4:
//         if (sidebarProvider.showEditMOQ ?? false) {
//           return const EditMoqScreen_storeManager();
//         }
//         if (sidebarProvider.showMinimumOrder ?? false) {
//           return MinimunOrderStoreweb();
//         }
//         return _getSectionByIndex(4);

//       case 6:
//         if (sidebarProvider.showStockTransfer ?? false) {
//           return const StockTransfer_StoreManager();
//         }
//         if (sidebarProvider.showStoreOperator ?? false) {
//           return const StoreOperatorsInfoScreen();
//         }
//         return _getSectionByIndex(6);

//       default:
//         return _getSectionByIndex(index);
//     }
//   }
// }
// // Sidebar Widget

// // Sidebar Item Widget

// // Filter Buttons Widget

// // Sale Amount Cards Widget

// // Amount Card Widget

// // Stats Grid Widget

// // Stat Card Widget

// class CouponCard extends StatelessWidget {
//   const CouponCard({super.key, required this.couponCode, required this.count});
//   final String couponCode;
//   final String count;

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         image: const DecorationImage(
//             image: AssetImage(
//               'assets/icons/FrameBg1.png',
//             ),
//             fit: BoxFit.cover),
//         color: const Color(0xFFFDf8FE),
//         borderRadius: BorderRadius.circular(8),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.08),
//             spreadRadius: 1,
//             blurRadius: 7,
//             offset: const Offset(0, 1), // changes position of shadow
//           ),
//         ],
//       ),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         mainAxisAlignment: MainAxisAlignment.center,
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text("Coupon $couponCode AED",
//               style: const TextStyle(
//                   fontSize: 14, color: black0000, fontWeight: FontWeight.w600)),
//           sizedBoxHT10,
//           Row(
//             children: [
//               CircleAvatar(
//                 radius: 16,
//                 child: Center(
//                   child: Image.asset(
//                     'assets/icons/coupan.png',
//                     scale: 4,
//                     color: const Color(0xFF9913A2),
//                   ),
//                 ),
//               ),
//               Text(count,
//                   style: const TextStyle(
//                       fontSize: 28,
//                       fontWeight: FontWeight.w600,
//                       color: Color(0xFF9913A2))),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }

// class CouponCardSection extends StatelessWidget {
//   const CouponCardSection({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return GridView(
//       shrinkWrap: true,
//       gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//           crossAxisCount: 4, mainAxisExtent: 100, crossAxisSpacing: 16),
//       children: const [
//         CouponCard(couponCode: '375', count: '180'),
//         CouponCard(couponCode: '380', count: '180'),
//         CouponCard(couponCode: '385', count: '180'),
//         CouponCard(couponCode: '390', count: '180'),
//       ],
//     );
//   }
// }

// class AnimatedMenuButton extends StatefulWidget {
//   const AnimatedMenuButton({super.key});

//   @override
//   State<AnimatedMenuButton> createState() => _AnimatedMenuButtonState();
// }

// class _AnimatedMenuButtonState extends State<AnimatedMenuButton> {
//   int selectedIndex = 0;

//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: Stack(
//         children: [
//           AnimatedPositioned(
//             top: 6 + selectedIndex * 70,
//             duration: const Duration(
//               milliseconds: 500,
//             ),
//             curve: Curves.elasticOut,
//             child: Container(
//               height: 56,
//               width: 250,
//               decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(10),
//                   color: Colors.deepPurpleAccent),
//             ),
//           ),
//           Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               NavigationItem(
//                 isSelected: selectedIndex == 0,
//                 onClick: () {
//                   setState(() {
//                     selectedIndex = 0;
//                   });
//                 },
//               ),
//               NavigationItem(
//                 isSelected: selectedIndex == 1,
//                 onClick: () {
//                   setState(() {
//                     selectedIndex = 1;
//                   });
//                 },
//               ),
//               NavigationItem(
//                 isSelected: selectedIndex == 2,
//                 onClick: () {
//                   setState(() {
//                     selectedIndex = 2;
//                   });
//                 },
//               )
//             ],
//           )
//         ],
//       ),
//     );
//   }
// }

// class NavigationItem extends StatelessWidget {
//   final bool isSelected;
//   final Function()? onClick;

//   const NavigationItem({super.key, this.isSelected = false, this.onClick});

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.all(10),
//       child: InkWell(
//         onTap: onClick,
//         borderRadius: BorderRadius.circular(16),
//         child: SizedBox(
//           height: 50,
//           width: MediaQuery.of(context).size.width,
//           child: Row(
//             crossAxisAlignment: CrossAxisAlignment.center,
//             mainAxisAlignment: MainAxisAlignment.start,
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               TweenAnimationBuilder(
//                   tween: ColorTween(
//                     begin: isSelected ? Colors.grey : Colors.white,
//                     end: isSelected ? Colors.white : Colors.grey,
//                   ),
//                   duration: const Duration(milliseconds: 100),
//                   builder: (context, value, _) => Icon(
//                         Icons.account_balance_outlined,
//                         color: value as Color,
//                       )),
//               const SizedBox(
//                 width: 16,
//               ),

//               /// Same Following
//               Expanded(
//                 child: TweenAnimationBuilder(
//                     tween: ColorTween(
//                       begin: isSelected ? Colors.grey : Colors.white,
//                       end: isSelected ? Colors.white : Colors.grey,
//                     ),
//                     duration: const Duration(milliseconds: 100),
//                     builder: (context, value, _) => Text(
//                           "Navigation Item",
//                           style: Theme.of(context)
//                               .textTheme
//                               .bodyMedium
//                               ?.copyWith(color: value as Color),
//                         )),
//               )
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// // import 'package:flutter/material.dart';
// // import 'package:provider/provider.dart';
// // import 'package:riviere/Constants/SizedBox.dart';
// // import 'package:riviere/Modules/Store%20Manager/views/currentStatus/views/view/editMOQScreen.dart';
// // import 'package:riviere/Modules/Store%20Manager/views/stockTransferScreen/view/StockTrandfer_StoreManager.dart';
// // import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/dashboardScreenControllerForStoreManager.dart';
// // import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/store_manager_web_controller.dart';
// // import 'package:riviere/Modules/store%20manager%20(Web)/views/Inventory%20Report/inventory_report_for_smweb.dart';
// // import 'package:riviere/Modules/store%20manager%20(Web)/views/Inventory%20Transfer/inventory_transfer_home_for_smweb.dart';
// // import 'package:riviere/Modules/store%20manager%20(Web)/views/Inventory%20Transfer/inventory_warehouse_transfer_for_sm_web.dart';
// // import 'package:riviere/Modules/store%20manager%20(Web)/views/Stock%20Transfer/dailyClosingPageSecond.dart';
// // import 'package:riviere/Modules/store%20manager%20(Web)/views/Stock%20Transfer/stock_transfer_tab_storeweb.dart';
// // import 'package:riviere/Modules/store%20manager%20(Web)/views/Stock%20Transfer/transfer_preview_storeweb.dart';
// // import 'package:riviere/Modules/store%20manager%20(Web)/views/Stock%20Transfer/transfer_status_storeweb.dart';
// // import 'package:riviere/Modules/store%20manager%20(Web)/views/Stock%20Transfer/transfer_storeweb.dart';
// // import 'package:riviere/Modules/store%20manager%20(Web)/views/currentStatusScreen/current_status_storemanager.dart';
// // import 'package:riviere/Modules/store%20manager%20(Web)/views/currentStatusScreen/minimun_order_storeweb.dart';
// // import 'package:riviere/Modules/store%20manager%20(Web)/views/routsScreen/route_bottle_storeweb.dart';
// // import 'package:riviere/Modules/store%20manager%20(Web)/views/routsScreen/route_storeweb.dart';
// // import 'package:riviere/Modules/store%20manager%20(Web)/views/storeOperator/store_operators_info_screen.dart';
// // import 'package:riviere/Modules/store%20manager%20(Web)/views/storeOperator/store_operators_screen.dart';
// // import 'package:riviere/Modules/store%20manager%20(Web)/views/widgets/sideBar.dart';
// // import '../../../../Constants/myColors.dart';
// // import '../../../Store Operator/views/DashBoard/dashBoardScreen.dart';
// // import '../CouponTransfer/CouponTrasnferScreen.dart';
// // import '../DamageReport/DamageReportScreen.dart';
// // import '../DeliveryOrderReport/deliveryOrderReportScreen.dart';
// // import '../Inventory Transfer/inventory_warehouse_transferPreview.dart';
// // import '../NotificationsScreen/NotificationsScreen.dart';
// // import '../Stock Transfer/dailyClosingPageForStoreManager.dart';
// // import '../Vendors/vendorList_Screen.dart';

// // class HomeScreenForStoreManagerWeb extends StatelessWidget {
// //   final String? regionId;
// //   final String? routeId;

// //   const HomeScreenForStoreManagerWeb({super.key, this.regionId, this.routeId});

// //   List<Widget> get sections => [
// //         RouteStoreweb(regionId: regionId),
// //         const StockTransferTabStoreweb(),
// //         const InventoryTransferHomeForSMWeb(),
// //         InventoryReportForSMWeb(),
// //         const CurrentStatusStoremanager(),
// //         const VendorsListScreen(),
// //         const StoreOperatorsScreen(),
// //         DeliveryOrderReportScreen(),
// //         const StoreManagerNotificationScreen(),
// //         dashBoardScreenManager(regionId: regionId ?? ''),
// //         CouponTransferScreen(regionId: regionId ?? ''),
// //         const DamageReportScreen(),
// //       ];

// //   @override
// //   Widget build(BuildContext context) {
// //     final sidebarProvider =
// //         Provider.of<DashboardScreenProviderForStoreManager>(context);
// //     final otherProvider =
// //         Provider.of<StoreManagerWebProvider>(context, listen: false);

// //     // FIXED: Instead of a static bool, we trigger the clear logic
// //     // only when the build context is first established for this instance.
// //     // This ensures that every time we navigate FROM Splash TO Home, it clears.
// //     WidgetsBinding.instance.addPostFrameCallback((_) {
// //       // We check if the provider actually needs clearing to avoid loops
// //       if (otherProvider.needsInitialClear) {
// //         otherProvider.clearFormFields();
// //         otherProvider.setNeedsInitialClear(
// //             false); // Update a flag in your Provider instead
// //         print('✅ [HOME] clearFormFields() called via Provider flag');
// //       }
// //     });

// //     return Scaffold(
// //       backgroundColor: whiteFFFF,
// //       body: Padding(
// //         padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 15),
// //         child: Row(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             Sidebar(regionId: regionId),
// //             sizedBoxWT10,
// //             Expanded(
// //               child: _buildContent(sidebarProvider, otherProvider),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   Widget _buildContent(
// //     DashboardScreenProviderForStoreManager sidebarProvider,
// //     StoreManagerWebProvider otherProvider,
// //   ) {
// //     switch (sidebarProvider.selectedIndex) {
// //       case 0:
// //         if (sidebarProvider.showTransferPreviewForRoute == true) {
// //           return TransferPreviewStoreweb();
// //         } else if (sidebarProvider.showTransferStatusForRoute == true) {
// //           return StockTransferPageStoreManagerWeb(
// //             routeNumber: sidebarProvider.currentRouteNumber,
// //             executiveVisible: sidebarProvider.routeVisible,
// //             executiveName: sidebarProvider.currentExecutiveName,
// //           );
// //         } else if (sidebarProvider.showDailyClosingSecond == true) {
// //           return DailyClosingPageSecond(
// //             executive: sidebarProvider.isExecutiveClosing,
// //             regionId: regionId,
// //             routeID: routeId,
// //             executiveName: sidebarProvider.selectedExecutiveName,
// //             routenumber: sidebarProvider.routeNo,
// //           );
// //         } else if (sidebarProvider.showDailyClosing == true) {
// //           return DailyClosingPageStoreManagerWeb(
// //             executive: sidebarProvider.isExecutiveClosing,
// //             regionId: regionId,
// //             routeID: sidebarProvider.routeId,
// //             executiveName: sidebarProvider.selectedExecutiveName,
// //             routenumber: sidebarProvider.routeNo,
// //             executiveId: sidebarProvider.executiveId,
// //           );
// //         } else if (sidebarProvider.showRouteBottleStoreWeb == true) {
// //           return RouteDetailsPageSM(
// //             routeNumber: sidebarProvider.routeNo,
// //             executiveName: sidebarProvider.selectedExecutiveName,
// //             executive: sidebarProvider.isExecutive,
// //             regionId: otherProvider.currentStaffDetails?.staffRegionId,
// //             executiveId: sidebarProvider.executiveId,
// //             routeId: sidebarProvider.routeId,
// //           );
// //         }
// //         break;

// //       case 1:
// //         if (sidebarProvider.showTransferPreview == true) {
// //           return TransferPreviewStoreweb();
// //         } else if (sidebarProvider.showTransferStatus == true) {
// //           return const StockTransferPageStoreManagerWeb();
// //         } else if (sidebarProvider.showPendingTransferStatus == true ||
// //             sidebarProvider.showApprovedTransferStatus == true) {
// //           return TransferStatusStoreweb();
// //         }
// //         break;

// //       case 2:
// //         if (sidebarProvider.showTransferPreviewForWareHouse == true) {
// //           return WareHouseTransferPreviewStoreManager();
// //         }
// //         if (sidebarProvider.showInventoryTransfer == true) {
// //           return wareHouseTransferScreen();
// //         }
// //         break;

// //       case 4:
// //         if (sidebarProvider.showEditMOQ == true) {
// //           return const EditMoqScreen_storeManager();
// //         } else if (sidebarProvider.showMinimumOrder == true) {
// //           return MinimunOrderStoreweb();
// //         }
// //         break;

// //       case 6:
// //         if (sidebarProvider.showStockTransfer == true) {
// //           return const StockTransfer_StoreManager();
// //         } else if (sidebarProvider.showStoreOperator == true) {
// //           return const StoreOperatorsInfoScreen();
// //         }
// //         break;
// //     }

// //     // Fallback to the main sections list if no sub-conditions are met
// //     return sections[sidebarProvider.selectedIndex];
// //   }
// // }

// // class CouponCard extends StatelessWidget {
// //   const CouponCard({super.key, required this.couponCode, required this.count});
// //   final String couponCode;
// //   final String count;

// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       padding: const EdgeInsets.all(12),
// //       decoration: BoxDecoration(
// //         image: const DecorationImage(
// //             image: AssetImage(
// //               'assets/icons/FrameBg1.png',
// //             ),
// //             fit: BoxFit.cover),
// //         color: const Color(0xFFFDf8FE),
// //         borderRadius: BorderRadius.circular(8),
// //         boxShadow: [
// //           BoxShadow(
// //             color: Colors.black.withOpacity(0.08),
// //             spreadRadius: 1,
// //             blurRadius: 7,
// //             offset: const Offset(0, 1),
// //           ),
// //         ],
// //       ),
// //       child: Column(
// //         mainAxisSize: MainAxisSize.min,
// //         mainAxisAlignment: MainAxisAlignment.center,
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           Text("Coupon $couponCode AED",
// //               style: const TextStyle(
// //                   fontSize: 14, color: black0000, fontWeight: FontWeight.w600)),
// //           sizedBoxHT10,
// //           Row(
// //             children: [
// //               CircleAvatar(
// //                 radius: 16,
// //                 child: Center(
// //                   child: Image.asset(
// //                     'assets/icons/coupan.png',
// //                     scale: 4,
// //                     color: const Color(0xFF9913A2),
// //                   ),
// //                 ),
// //               ),
// //               Text(count,
// //                   style: const TextStyle(
// //                       fontSize: 28,
// //                       fontWeight: FontWeight.w600,
// //                       color: Color(0xFF9913A2))),
// //             ],
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // class CouponCardSection extends StatelessWidget {
// //   const CouponCardSection({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return GridView(
// //       shrinkWrap: true,
// //       gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
// //           crossAxisCount: 4, mainAxisExtent: 100, crossAxisSpacing: 16),
// //       children: const [
// //         CouponCard(couponCode: '375', count: '180'),
// //         CouponCard(couponCode: '380', count: '180'),
// //         CouponCard(couponCode: '385', count: '180'),
// //         CouponCard(couponCode: '390', count: '180'),
// //       ],
// //     );
// //   }
// // }

// // class AnimatedMenuButton extends StatefulWidget {
// //   const AnimatedMenuButton({super.key});

// //   @override
// //   State<AnimatedMenuButton> createState() => _AnimatedMenuButtonState();
// // }

// // class _AnimatedMenuButtonState extends State<AnimatedMenuButton> {
// //   int selectedIndex = 0;

// //   @override
// //   Widget build(BuildContext context) {
// //     return Center(
// //       child: Stack(
// //         children: [
// //           AnimatedPositioned(
// //             top: 6 + selectedIndex * 70,
// //             duration: const Duration(milliseconds: 500),
// //             curve: Curves.elasticOut,
// //             child: Container(
// //               height: 56,
// //               width: 250,
// //               decoration: BoxDecoration(
// //                   borderRadius: BorderRadius.circular(10),
// //                   color: Colors.deepPurpleAccent),
// //             ),
// //           ),
// //           Column(
// //             mainAxisSize: MainAxisSize.min,
// //             children: [
// //               NavigationItem(
// //                 isSelected: selectedIndex == 0,
// //                 onClick: () => setState(() => selectedIndex = 0),
// //               ),
// //               NavigationItem(
// //                 isSelected: selectedIndex == 1,
// //                 onClick: () => setState(() => selectedIndex = 1),
// //               ),
// //               NavigationItem(
// //                 isSelected: selectedIndex == 2,
// //                 onClick: () => setState(() => selectedIndex = 2),
// //               ),
// //             ],
// //           )
// //         ],
// //       ),
// //     );
// //   }
// // }

// // class NavigationItem extends StatelessWidget {
// //   final bool isSelected;
// //   final Function()? onClick;

// //   const NavigationItem({super.key, this.isSelected = false, this.onClick});

// //   @override
// //   Widget build(BuildContext context) {
// //     return Padding(
// //       padding: const EdgeInsets.all(10),
// //       child: InkWell(
// //         onTap: onClick,
// //         borderRadius: BorderRadius.circular(16),
// //         child: SizedBox(
// //           height: 50,
// //           width: MediaQuery.of(context).size.width,
// //           child: Row(
// //             crossAxisAlignment: CrossAxisAlignment.center,
// //             mainAxisAlignment: MainAxisAlignment.start,
// //             mainAxisSize: MainAxisSize.min,
// //             children: [
// //               TweenAnimationBuilder(
// //                   tween: ColorTween(
// //                     begin: isSelected ? Colors.grey : Colors.white,
// //                     end: isSelected ? Colors.white : Colors.grey,
// //                   ),
// //                   duration: const Duration(milliseconds: 100),
// //                   builder: (context, value, _) => Icon(
// //                         Icons.account_balance_outlined,
// //                         color: value as Color,
// //                       )),
// //               const SizedBox(width: 16),
// //               Expanded(
// //                 child: TweenAnimationBuilder(
// //                     tween: ColorTween(
// //                       begin: isSelected ? Colors.grey : Colors.white,
// //                       end: isSelected ? Colors.white : Colors.grey,
// //                     ),
// //                     duration: const Duration(milliseconds: 100),
// //                     builder: (context, value, _) => Text(
// //                           "Navigation Item",
// //                           style: Theme.of(context)
// //                               .textTheme
// //                               .bodyMedium
// //                               ?.copyWith(color: value as Color),
// //                         )),
// //               )
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }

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

  Widget _getSectionByIndex(int index) {
    final stopwatch = Stopwatch()..start();
    print(
        '🟡 [_getSectionByIndex] START — index: $index | time: ${DateTime.now()}');

    Widget result;
    switch (index) {
      case 0:
        print(
            '🟡 [_getSectionByIndex] Building RouteStoreweb | regionId: ${widget.regionId} | time: ${DateTime.now()}');
        result = RouteStoreweb(regionId: widget.regionId);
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
            '🟡 [_getSectionByIndex] Building dashBoardScreenManager | regionId: ${widget.regionId} | time: ${DateTime.now()}');
        result = dashBoardScreenManager(regionId: widget.regionId ?? '');
        break;
      case 10:
        print(
            '🟡 [_getSectionByIndex] Building CouponTransferScreen | regionId: ${widget.regionId} | time: ${DateTime.now()}');
        result = CouponTransferScreen(regionId: widget.regionId ?? '');
        break;
      case 11:
        print(
            '🟡 [_getSectionByIndex] Building DamageReportScreen | time: ${DateTime.now()}');
        result = const DamageReportScreen();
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
    print(
        '🏠 [HOME build] START | regionId: ${widget.regionId} | routeId: ${widget.routeId} | time: ${DateTime.now()}');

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
            Sidebar(regionId: widget.regionId),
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
    print('🏠 [_buildContent] sidebarProvider flags:'
        ' showTransferPreviewForRoute=${sidebarProvider.showTransferPreviewForRoute}'
        ' | showTransferStatusForRoute=${sidebarProvider.showTransferStatusForRoute}'
        ' | showDailyClosingSecond=${sidebarProvider.showDailyClosingSecond}'
        ' | showDailyClosing=${sidebarProvider.showDailyClosing}'
        ' | showRouteBottleStoreWeb=${sidebarProvider.showRouteBottleStoreWeb}'
        ' | showTransferPreview=${sidebarProvider.showTransferPreview}'
        ' | showTransferStatus=${sidebarProvider.showTransferStatus}'
        ' | showPendingTransferStatus=${sidebarProvider.showPendingTransferStatus}'
        ' | showApprovedTransferStatus=${sidebarProvider.showApprovedTransferStatus}'
        ' | showInventoryTransfer=${sidebarProvider.showInventoryTransfer}'
        ' | showTransferPreviewForWareHouse=${sidebarProvider.showTransferPreviewForWareHouse}'
        ' | showEditMOQ=${sidebarProvider.showEditMOQ}'
        ' | showMinimumOrder=${sidebarProvider.showMinimumOrder}'
        ' | showStockTransfer=${sidebarProvider.showStockTransfer}'
        ' | showStoreOperator=${sidebarProvider.showStoreOperator}'
        ' | time: ${DateTime.now()}');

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
            regionId: widget.regionId,
            routeID: widget.routeId,
            executiveName: sidebarProvider.selectedExecutiveName,
            routenumber: sidebarProvider.routeNo,
          );
        } else if (sidebarProvider.showDailyClosing ?? false) {
          print(
              '🏠 [_buildContent] → DailyClosingPageStoreManagerWeb | routeId: ${sidebarProvider.routeId} | time: ${DateTime.now()}');
          result = DailyClosingPageStoreManagerWeb(
            executive: sidebarProvider.isExecutiveClosing,
            regionId: widget.regionId,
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
