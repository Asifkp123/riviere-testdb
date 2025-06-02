// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:riviere/Constants/SizedBox.dart';
// import 'package:riviere/Constants/fontSize.dart';
// import 'package:riviere/Constants/fontWeights.dart';
// import 'package:riviere/Constants/myColors.dart';
// import 'package:riviere/Modules/Store%20Operator/Provider/DbProviderForStoreOperator.dart';
// import 'package:riviere/Modules/Store%20Operator/views/routeHomeScreen/view/ClosedPage.dart';
// import 'package:riviere/Modules/Store%20Operator/views/routeHomeScreen/view/routeScreen/routeScreen.dart';
// import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
//
// class routeHomeScreen_storeOperator extends StatelessWidget {
//   const routeHomeScreen_storeOperator({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     // final storeManagerProvider = Provider.of<StoreManagerProvider>(context);
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//
//     return Consumer<DbProviderForStoreOperator>(
//       builder: (context1,value,child) {
//         return Scaffold(
//           backgroundColor: whiteF7F7,
//           // appBar: DriverAppBarWidget(
//           //   title: 'Store Operator',
//           //   subtitle: 'Abu Dhabi',
//           //   height: height / 13,
//           // ),
//           body: Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
//             child: SingleChildScrollView(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const SizedBox(
//                     height: 10,
//                   ),
//                   Container(
//                     padding:
//                         const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(8),
//                       gradient: LinearGradient(
//                         colors: [
//                           Color.fromRGBO(44, 63, 157, 1), // First color
//                           Color.fromRGBO(0, 127, 230, 1), // Second color
//                         ],
//                         begin: Alignment.topLeft, // Gradient starting point
//                         end: Alignment.bottomRight, // Gradient ending point
//                       ),
//                     ),
//                     child: Column(
//                       children: [
//                         FittedBox(
//                           child: Text_Widget(
//                             text: "Store Status",
//                             fontSize: 20,
//                             fontweight: wt500,
//                             color: whiteFFFF,
//                           ),
//                         ),
//                         Container(
//                           width: width,
//                           height: 0.5,
//                           decoration: BoxDecoration(
//                             gradient: LinearGradient(
//                               colors: [
//                                 Color.fromRGBO(255, 255, 255, 0), // Pure white
//                                 Color.fromRGBO(
//                                     245, 245, 245, 1), // Slightly off-white
//                                 Color.fromRGBO(
//                                     235, 235, 235, 0), // Light grayish-white
//                               ],
//                               stops: [
//                                 0.0,
//                                 0.5,
//                                 1.0
//                               ], // Color stops for equal distribution
//                               begin: Alignment.topLeft, // Gradient starts here
//                               end: Alignment.bottomRight, // Gradient ends here
//                             ),
//                           ),
//                         ),
//                         sizedBoxHT10,
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceAround,
//                           children: [
//                             Expanded(
//                               child: Container(
//                                 padding: EdgeInsets.symmetric(
//                                     vertical: 8, horizontal: 18),
//                                 decoration: BoxDecoration(
//                                     color: whiteFFFF,
//                                     borderRadius: BorderRadius.circular(12)),
//                                 child: Column(
//                                   children: [
//                                     ShaderMask(
//                                       shaderCallback: (bounds) => LinearGradient(
//                                         colors: [
//                                           Color.fromARGB(
//                                               255, 5, 150, 253), // First color
//                                           Color.fromARGB(
//                                               255, 0, 127, 230), // Second color
//                                           Color.fromARGB(
//                                               255, 0, 117, 225) // Light green
//                                         ],
//                                         begin: Alignment.topLeft,
//                                         end: Alignment.bottomRight,
//                                       ).createShader(Rect.fromLTWH(
//                                           0.0, 0.0, bounds.width, bounds.height)),
//                                       blendMode: BlendMode.srcIn,
//                                       child: FittedBox(
//                                         child: Text_Widget(
//                                           text: "${value.currentStaffDetails?.staffRoute.length ?? 0} ",
//                                           fontSize: font24,
//                                           fontweight: FontWeight.w800,
//                                         ),
//                                       ),
//                                     ),
//                                     Container(
//                                       width: width,
//                                       height: 0.5,
//                                       decoration: BoxDecoration(
//                                         gradient: LinearGradient(
//                                           colors: [
//                                             Colors.white, Colors.grey[300]!,
//                                             Colors.white // Light grayish-white
//                                           ],
//                                           stops: [
//                                             0.0,
//                                             0.5,
//                                             1.0
//                                           ], // Color stops for equal distribution
//                                           begin: Alignment
//                                               .topLeft, // Gradient starts here
//                                           end: Alignment
//                                               .bottomRight, // Gradient ends here
//                                         ),
//                                       ),
//                                     ),
//                                     ShaderMask(
//                                       shaderCallback: (bounds) => LinearGradient(
//                                         colors: [
//                                           Color.fromARGB(
//                                               255, 5, 150, 253), // First color
//                                           Color.fromARGB(
//                                               255, 0, 127, 230), // Second color
//                                           Color.fromARGB(
//                                               255, 0, 117, 225), // Light green
//                                         ],
//                                         begin: Alignment.topLeft,
//                                         end: Alignment.bottomRight,
//                                       ).createShader(Rect.fromLTWH(
//                                           0.0, 0.0, bounds.width, bounds.height)),
//                                       blendMode: BlendMode.srcIn,
//                                       child: FittedBox(
//                                         child: Text_Widget(
//                                           text: "Total Routes",
//                                           fontSize: font10,
//                                           fontweight: FontWeight.w500,
//                                         ),
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                             sizedBoxWT5,
//                             Expanded(
//                               child: Container(
//                                 padding: EdgeInsets.symmetric(
//                                     vertical: 8, horizontal: 18),
//                                 decoration: BoxDecoration(
//                                     color: whiteFFFF,
//                                     borderRadius: BorderRadius.circular(12)),
//                                 child: Column(
//                                   children: [
//                                     ShaderMask(
//                                       shaderCallback: (bounds) => LinearGradient(
//                                         colors: [
//                                           Color.fromARGB(
//                                               255, 0, 207, 117), // First color
//                                           Color.fromARGB(
//                                               255, 0, 188, 94), // Second color
//                                           Color.fromARGB(
//                                               255, 0, 158, 45), // Light green
//                                         ],
//                                         begin: Alignment.topLeft,
//                                         end: Alignment.bottomRight,
//                                       ).createShader(Rect.fromLTWH(
//                                           0.0, 0.0, bounds.width, bounds.height)),
//                                       blendMode: BlendMode.srcIn,
//                                       child: Text_Widget(
//                                         text: "40",
//                                         fontSize: font24,
//                                         fontweight: FontWeight.w800,
//                                       ),
//                                     ),
//                                     Container(
//                                       width: width,
//                                       height: 0.5,
//                                       decoration: BoxDecoration(
//                                         gradient: LinearGradient(
//                                           colors: [
//                                             Colors.white, Colors.grey[300]!,
//                                             Colors.white // Light grayish-white
//                                           ],
//                                           stops: [
//                                             0.0,
//                                             0.5,
//                                             1.0
//                                           ], // Color stops for equal distribution
//                                           begin: Alignment
//                                               .topLeft, // Gradient starts here
//                                           end: Alignment
//                                               .bottomRight, // Gradient ends here
//                                         ),
//                                       ),
//                                     ),
//                                     ShaderMask(
//                                       shaderCallback: (bounds) => LinearGradient(
//                                         colors: [
//                                           Color.fromARGB(
//                                               255, 0, 207, 117), // First color
//                                           Color.fromARGB(
//                                               255, 0, 188, 94), // Second color
//                                           Color.fromARGB(
//                                               255, 0, 158, 45), // Light green
//                                         ],
//                                         begin: Alignment.topLeft,
//                                         end: Alignment.bottomRight,
//                                       ).createShader(Rect.fromLTWH(
//                                           0.0, 0.0, bounds.width, bounds.height)),
//                                       blendMode: BlendMode.srcIn,
//                                       child: FittedBox(
//                                         child: Text_Widget(
//                                           text: "Closed",
//                                           fontSize: font10,
//                                           fontweight: FontWeight.w500,
//                                         ),
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                             sizedBoxWT5,
//                             Expanded(
//                               child: Container(
//                                 padding: EdgeInsets.symmetric(
//                                     vertical: 8, horizontal: 4),
//                                 decoration: BoxDecoration(
//                                     color: whiteFFFF,
//                                     borderRadius: BorderRadius.circular(12)),
//                                 child: Column(
//                                   children: [
//                                     ShaderMask(
//                                       shaderCallback: (bounds) => LinearGradient(
//                                         colors: [
//                                           Color.fromARGB(
//                                               255, 248, 186, 0), // First color
//                                           Color.fromARGB(
//                                               255, 246, 169, 0), // Second color
//                                           Color.fromARGB(
//                                               255, 242, 146, 0), // Third color
//                                         ],
//                                         begin: Alignment.topLeft,
//                                         end: Alignment.bottomRight,
//                                       ).createShader(Rect.fromLTWH(
//                                           0.0, 0.0, bounds.width, bounds.height)),
//                                       blendMode: BlendMode.srcIn,
//                                       child: FittedBox(
//                                         child: Text_Widget(
//                                           text: "20",
//                                           fontSize: font24,
//                                           fontweight: FontWeight.w800,
//                                         ),
//                                       ),
//                                     ),
//                                     Container(
//                                       width: width,
//                                       height: 0.5,
//                                       decoration: BoxDecoration(
//                                         gradient: LinearGradient(
//                                           colors: [
//                                             Colors.white,
//                                             Colors.grey[300]!,
//                                             Colors.white
//                                           ],
//                                           stops: [
//                                             0.0,
//                                             0.5,
//                                             1.0
//                                           ], // Color stops for equal distribution
//                                           begin: Alignment
//                                               .topLeft, // Gradient starts here
//                                           end: Alignment
//                                               .bottomRight, // Gradient ends here
//                                         ),
//                                       ),
//                                     ),
//                                     ShaderMask(
//                                       shaderCallback: (bounds) => LinearGradient(
//                                         colors: [
//                                           Color.fromARGB(
//                                               255, 248, 186, 0), // First color
//                                           Color.fromARGB(
//                                               255, 246, 169, 0), // Second color
//                                           Color.fromARGB(
//                                               255, 242, 146, 0), // Third color
//                                           // Light green
//                                         ],
//                                         begin: Alignment.topLeft,
//                                         end: Alignment.bottomRight,
//                                       ).createShader(Rect.fromLTWH(
//                                           0.0, 0.0, bounds.width, bounds.height)),
//                                       blendMode: BlendMode.srcIn,
//                                       child: FittedBox(
//                                         child: Text_Widget(
//                                           text: "Approval Pending",
//                                           fontSize: font10,
//                                           fontweight: FontWeight.w500,
//                                         ),
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//
//                   // Padding(
//                   //   padding:  EdgeInsets.symmetric(horizontal: 0),
//                   //   child: Container(
//                   //     decoration: BoxDecoration(
//                   //         color: whiteFFFF,
//                   //         borderRadius: BorderRadius.circular(14)),
//                   //     child: Autocomplete<String>(
//                   //       optionsBuilder: (TextEditingValue textEditingValue) {
//                   //         if (value.currentStaffDetails == null) {
//                   //           return  Iterable<String>.empty();
//                   //         }
//                   //         return value.currentStaffDetails!.staffRoute
//                   //             .where((String route) =>
//                   //             route.toLowerCase().contains(textEditingValue.text.toLowerCase()))
//                   //             .toList();
//                   //       },
//                   //       displayStringForOption: (String option) => option,
//                   //       fieldViewBuilder: (BuildContext context,
//                   //           TextEditingController fieldTextEditingController,
//                   //           FocusNode fieldFocusNode,
//                   //           VoidCallback onFieldSubmitted) {
//                   //         return TextField(
//                   //           textAlign: TextAlign.left,
//                   //           focusNode: fieldFocusNode,
//                   //           controller: fieldTextEditingController,
//                   //           decoration: InputDecoration(
//                   //             contentPadding:
//                   //              EdgeInsets.symmetric(horizontal: 20, vertical: 12),
//                   //             border:  OutlineInputBorder(
//                   //               borderRadius: BorderRadius.all(Radius.circular(8)),
//                   //               borderSide: BorderSide.none,
//                   //             ),
//                   //             hintText: "Select Routes",
//                   //             hintStyle: TextStyle(
//                   //               color: grey5454,
//                   //               fontSize: 14,
//                   //               fontFamily: 'Poppins',
//                   //               fontWeight: wt500,
//                   //               height: 0,
//                   //             ),
//                   //             suffixIcon: GestureDetector(
//                   //               onTap: () {
//                   //                 fieldFocusNode.requestFocus();
//                   //                 fieldTextEditingController.clear();
//                   //               },
//                   //               child: const Icon(Icons.keyboard_arrow_down, color: grey5454),
//                   //             ),
//                   //           ),
//                   //           style: TextStyle(fontWeight: wt400, fontSize: 14),
//                   //         );
//                   //       },
//                   //       onSelected: (String selection) {
//                   //         print("Selected route: $selection");
//                   //       },
//                   //       optionsViewBuilder: (BuildContext context,
//                   //           AutocompleteOnSelected<String> onSelected,
//                   //           Iterable<String> options) {
//                   //         return Align(
//                   //           alignment: Alignment.topLeft,
//                   //           child: Material(
//                   //             child: Container(
//                   //               width: width - 30,
//                   //               height: 200,
//                   //               color: Colors.white,
//                   //               child: ListView.builder(
//                   //                 padding: const EdgeInsets.all(10.0),
//                   //                 itemCount: options.length,
//                   //                 itemBuilder: (BuildContext context, int index) {
//                   //                   final String option = options.elementAt(index);
//                   //                   return GestureDetector(
//                   //                     onTap: () {
//                   //                       onSelected(option);
//                   //                       FocusScope.of(context).unfocus();
//                   //                     },
//                   //                     child: Container(
//                   //                       color: Colors.white,
//                   //                       height: 50,
//                   //                       width: width - 30,
//                   //                       child: Column(
//                   //                         crossAxisAlignment: CrossAxisAlignment.start,
//                   //                         children: [
//                   //                           Text(option,
//                   //                               style: TextStyle(
//                   //                                   fontWeight: wt500, color: grey5454)),
//                   //                           const SizedBox(height: 10),
//                   //                         ],
//                   //                       ),
//                   //                     ),
//                   //                   );
//                   //                 },
//                   //               ),
//                   //             ),
//                   //           ),
//                   //         );
//                   //       },
//                   //     ),
//                   //
//                   //   ),
//                   // ),
//                   // sizedBoxHT10,
//                   // ListView.builder(
//                   //   shrinkWrap: true,
//                   //   itemCount: 14,
//                   //   physics: const NeverScrollableScrollPhysics(),
//                   //   itemBuilder: (context, index) {
//                   //     final routeName = 'Route -${105 + index}';
//                   //     return Padding(
//                   //       padding: const EdgeInsets.only(bottom: 10),
//                   //       child: InkWell(
//                   //         onTap: () {
//                   //           if (index % 2 != 0) {
//                   //             Navigator.push(
//                   //               context,
//                   //               MaterialPageRoute(
//                   //                 builder: (context) => RouteScreen_StoreOperator(),
//                   //               ),
//                   //             );
//                   //           } else {
//                   //             Navigator.push(
//                   //               context,
//                   //               MaterialPageRoute(
//                   //                 builder: (context) => ClosedScreen(),
//                   //               ),
//                   //             );
//                   //           }
//                   //         },
//                   //         child: Container(
//                   //           width: double.infinity,
//                   //           height: 48,
//                   //           padding: const EdgeInsets.symmetric(
//                   //             horizontal: 16,
//                   //           ),
//                   //           decoration: BoxDecoration(
//                   //               color: whiteFFFF,
//                   //               borderRadius: BorderRadius.circular(12)),
//                   //           child: Row(
//                   //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   //             children: [
//                   //               Row(
//                   //                 children: [
//                   //                   CircleAvatar(
//                   //                     radius: 14,
//                   //                     backgroundColor: const Color(0x26008ED0),
//                   //                     child: Image.asset(
//                   //                       "assets/icons/route-03New.png",
//                   //                       scale: 4,
//                   //                       color: black0000,
//                   //                     ),
//                   //                   ),
//                   //                   SizedBox(width: 8),
//                   //                   FittedBox(
//                   //                     child: Text_Widget(
//                   //                       text: routeName,
//                   //                       fontSize: font14,
//                   //                       fontweight: FontWeight.w500,
//                   //                     ),
//                   //                   ),
//                   //                 ],
//                   //               ),
//                   //               sizedBoxWT10,
//                   //               Flexible(
//                   //                 child: index % 2 == 0
//                   //                     ? FittedBox(
//                   //                         child: Text_Widget(
//                   //                           text: "Closed",
//                   //                           fontSize: font14,
//                   //                           fontweight: FontWeight.w600,
//                   //                           color: greenB315,
//                   //                         ),
//                   //                       )
//                   //                     : FittedBox(
//                   //                         child: Text_Widget(
//                   //                           text: "Pending For Approval",
//                   //                           fontSize: font14,
//                   //                           fontweight: FontWeight.w600,
//                   //                           color: orange9500,
//                   //                         ),
//                   //                       ),
//                   //               ),
//                   //             ],
//                   //           ),
//                   //         ),
//                   //       ),
//                   //     );
//                   //   },
//                   // ),
//                   //
//                   // PendingForApproveList(),
//                   // ClosedListHomePageWidget(),
//                 ],
//               ),
//             ),
//           ),
//         );
//       }
//     );
//   }
// }

// pending and closed pending approve screens ..........

// RouteScreen_StoreOperator(),   ClosedScreen(),
//routeHomeScreen_storeOperator
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Driver/Provider/Driver_provider.dart';
import 'package:riviere/Modules/Store%20Operator/Provider/StoreOperator_provider.dart';
import 'package:riviere/Modules/Store%20Operator/views/routeHomeScreen/view/ClosedPage.dart';
import 'package:riviere/Modules/Store%20Operator/views/routeHomeScreen/view/routeScreen/routeScreen.dart';
import 'package:riviere/Modules/Store%20Operator/views/transferLog/stockTransferApproved.dart';
import 'package:riviere/Modules/Store%20Operator/views/transferLog/stockTransferPending.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/dbProviderForStoreManager.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Providers/storeManagerProvider.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Admin(web)/models/adminModels.dart';
import '../../../SalesManager/views/Customers/widgets/searchWidgetWithAutoComplete.dart';
import '../../AprovalForPendingScreenExecutive.dart';
import '../../Provider/DbProviderForStoreOperator.dart';
import '../../Widgets/dailyFinalClosingScreen.dart';
import '../../closedScreenSalesExecutive.dart';
import '../../pendingScreenSalesExecutive.dart';

class routeHomeScreen_storeOperator extends StatelessWidget {
  String addedById;
  String addedByPhone;
  String addedByName;
  routeHomeScreen_storeOperator(
      {super.key,
      required this.addedById,
      required this.addedByName,
      required this.addedByPhone});

  @override
  Widget build(BuildContext context) {
    final value = Provider.of<DbProviderForStoreOperator>(context);
    var width = MediaQuery.of(context).size.width;
    return ChangeNotifierProvider(
      create: (_) => StoreOperator_provider(),
      child: DefaultTabController(
        length: 2,
        child: Scaffold(
          backgroundColor: whiteF7F7,
          appBar: PreferredSize(
            preferredSize: const Size.fromHeight(200),
            child: Container(
              color: Colors.white,
              width: double.infinity,
              child: Consumer<StoreOperator_provider>(
                builder: (context, tabProvider, child) {
                  return TabBar(
                    onTap: (index) {
                      tabProvider.updateTabIndex(index);
                    },
                    indicatorColor: blue8ED0,
                    indicatorWeight: 4.0,
                    indicatorSize: TabBarIndicatorSize.tab,
                    labelColor: black1111,
                    unselectedLabelColor: Colors.grey,
                    labelStyle: TextStyle(fontSize: font18, fontWeight: wt500),
                    unselectedLabelStyle:
                        TextStyle(fontSize: font18, fontWeight: wt500),
                    dividerColor: Colors.transparent,
                    isScrollable: false,
                    tabs: const [
                      Tab(text: 'Route '),
                      Tab(text: 'Sales Executive'),
                    ],
                  );
                },
              ),
            ),
          ),
          body: Column(
            children: [
              // Expanded TabBarView
              Expanded(
                child: TabBarView(
                  children: [
                    RouteListWidget(
                      addedById: addedById,
                      addedByName: addedByName,
                      addedByPhone: addedByPhone,
                      currentStaffDetails: value.currentStaffDetails,
                    ),
                    SalesExecutiveList(
                      addedByName: addedByName,
                      addedById: addedById,
                      addedByPhone: addedByPhone,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// class RouteListWidget extends StatelessWidget {
//   final StaffDetailsClass? currentStaffDetails;
//   String addedById;
//   String addedByName;
//   String addedByPhone;
//
//   final TextEditingController searchController = TextEditingController();
//   final ValueNotifier<List<String>> filteredRoutesNotifier = ValueNotifier([]);
//
//   RouteListWidget({
//     this.currentStaffDetails,
//     super.key,
//     required this.addedById,
//     required this.addedByName,
//     required this.addedByPhone,
//   }) {
//
//   }
//
//
//
//   void _navigateToScreen(
//       BuildContext context, String routeName, String status) async {
//     final provider = Provider.of<DbProviderForStoreOperator>(context, listen: false);
//     final value3 = Provider.of<DriverProvider>(context, listen: false);
//     if (status == "Pending"||status =='') {
//       await provider.getStockTransferForRouteStock(routeName);
//       await provider.getOperatorSpecialOrders(routeName);
//       await provider.fetchDamageDataForOperator(routeName);
//       await provider.getExcessShortageData(routeName);
//       await provider.checkApprovedByStatus(routeName);
//       Navigator.push(
//         context,
//         MaterialPageRoute(
//           builder: (context) => RoutePendingScreen(
//             addedById: addedById,
//             addedByName: addedByName,
//             addedByPhone: addedByPhone,
//           ),
//           settings: RouteSettings(arguments: routeName),
//         ),
//       );
//     }
//
//     else if (status == "Approval Pending") {
//       await provider.getStockTransferForRouteStock(routeName);
//
//       Navigator.push(
//         context,
//         MaterialPageRoute(
//           builder: (context) => DailyfinalclosingscreenForRoute(
//             routeName: routeName,
//             addedByPhone: addedByPhone,
//             addedById: addedById,
//             addedByName: addedByName,
//             isApprovalPending: status == "Approval Pending",
//           ),
//           settings: RouteSettings(arguments: routeName),
//         ),
//       );
//     } else if (status == "Closed") {
//       await provider.getStockTransferForRouteStock(routeName);
//       // Closed status => ClosedScreen
//       Navigator.push(
//         context,
//         MaterialPageRoute(
//           builder: (context) => ClosedScreen(),
//           settings: RouteSettings(arguments: routeName),
//         ),
//       );
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Consumer<DbProviderForStoreOperator>(
//         builder: (context1, value, child) {
//           String? userRegion = currentStaffDetails?.staffRegion;
//           return FutureBuilder<List<String>>(
//
//               future: value.getRouteNumbersByRegion(userRegion!),
//               builder: (context, routesSnapshot) {
//                 if (routesSnapshot.connectionState == ConnectionState.waiting) {
//                   return Center(child: Image.asset('assets/loading.gif', scale: 5));
//                 }
//
//                 final allRoutes = routesSnapshot.data ?? [];
//                 print("Routes fetched in UI: ${allRoutes.length}");
//
//                 if (allRoutes.isEmpty) {
//                   return Center(child: Text("No Routes"));
//                 }
//                 filteredRoutesNotifier.value = allRoutes;
//
//           return FutureBuilder<Map<String, int>>(
//               future: value.getStatusCounts(isExecutiveView: false),
//               builder: (context, statusSnapshot) {
//                           if (!statusSnapshot.hasData) {
//                             return Center(
//                                 child: Image.asset(
//                               'assets/loading.gif',
//                               scale: 5,
//                             )
//                             );
//                           }
//                           Map<String, int> statusCounts = statusSnapshot.data!;
//                           return SingleChildScrollView(
//                             child: Column(
//                               children: [
//                                 sizedBoxHT15,
//
//                                 SizedBox(height: 10),
//                                 Padding(
//                                   padding:
//                                       const EdgeInsets.symmetric(horizontal: 12),
//                                   child: Container(
//                                     height: 50,
//                                     decoration: BoxDecoration(
//                                       color: Colors.white,
//                                       borderRadius: BorderRadius.circular(12),
//                                       border: Border.all(
//                                           color: Colors.grey.withOpacity(0.34)),
//                                     ),
//                                     child: TextField(
//                                       controller: searchController,
//                                       decoration: InputDecoration(
//                                         hintText: "Search Routes",
//                                         prefixIcon: Icon(Icons.search),
//                                         suffixIcon: ValueListenableBuilder<
//                                             TextEditingValue>(
//                                           valueListenable: searchController,
//                                           builder: (context, value, child) {
//                                             return value.text.isNotEmpty
//                                                 ? IconButton(
//                                                     icon: Icon(Icons.close,
//                                                         color: Colors.grey),
//                                                     onPressed: () {
//                                                       searchController.clear();
//                                                       FocusScope.of(context)
//                                                           .unfocus();
//                                                       filteredRoutesNotifier.value =
//                                                           currentStaffDetails
//                                                                   ?.staffRoute ??
//                                                               [];
//                                                     },
//                                                   )
//                                                 : SizedBox();
//                                           },
//                                         ),
//                                         border: InputBorder.none,
//                                         contentPadding:
//                                             EdgeInsets.symmetric(vertical: 12),
//                                       ),
//                                       onChanged: (searchText) {
//                                         final userRoutes =
//                                             currentStaffDetails?.staffRoute ?? [];
//                                         filteredRoutesNotifier.value = searchText
//                                                 .isEmpty
//                                             ? userRoutes
//                                             : userRoutes
//                                                 .where((route) => route
//                                                     .toLowerCase()
//                                                     .contains(
//                                                         searchText.toLowerCase()))
//                                                 .toList();
//                                       },
//                                     ),
//                                   ),
//                                 ),
//                                 sizedBoxHT10,
//                                 ValueListenableBuilder<List<String>>(
//                                   valueListenable: filteredRoutesNotifier,
//                                   builder: (context, filteredRoutes, _) {
//                                     return ListView.builder(
//                                       shrinkWrap: true,
//                                       physics: NeverScrollableScrollPhysics(),
//                                       itemCount: filteredRoutes.length,
//                                       padding: EdgeInsets.zero,
//                                       itemBuilder: (context, index) {
//                                         final routeName = filteredRoutes[index];
//
//                                         return FutureBuilder<String>(
//                                             future: value.getRouteStatus(routeName),
//                                             builder: (context, snapshot) {
//                                               String status = snapshot.data ?? "";
//
//                                               Color statusColor = Colors.red;
//                                               if (status == "Approval Pending") {
//                                                 statusColor = Colors.orange;
//                                               } else if (status == "Closed") {
//                                                 statusColor = Colors.green;
//                                               }
//
//                                               return Padding(
//                                                 padding:
//                                                     EdgeInsets.only(bottom: 10),
//                                                 child: InkWell(
//                                                   onTap: () {
//                                                     _navigateToScreen(context1, routeName, status);
//                                                   },
//                                                   child: Container(
//                                                     margin: EdgeInsets.symmetric(
//                                                         horizontal: 12),
//                                                     width: double.infinity,
//                                                     height: 53,
//                                                     padding: EdgeInsets.symmetric(
//                                                         horizontal: 16),
//                                                     decoration: BoxDecoration(
//                                                       color: whiteFFFF,
//                                                       borderRadius:
//                                                           BorderRadius.circular(12),
//                                                       boxShadow: [
//                                                         BoxShadow(
//                                                           color: Colors.grey
//                                                               .withOpacity(0.10),
//                                                           blurRadius: 2,
//                                                           offset: Offset(2, 4),
//                                                         ),
//                                                       ],
//                                                     ),
//                                                     child: Row(
//                                                       mainAxisAlignment:
//                                                           MainAxisAlignment
//                                                               .spaceBetween,
//                                                       children: [
//                                                         Row(
//                                                           children: [
//                                                             CircleAvatar(
//                                                               radius: 14,
//                                                               backgroundColor:
//                                                                   const Color(
//                                                                       0x26008ED0),
//                                                               child: Image.asset(
//                                                                 "assets/icons/route-03New.png",
//                                                                 scale: 4,
//                                                                 color: black0000,
//                                                               ),
//                                                             ),
//                                                             SizedBox(width: 8),
//                                                             FittedBox(
//                                                               child: Text_Widget(
//                                                                 text: routeName,
//                                                                 fontSize: font14,
//                                                                 fontweight:
//                                                                     FontWeight.w500,
//                                                               ),
//                                                             ),
//                                                           ],
//                                                         ),
//                                                         FittedBox(
//                                                           child: status.isEmpty?
//                                                               SizedBox():
//                                                           Text_Widget(
//                                                             text: status,
//                                                             fontSize: font14,
//                                                             fontweight:
//                                                                 FontWeight.w600,
//                                                             color: statusColor,
//                                                           ),
//                                                         ),
//                                                       ],
//                                                     ),
//                                                   ),
//                                                 ),
//                                               );
//                                             });
//                                       },
//                                     );
//                                   },
//                                 ),
//                               ],
//                             ),
//                           );
//                         },
//                       );
//               });
//         }
//       );
//     }
//   }

// class RouteListWidget extends StatefulWidget {
//   final StaffDetailsClass? currentStaffDetails;
//   final String addedById;
//   final String addedByName;
//   final String addedByPhone;
//
//   RouteListWidget({
//     this.currentStaffDetails,
//     super.key,
//     required this.addedById,
//     required this.addedByName,
//     required this.addedByPhone,
//   });
//
//   @override
//   _RouteListWidgetState createState() => _RouteListWidgetState();
// }
//
// class _RouteListWidgetState extends State<RouteListWidget> {
//   final TextEditingController searchController = TextEditingController();
//   final ValueNotifier<List<String>> filteredRoutesNotifier = ValueNotifier([]);
//   List<String> allRoutes = [];
//   bool isLoading = true;
//   Map<String, int> statusCounts = {};
//   bool isStatusLoading = true;
//
//   @override
//   void initState() {
//     super.initState();
//     _loadData();
//   }
//
//   Future<void> _loadData() async {
//     final provider = Provider.of<DbProviderForStoreOperator>(context, listen: false);
//     String? userRegion = widget.currentStaffDetails?.staffRegion;
//
//     if (userRegion != null) {
//       final routes = await provider.getRouteNumbersByRegion(userRegion);
//       if (mounted) {
//         setState(() {
//           allRoutes = routes;
//           filteredRoutesNotifier.value = routes;
//           isLoading = false;
//         });
//       }
//
//       Map<String, int> counts = {'Pending': 0, 'Approval Pending': 0, 'Closed': 0};
//
//       for (String route in routes) {
//         String status = await provider.getRouteStatus(route);
//         if (status.isEmpty) {
//           status = "Pending";
//         }
//
//         if (counts.containsKey(status)) {
//           counts[status] = (counts[status] ?? 0) + 1;
//         }
//       }
//
//       if (mounted) {
//         setState(() {
//           statusCounts = counts;
//           isStatusLoading = false;
//         });
//       }
//     }
//   }
//
//   void _navigateToScreen(BuildContext context, String routeName, String status) async {
//     final provider = Provider.of<DbProviderForStoreOperator>(context, listen: false);
//     final value3 = Provider.of<DriverProvider>(context, listen: false);
//
//     showDialog(
//       context: context,
//       barrierDismissible: false,
//       builder: (BuildContext context) {
//         return Center(
//           child: Image.asset('assets/loading.gif', scale: 5),
//         );
//       },
//     );
//
//
//     try {
//       if (status == "Pending" || status == '') {
//         await Future.wait([
//           provider.getStockTransferForRouteStock(routeName),
//           provider.getOperatorSpecialOrders(routeName),
//           provider.fetchDamageDataForOperator(routeName),
//           provider.getExcessShortageData(routeName),
//           provider.checkApprovedByStatus(routeName),
//         ]);
//       } else if (status == "Approval Pending" || status == "Closed") {
//         await provider.getStockTransferForRouteStock(routeName);
//       }
//
//       Navigator.pop(context);
//
//
//       if (status == "Pending" || status == '') {
//         Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder: (context) => RoutePendingScreen(
//               addedById: "",
//               addedByName: "addedByName",
//               addedByPhone: "addedByPhone",
//             ),
//             settings: RouteSettings(arguments: routeName),
//           ),
//         );
//       } else if (status == "Approval Pending") {
//         Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder: (context) => DailyfinalclosingscreenForRoute(
//               routeName: routeName,
//               addedByPhone: "addedByPhone",
//               addedById: "addedById",
//               addedByName: "addedByName",
//               isApprovalPending: true,
//             ),
//             settings: RouteSettings(arguments: routeName),
//           ),
//         );
//       } else if (status == "Closed") {
//         Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder: (context) => ClosedScreen(),
//             settings: RouteSettings(arguments: routeName),
//           ),
//         );
//       }
//     } catch (e) {
//
//       Navigator.pop(context);
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("Error loading data: ${e.toString()}")),
//       );
//     }
//   }
//
//
//   @override
//   Widget build(BuildContext context) {
//     if (isLoading) {
//       return Center(child: Image.asset('assets/loading.gif', scale: 5));
//     }
//
//     if (allRoutes.isEmpty) {
//       return Center(child: Text("No Routes"));
//     }
//
//     return SingleChildScrollView(
//       child: Column(
//         children: [
//           sizedBoxHT10,
//           Padding(
//             padding:
//             const EdgeInsets.symmetric(horizontal: 8),
//             child: Container(
//               padding: const EdgeInsets.symmetric(
//                   horizontal: 10, vertical: 10),
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(12),
//                 gradient: LinearGradient(
//                   colors: [
//                     Color.fromRGBO(44, 63, 157, 1),
//                     Color.fromRGBO(0, 127, 230, 1),
//                   ],
//                   begin: Alignment.topLeft,
//                   end: Alignment.bottomRight,
//                 ),
//               ),
//               child: Column(
//                 children: [
//                   Text(
//                     "Status",
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 20,
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                   Container(
//                     height: 0.5,
//                     decoration: BoxDecoration(
//                       gradient: LinearGradient(
//                         colors: [
//                           Color.fromRGBO(
//                               255, 255, 255, 0), // Pure white
//                           Color.fromRGBO(245, 245, 245,
//                               1), // Slightly off-white
//                           Color.fromRGBO(235, 235, 235,
//                               0), // Light grayish-white
//                         ],
//                         stops: [
//                           0.0,
//                           0.5,
//                           1.0
//                         ], // Color stops for equal distribution
//                         begin: Alignment
//                             .topLeft, // Gradient starts here
//                         end: Alignment
//                             .bottomRight, // Gradient ends here
//                       ),
//                     ),
//                   ),
//                   SizedBox(height: 10),
//                   Row(
//                     mainAxisAlignment:
//                     MainAxisAlignment.spaceAround,
//                     children: [
//                       _buildStatusContainer(
//                         context,
//                         value: filteredRoutesNotifier.value.length,
//                         label: "Total Routes",
//                         colors: [
//                           Color.fromARGB(255, 5, 150, 253),
//                           Color.fromARGB(255, 0, 127, 230),
//                         ],
//                       ),
//                       sizedBoxWT5,
//                       _buildStatusContainer(
//                         context,
//                         value: statusCounts['Closed'] ?? 0,
//                         label: "Closed",
//                         colors: [
//                           Color.fromARGB(255, 0, 207, 117),
//                           Color.fromARGB(255, 0, 188, 94),
//                         ],
//                       ),
//                       sizedBoxWT5,
//                       _buildStatusContainer(
//                         context,
//                         value: statusCounts['Pending'] ?? 0,
//                         label: "Pending",
//                         colors: [
//                           Color.fromARGB(255, 255, 0, 0),
//                           Color.fromARGB(255, 220, 0, 0),
//                         ],
//                       ),
//                       sizedBoxWT5,
//                       _buildStatusContainer(
//                         context,
//                         value: statusCounts[
//                         'Approval Pending'] ??
//                             0,
//                         label: "Approval Pending",
//                         colors: [
//                           Color.fromARGB(255, 248, 186, 0),
//                           Color.fromARGB(255, 246, 169, 0),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),
//
//           SizedBox(height: 10),
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 12),
//             child: Container(
//               height: 50,
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(12),
//                 border: Border.all(color: Colors.grey.withOpacity(0.34)),
//               ),
//               child: TextField(
//                 controller: searchController,
//                 decoration: InputDecoration(
//                   hintText: "Search Routes",
//                   prefixIcon: Icon(Icons.search),
//                   suffixIcon: ValueListenableBuilder<TextEditingValue>(
//                     valueListenable: searchController,
//                     builder: (context, value, child) {
//                       return value.text.isNotEmpty
//                           ? IconButton(
//                         icon: Icon(Icons.close, color: Colors.grey),
//                         onPressed: () {
//                           searchController.clear();
//                           FocusScope.of(context).unfocus();
//                           filteredRoutesNotifier.value = allRoutes;
//                         },
//                       )
//                           : SizedBox();
//                     },
//                   ),
//                   border: InputBorder.none,
//                   contentPadding: EdgeInsets.symmetric(vertical: 12),
//                 ),
//                 onChanged: (searchText) {
//                   filteredRoutesNotifier.value = searchText.isEmpty
//                       ? allRoutes
//                       : allRoutes
//                       .where((route) => route
//                       .toLowerCase()
//                       .contains(searchText.toLowerCase()))
//                       .toList();
//                 },
//               ),
//             ),
//           ),
//
//           sizedBoxHT10,
//           ValueListenableBuilder<List<String>>(
//             valueListenable: filteredRoutesNotifier,
//             builder: (context, filteredRoutes, _) {
//               return ListView.builder(
//                 shrinkWrap: true,
//                 physics: NeverScrollableScrollPhysics(),
//                 itemCount: filteredRoutes.length,
//                 padding: EdgeInsets.zero,
//                 itemBuilder: (context, index) {
//                   final routeName = filteredRoutes[index];
//
//                   return FutureBuilder<String>(
//                       future: Provider.of<DbProviderForStoreOperator>(context, listen: false)
//                           .getRouteStatus(routeName),
//                       builder: (context, snapshot) {
//                         String status = snapshot.data ?? "";
//
//                         Color statusColor = Colors.red;
//                         if (status == "Approval Pending") {
//                           statusColor = Colors.orange;
//                         } else if (status == "Closed") {
//                           statusColor = Colors.green;
//                         }
//
//
//                         return Padding(
//                           padding: EdgeInsets.only(bottom: 10),
//                           child: InkWell(
//                             onTap: () {
//                               _navigateToScreen(context, routeName, status);
//                             },
//                             child: Container(
//                               margin: EdgeInsets.symmetric(horizontal: 12),
//                               width: double.infinity,
//                               height: 53,
//                               padding: EdgeInsets.symmetric(horizontal: 16),
//                               decoration: BoxDecoration(
//                                 color: whiteFFFF,
//                                 borderRadius: BorderRadius.circular(12),
//                                 boxShadow: [
//                                   BoxShadow(
//                                     color: Colors.grey.withOpacity(0.10),
//                                     blurRadius: 2,
//                                     offset: Offset(2, 4),
//                                   ),
//                                 ],
//                               ),
//                               child: Row(
//                                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                 children: [
//                                   Row(
//                                     children: [
//                                       CircleAvatar(
//                                         radius: 14,
//                                         backgroundColor: const Color(0x26008ED0),
//                                         child: Image.asset(
//                                           "assets/icons/route-03New.png",
//                                           scale: 4,
//                                           color: black0000,
//                                         ),
//                                       ),
//                                       SizedBox(width: 8),
//                                       FittedBox(
//                                         child: Text_Widget(
//                                           text: routeName,
//                                           fontSize: font14,
//                                           fontweight: FontWeight.w500,
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                   FittedBox(
//                                     child: status.isEmpty
//                                         ? SizedBox()
//                                         : Text_Widget(
//                                       text: status,
//                                       fontSize: font14,
//                                       fontweight: FontWeight.w600,
//                                       color: statusColor,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         );
//                       }
//                   );
//                 },
//               );
//             },
//           ),
//         ],
//       ),
//     );
//   }
// }

class RouteListWidget extends StatefulWidget {
  final StaffDetailsClass? currentStaffDetails;
  final String addedById;
  final String addedByName;
  final String addedByPhone;

  RouteListWidget({
    this.currentStaffDetails,
    super.key,
    required this.addedById,
    required this.addedByName,
    required this.addedByPhone,
  });

  @override
  _RouteListWidgetState createState() => _RouteListWidgetState();
}

class _RouteListWidgetState extends State<RouteListWidget> {
  final TextEditingController searchController = TextEditingController();
  final ValueNotifier<List<String>> filteredRoutesNotifier = ValueNotifier([]);
  List<String> allRoutes = [];
  bool isLoading = true;
  Map<String, int> statusCounts = {};
  bool isStatusLoading = true;
  Map<String, String> routeStatusMap = {};

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final provider = Provider.of<DbProviderForStoreOperator>(context, listen: false);
    String? userRegion = widget.currentStaffDetails?.staffRegion;

    if (userRegion != null) {
      final routes = await provider.getRouteNumbersByRegion(userRegion);
      Map<String, int> counts = {'Pending': 0, 'Approval Pending': 0, 'Closed': 0};

      // Fetch all statuses in parallel
      final statusFutures = routes.map((route) async {
        String status = await provider.getRouteStatus(route);
        status = status.isEmpty ? "" : status;
        routeStatusMap[route] = status;

        if (counts.containsKey(status)) {
          counts[status] = (counts[status] ?? 0) + 1;
        }
      });

      await Future.wait(statusFutures); // Wait for all to complete together

      if (mounted) {
        setState(() {
          allRoutes = routes;
          filteredRoutesNotifier.value = routes;
          statusCounts = counts;
          isLoading = false;
          isStatusLoading = false;
        });
      }
    }
  }


  void _navigateToScreen(BuildContext context, String routeName, String status,) async {
    final provider = Provider.of<DbProviderForStoreOperator>(context, listen: false);
    final value3 = Provider.of<DriverProvider>(context, listen: false);

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Center(child: Image.asset('assets/loading.gif', scale: 5));
      },
    );

    try {
      if (status == "Pending" || status == '') {
        // Run all fetches in parallel
        await Future.wait([
          provider.getStockTransferForRouteStock(routeName),
          provider.getOperatorSpecialOrders(routeName),
          provider.fetchDamageDataForOperator(routeName),
          provider.getExcessShortageData(routeName),
          provider.checkApprovedByStatus(routeName),
          provider.getDriverAndSalesmanByRoute(routeName),
        ]);
      } else if (status == "Approval Pending" || status == "Closed") {
        await provider.getStockTransferForRouteStock(routeName);
      }

      Navigator.pop(context); // Close the loading dialog

      // Navigation
      if (status == "Pending" || status == '') {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => RoutePendingScreen(
              addedById: widget.addedById,
              addedByName: widget.addedByName,
              addedByPhone: widget.addedByPhone,
            ),
            settings: RouteSettings(arguments: routeName),
          ),
        );
      } else if (status == "Approval Pending") {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DailyfinalclosingscreenForRoute(
              routeName: routeName,
              addedByPhone: widget.addedByPhone,
              addedById: widget.addedById,
              addedByName: widget.addedByName,
              isApprovalPending: true,
            ),
            settings: RouteSettings(arguments: routeName),
          ),
        );
      } else if (status == "Closed") {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ClosedScreen(),
            settings: RouteSettings(arguments: routeName),
          ),
        );
      }
    } catch (e) {
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error loading data: ${e.toString()}")),
      );
    }
  }


  // Future<void> _loadData() async {
  //   final provider = Provider.of<DbProviderForStoreOperator>(context, listen: false);
  //   String? userRegion = widget.currentStaffDetails?.staffRegion;
  //
  //   if (userRegion != null) {
  //
  //     final routes = await provider.getRouteNumbersByRegion(userRegion);
  //
  //     Map<String, int> counts = {'Pending': 0, 'Approval Pending': 0, 'Closed': 0};
  //
  //     for (String route in routes) {
  //       String status = await provider.getRouteStatus(route);
  //
  //       if (status.isEmpty) {
  //         status = "";
  //       }
  //
  //       routeStatusMap[route] = status;
  //
  //       if (counts.containsKey(status)) {
  //         counts[status] = (counts[status] ?? 0) + 1;
  //       }
  //     }
  //
  //     if (mounted) {
  //       setState(() {
  //         allRoutes = routes;
  //         filteredRoutesNotifier.value = routes;
  //         statusCounts = counts;
  //         isLoading = false;
  //         isStatusLoading = false;
  //       });
  //     }
  //   }
  // }
  //
  // void _navigateToScreen(BuildContext context, String routeName, String status) async {
  //   final provider = Provider.of<DbProviderForStoreOperator>(context, listen: false);
  //   final value3 = Provider.of<DriverProvider>(context, listen: false);
  //
  //   showDialog(
  //     context: context,
  //     barrierDismissible: false,
  //     builder: (BuildContext context) {
  //       return Center(
  //         child: Image.asset('assets/loading.gif', scale: 5),
  //       );
  //     },
  //   );
  //
  //   try {
  //     if (status == "Pending" || status == '') {
  //       await Future.wait([
  //         provider.getStockTransferForRouteStock(routeName),
  //         provider.getOperatorSpecialOrders(routeName),
  //         provider.fetchDamageDataForOperator(routeName),
  //         provider.getExcessShortageData(routeName),
  //         provider.checkApprovedByStatus(routeName),
  //       ]);
  //     } else if (status == "Approval Pending" || status == "Closed") {
  //       await provider.getStockTransferForRouteStock(routeName);
  //     }
  //
  //     Navigator.pop(context);
  //
  //     if (status == "Pending" || status == '') {
  //       Navigator.push(
  //         context,
  //         MaterialPageRoute(
  //           builder: (context) => RoutePendingScreen(
  //             addedById: widget.addedById,
  //             addedByName: widget.addedByName,
  //             addedByPhone: widget.addedByPhone,
  //           ),
  //           settings: RouteSettings(arguments: routeName),
  //         ),
  //       );
  //     } else if (status == "Approval Pending") {
  //       Navigator.push(
  //         context,
  //         MaterialPageRoute(
  //           builder: (context) => DailyfinalclosingscreenForRoute(
  //             routeName: routeName,
  //             addedByPhone: widget.addedByPhone,
  //             addedById: widget.addedById,
  //             addedByName: widget.addedByName,
  //             isApprovalPending: true,
  //           ),
  //           settings: RouteSettings(arguments: routeName),
  //         ),
  //       );
  //     } else if (status == "Closed") {
  //       Navigator.push(
  //         context,
  //         MaterialPageRoute(
  //           builder: (context) => ClosedScreen(),
  //           settings: RouteSettings(arguments: routeName),
  //         ),
  //       );
  //     }
  //   } catch (e) {
  //     Navigator.pop(context);
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(content: Text("Error loading data: ${e.toString()}")),
  //     );
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Center(child: Image.asset('assets/loading.gif', scale: 5));
    }

    if (allRoutes.isEmpty) {
      return Center(child: Text("No Routes"));
    }

    return SingleChildScrollView(
      child: Column(
        children: [
          sizedBoxHT10,
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                gradient: LinearGradient(
                  colors: [
                    Color.fromRGBO(44, 63, 157, 1),
                    Color.fromRGBO(0, 127, 230, 1),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                children: [
                  Text(
                    "Status",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Container(
                    height: 0.5,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Color.fromRGBO(255, 255, 255, 0),
                          Color.fromRGBO(245, 245, 245, 1),
                          Color.fromRGBO(235, 235, 235, 0),
                        ],
                        stops: [0.0, 0.5, 1.0],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildStatusContainer(
                        context,
                        value: filteredRoutesNotifier.value.length,
                        label: "Total Routes",
                        colors: [
                          Color.fromARGB(255, 5, 150, 253),
                          Color.fromARGB(255, 0, 127, 230),
                        ],
                      ),
                      sizedBoxWT5,
                      _buildStatusContainer(
                        context,
                        value: statusCounts['Closed'] ?? 0,
                        label: "Closed",
                        colors: [
                          Color.fromARGB(255, 0, 207, 117),
                          Color.fromARGB(255, 0, 188, 94),
                        ],
                      ),
                      sizedBoxWT5,
                      _buildStatusContainer(
                        context,
                        value: statusCounts['Pending'] ?? 0,
                        label: "Pending",
                        colors: [
                          Color.fromARGB(255, 255, 0, 0),
                          Color.fromARGB(255, 220, 0, 0),
                        ],
                      ),
                      sizedBoxWT5,
                      _buildStatusContainer(
                        context,
                        value: statusCounts['Approval Pending'] ?? 0,
                        label: "Approval Pending",
                        colors: [
                          Color.fromARGB(255, 248, 186, 0),
                          Color.fromARGB(255, 246, 169, 0),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Container(
              height: 50,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.withOpacity(0.34)),
              ),
              child: TextField(
                controller: searchController,
                decoration: InputDecoration(
                  hintText: "Search Routes",
                  prefixIcon: Icon(Icons.search),
                  suffixIcon: ValueListenableBuilder<TextEditingValue>(
                    valueListenable: searchController,
                    builder: (context, value, child) {
                      return value.text.isNotEmpty
                          ? IconButton(
                        icon: Icon(Icons.close, color: Colors.grey),
                        onPressed: () {
                          searchController.clear();
                          FocusScope.of(context).unfocus();
                          filteredRoutesNotifier.value = allRoutes;
                        },
                      )
                          : SizedBox();
                    },
                  ),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 12),
                ),
                onChanged: (searchText) {
                  filteredRoutesNotifier.value = searchText.isEmpty
                      ? allRoutes
                      : allRoutes
                      .where((route) =>
                      route.toLowerCase().contains(searchText.toLowerCase()))
                      .toList();
                },
              ),
            ),
          ),
          sizedBoxHT10,
          ValueListenableBuilder<List<String>>(
            valueListenable: filteredRoutesNotifier,
            builder: (context, filteredRoutes, _) {
              return ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: filteredRoutes.length,
                padding: EdgeInsets.zero,
                itemBuilder: (context, index) {
                  final routeName = filteredRoutes[index];


                  String status = routeStatusMap[routeName] ?? '';
                  if (status.isEmpty) status = "";

                  Color statusColor = Colors.red;
                  if (status == "Approval Pending") {
                    statusColor = Colors.orange;
                  } else if (status == "Closed") {
                    statusColor = Colors.green;
                  }

                  return Padding(
                    padding: EdgeInsets.only(bottom: 10),
                    child: InkWell(
                      onTap: () {
                        _navigateToScreen(context, routeName, status);
                      },
                      child: Container(
                        margin: EdgeInsets.symmetric(horizontal: 12),
                        width: double.infinity,
                        height: 53,
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.10),
                              blurRadius: 2,
                              offset: Offset(2, 4),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                CircleAvatar(
                                  radius: 14,
                                  backgroundColor: const Color(0x26008ED0),
                                  child: Image.asset(
                                    "assets/icons/route-03New.png",
                                    scale: 4,
                                    color: black0000,
                                  ),
                                ),
                                SizedBox(width: 8),
                                FittedBox(
                                  child: Text_Widget(
                                    text: routeName,
                                    fontSize: font14,
                                    fontweight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                            FittedBox(
                              child: status.isEmpty
                                  ? SizedBox()
                                  : Text_Widget(
                                text: status,
                                fontSize: font14,
                                fontweight: FontWeight.w600,
                                color: statusColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}



class SalesExecutiveList extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;

  SalesExecutiveList(
      {Key? key,
      required this.addedById,
      required this.addedByPhone,
      required this.addedByName})
      : super(key: key);

  final TextEditingController _searchController = TextEditingController();

  final ValueNotifier<List<StaffDetailsClass>> filteredExecutivesNotifier =
      ValueNotifier([]);

  // In SalesExecutiveList class
  // void _navigateToScreen(
  //     BuildContext context, String status, String executiveName) async {
  //   final provider =
  //       Provider.of<DbProviderForStoreOperator>(context, listen: false);
  //
  //   if (status == "Pending"|| status == "") {
  //     await provider.getStockTransferForExecutive(executiveName);
  //     await provider.checkApprovedByStatus(executiveName,isExecutive: true);
  //     Navigator.push(
  //         context,
  //         MaterialPageRoute(
  //             builder: (context) => pendingScreenSaleseExecutive(
  //                   addedByPhone: addedByPhone,
  //                   addedById: addedById,
  //                   addedByName: addedByName,
  //                 ),
  //             settings: RouteSettings(arguments: executiveName)));
  //   } else if (status == "Approval Pending") {
  //     await provider.getStockTransferForExecutive(executiveName);
  //     Navigator.push(
  //         context,
  //         MaterialPageRoute(
  //             // Pass executiveName directly to the constructor
  //             builder: (context) => AprovalForPendingSalesExecutive(
  //                 salesExecutiveName: executiveName),
  //             settings: RouteSettings(arguments: executiveName)));
  //   } else if (status == "Closed") {
  //     await provider.getStockTransferForExecutive(executiveName);
  //     Navigator.push(
  //         context,
  //         MaterialPageRoute(
  //             // Pass executiveName directly to the constructor
  //             builder: (context) => AprovalForPendingSalesExecutive(
  //                 salesExecutiveName: executiveName),
  //             settings: RouteSettings(arguments: executiveName)));
  //   }
  // }
  // In SalesExecutiveList class
  void _navigateToScreen(
      BuildContext context, String status, String executiveName) async {
    final provider =
    Provider.of<DbProviderForStoreOperator>(context, listen: false);


    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Center(
          child: Image.asset('assets/loading.gif',scale: 5,),
        );
      },
    );

    try {
      if (status == "Pending"|| status == "") {
        await Future.wait([
          provider.getStockTransferForExecutive(executiveName),
          provider.checkApprovedByStatus(executiveName, isExecutive: true),
          provider.getDriverAndSalesmanByExecutiveName(executiveName),
        ]);

        // Close loading indicator
        Navigator.pop(context);

        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => pendingScreenSaleseExecutive(
                  addedByPhone: addedByPhone,
                  addedById: addedById,
                  addedByName: addedByName,
                ),
                settings: RouteSettings(arguments: executiveName)));
      } else if (status == "Approval Pending") {
        await provider.getStockTransferForExecutive(executiveName);

        // Close loading indicator
        Navigator.pop(context);

        Navigator.push(
            context,
            MaterialPageRoute(
              // Pass executiveName directly to the constructor
                builder: (context) => AprovalForPendingSalesExecutive(
                    salesExecutiveName: executiveName),
                settings: RouteSettings(arguments: executiveName)));
      } else if (status == "Closed") {
        await provider.getStockTransferForExecutive(executiveName);


        Navigator.pop(context);

        Navigator.push(
            context,
            MaterialPageRoute(

                builder: (context) => AprovalForPendingSalesExecutive(
                    salesExecutiveName: executiveName),
                settings: RouteSettings(arguments: executiveName)));
      }
    } catch (e) {

      Navigator.pop(context);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error loading data: ${e.toString()}")),
      );
    }
  }


  @override
  Widget build(BuildContext context) {
    return Consumer<DbProviderForStoreOperator>(
      builder: (context, value, child) {
        String currentRegion = value.currentStaffDetails?.staffRegion ?? '';
        List<StaffDetailsClass> regionExecutives =
            value.regionSalesExecutives[currentRegion] ?? [];

        // Set initial value
        filteredExecutivesNotifier.value = regionExecutives;

        return FutureBuilder<Map<String, int>>(
            future: value.getStatusCounts(isExecutiveView: true),
            builder: (context, statusSnapshot) {
              if (!statusSnapshot.hasData) {
                return Center(
                    child: Image.asset('assets/loading.gif', scale: 5));
              }

              Map<String, int> statusCounts = statusSnapshot.data!;

              return regionExecutives.isEmpty
                  ? Center(
                      child: Text('No sales executives found for this region'))
                  : SingleChildScrollView(
                      child: Column(
                        children: [
                          sizedBoxHT10,
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 10),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                gradient: LinearGradient(
                                  colors: [
                                    Color.fromRGBO(44, 63, 157, 1),
                                    Color.fromRGBO(0, 127, 230, 1),
                                  ],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                              ),
                              child: Column(
                                children: [
                                  Text(
                                    "Status",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 20,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  Container(
                                    height: 0.5,
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        colors: [
                                          Color.fromRGBO(
                                              255, 255, 255, 0), // Pure white
                                          Color.fromRGBO(245, 245, 245,
                                              1), // Slightly off-white
                                          Color.fromRGBO(235, 235, 235,
                                              0), // Light grayish-white
                                        ],
                                        stops: [
                                          0.0,
                                          0.5,
                                          1.0
                                        ], // Color stops for equal distribution
                                        begin: Alignment
                                            .topLeft, // Gradient starts here
                                        end: Alignment
                                            .bottomRight, // Gradient ends here
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 10),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceAround,
                                    children: [
                                      _buildStatusContainer(
                                        context,
                                        value: filteredExecutivesNotifier.value.length,
                                        label: "Total Executive",
                                        colors: [
                                          Color.fromARGB(255, 5, 150, 253),
                                          Color.fromARGB(255, 0, 127, 230),
                                        ],
                                      ),
                                      sizedBoxWT5,
                                      _buildStatusContainer(
                                        context,
                                        value: statusCounts['Closed'] ?? 0,
                                        label: "Closed",
                                        colors: [
                                          Color.fromARGB(255, 0, 207, 117),
                                          Color.fromARGB(255, 0, 188, 94),
                                        ],
                                      ),
                                      sizedBoxWT5,
                                      _buildStatusContainer(
                                        context,
                                        value: statusCounts['Pending'] ?? 0,
                                        label: "Pending",
                                        colors: [
                                          Color.fromARGB(255, 255, 0, 0),
                                          Color.fromARGB(255, 220, 0, 0),
                                        ],
                                      ),
                                      sizedBoxWT5,
                                      _buildStatusContainer(
                                        context,
                                        value:
                                            statusCounts['Approval Pending'] ??
                                                0,
                                        label: "Approval Pending",
                                        colors: [
                                          Color.fromARGB(255, 248, 186, 0),
                                          Color.fromARGB(255, 246, 169, 0),
                                        ],
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                          // Search Bar
                          Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Container(
                              height: 50,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                    color: Colors.grey.withOpacity(0.34)),
                              ),
                              child: TextField(
                                controller: _searchController,
                                decoration: InputDecoration(
                                  hintText: "Search executive ",
                                  prefixIcon: Icon(Icons.search),
                                  suffixIcon:
                                      ValueListenableBuilder<TextEditingValue>(
                                    valueListenable: _searchController,
                                    builder: (context, value, child) {
                                      return value.text.isNotEmpty
                                          ? IconButton(
                                              icon: Icon(Icons.close,
                                                  color: Colors.grey),
                                              onPressed: () {
                                                _searchController.clear();
                                                FocusScope.of(context)
                                                    .unfocus();
                                                filteredExecutivesNotifier
                                                    .value = regionExecutives;
                                              },
                                            )
                                          : SizedBox();
                                    },
                                  ),
                                  border: InputBorder.none,
                                  contentPadding:
                                      EdgeInsets.symmetric(vertical: 12),
                                ),
                                onChanged: (searchText) {
                                  if (searchText.isEmpty) {
                                    filteredExecutivesNotifier.value =
                                        regionExecutives;
                                  } else {
                                    filteredExecutivesNotifier.value =
                                        regionExecutives
                                            .where((exec) => exec.staffName
                                                .toLowerCase()
                                                .contains(
                                                    searchText.toLowerCase()))
                                            .toList();
                                  }
                                },
                              ),
                            ),
                          ),

                          // Executive List
                          ValueListenableBuilder<List<StaffDetailsClass>>(
                            valueListenable: filteredExecutivesNotifier,
                            builder: (context, filteredExecutives, _) {
                              return ListView.builder(
                                shrinkWrap: true,
                                physics: NeverScrollableScrollPhysics(),
                                itemCount: filteredExecutives.length,
                                padding: EdgeInsets.zero,
                                itemBuilder: (context, index) {
                                  final executive = filteredExecutives[index];

                                  return FutureBuilder<String>(
                                      future: value.getRouteStatus(executive.staffName,isExecutive: true),
                                      builder: (context, snapshot) {
                                        String status = snapshot.data ?? "";

                                        Color statusColor;
                                        if (status == "Approval Pending") {
                                          statusColor = Colors.orange;
                                        } else if (status == "Closed") {
                                          statusColor = Colors.green;
                                        } else {
                                          statusColor = Colors.red;
                                        }

                                        return Padding(
                                          padding:
                                              const EdgeInsets.only(bottom: 10),
                                          child: InkWell(
                                            onTap: () {
                                              _navigateToScreen(context, status,
                                                  executive.staffName);
                                            },
                                            child: Container(
                                              margin: EdgeInsets.symmetric(
                                                  horizontal: 12),
                                              width: double.infinity,
                                              height: 53,
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 16),
                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                                boxShadow: [
                                                  BoxShadow(
                                                    color: Colors.grey
                                                        .withOpacity(0.10),
                                                    blurRadius: 2,
                                                    offset: Offset(2, 4),
                                                  ),
                                                ],
                                              ),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Row(
                                                    children: [
                                                      CircleAvatar(
                                                        radius: 14,
                                                        backgroundColor:
                                                            const Color(
                                                                0x26008ED0),
                                                        child: Image.asset(
                                                          "assets/images/salesExecutiveIcon.png",
                                                          scale: 4,
                                                          color: Colors.black,
                                                        ),
                                                      ),
                                                      SizedBox(width: 8),
                                                      FittedBox(
                                                        child: Text_Widget(
                                                          text: executive
                                                              .staffName,
                                                          fontSize: font14,
                                                          fontweight:
                                                              FontWeight.w500,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  FittedBox(
                                                    child: Text_Widget(
                                                      text: status,
                                                      fontSize: font14,
                                                      fontweight:
                                                          FontWeight.w600,
                                                      color:
                                                          statusColor, // Using the dynamic statusColor variable
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        );
                                      });
                                },
                              );
                            },
                          ),
                        ],
                      ),
                    );
            });
      },
    );
  }
}

// your widget code
Widget _buildStatusContainer(
  BuildContext context, {
  required int value,
  required String label,
  required List<Color> colors,
}) {
  return Expanded(
    child: Container(
      height: 66,
      padding: EdgeInsets.symmetric(vertical: 1, horizontal: 0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ShaderMask(
            shaderCallback: (bounds) => LinearGradient(
              colors: colors,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ).createShader(
                Rect.fromLTWH(0.0, 0.0, bounds.width, bounds.height)),
            blendMode: BlendMode.srcIn,
            child: Text(
              "$value",
              style: TextStyle(
                fontSize: 22, // Reduced size to avoid overflow
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
          Container(
            height: 0.5,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.white, Colors.grey[300]!,
                  Colors.white // Light grayish-white
                ],
                stops: [0.0, 0.5, 1.0], // Color stops for equal distribution
                begin: Alignment.topLeft, // Gradient starts here
                end: Alignment.bottomRight, // Gradient ends here
              ),
            ),
          ),
          ShaderMask(
            shaderCallback: (bounds) => LinearGradient(
              colors: colors,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ).createShader(
                Rect.fromLTWH(0.0, 0.0, bounds.width, bounds.height)),
            blendMode: BlendMode.srcIn,
            child: Text(
              textAlign: TextAlign.center,
              label,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
