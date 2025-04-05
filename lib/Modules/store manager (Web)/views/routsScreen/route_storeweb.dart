import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/dashboardScreenControllerForStoreManager.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Store Operator/Provider/StoreOperator_provider.dart';
import '../../../Store Operator/modals/class.dart';
import '../../Controllers/dbProviderForStoreManager.dart';
import '../../Controllers/store_manager_web_controller.dart';

// class RouteStoreweb extends StatelessWidget {
//   RouteStoreweb({super.key});
//
//
//   @override
//   Widget build(BuildContext context) {
//
//     final provider =
//         Provider.of<DashboardScreenProviderForStoreManager>(context);
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//     return Consumer<StoreManagerWebProvider>(
//       builder: (context1,value,child) {
//         int closedCount = 0;
//         int pendingCount = 0;
//         int approvalPendingCount = 0;
//         for (var item in value.storeManagerAprovePendingList) {
//           if (item.transferStatus == "Closed") {
//             closedCount++;
//           } else if (item.transferStatus == "Pending") {
//             pendingCount++;
//           } else if (item.transferStatus == "Approval Pending") {
//             approvalPendingCount++;
//           }
//         }
//         return Scaffold(
//           backgroundColor: whiteFFFF,
//           body: Container(
//             padding:
//                 EdgeInsets.symmetric(horizontal: width / 80, vertical: width / 80),
//             height: height,
//             //width: width,
//             decoration: BoxDecoration(
//               color: whiteFFFF,
//               border: Border.all(color: greyEBEB),
//             ),
//             child: SingleChildScrollView(
//               child: Column(
//                 children: [
//
//                   Padding(
//                     padding: const EdgeInsets.symmetric(vertical: 12,horizontal: 12),
//                     child: Container(
//                       color: Colors.white,
//                       width: double.infinity,
//                       child: Consumer<StoreManagerWebProvider>(
//                         builder: (context, tabProvider, child) {
//
//                           return TabBar(
//                             onTap: (index) {
//                               tabProvider.updateTabIndex(index);
//                             },
//                             indicatorColor: blue8ED0,
//                             indicatorWeight: 4.0,
//                             indicatorSize: TabBarIndicatorSize.tab,
//                             labelColor: black1111,
//                             unselectedLabelColor: Colors.grey,
//                             labelStyle: TextStyle(fontSize: font18, fontWeight: wt500),
//                             unselectedLabelStyle:
//                             TextStyle(fontSize: font18, fontWeight: wt500),
//                             dividerColor: Colors.transparent,
//                             isScrollable: false,
//                             tabs: const [
//                               Tab(text: 'Route '),
//                               Tab(text: 'Sales Executive'),
//                             ],
//                           );
//                         },
//                       ),
//                     ),
//                   ),
//                   sizedBoxHT10,
//                   Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 8),
//                     child: Container(
//                       padding:
//                       const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(12),
//                         gradient: LinearGradient(
//                           colors: [
//                             Color.fromRGBO(44, 63, 157, 1), // First color
//                             Color.fromRGBO(0, 127, 230, 1), // Second color
//                           ],
//                           begin: Alignment.topLeft, // Gradient starting point
//                           end: Alignment.bottomRight, // Gradient ending point
//                         ),
//                       ),
//                       child: Column(
//                         children: [
//                           FittedBox(
//                             child: Text_Widget(
//                               text: "Store Status",
//                               fontSize: 20,
//                               fontweight: wt500,
//                               color: whiteFFFF,
//                             ),
//                           ),
//                           Container(
//                             width: width,
//                             height: 0.5,
//                             decoration: BoxDecoration(
//                               gradient: LinearGradient(
//                                 colors: [
//                                   Color.fromRGBO(255, 255, 255, 0), // Pure white
//                                   Color.fromRGBO(
//                                       245, 245, 245, 1), // Slightly off-white
//                                   Color.fromRGBO(
//                                       235, 235, 235, 0), // Light grayish-white
//                                 ],
//                                 stops: [
//                                   0.0,
//                                   0.5,
//                                   1.0
//                                 ], // Color stops for equal distribution
//                                 begin: Alignment.topLeft, // Gradient starts here
//                                 end: Alignment.bottomRight, // Gradient ends here
//                               ),
//                             ),
//                           ),
//                           sizedBoxHT10,
//                           Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceAround,
//                             children: [
//                               Expanded(
//                                 child: Container(
//                                   padding: EdgeInsets.symmetric(
//                                       vertical: 8, horizontal: 18),
//                                   decoration: BoxDecoration(
//                                       color: whiteFFFF,
//                                       borderRadius: BorderRadius.circular(12)),
//                                   child: Column(
//                                     children: [
//                                       ShaderMask(
//                                         shaderCallback: (bounds) => LinearGradient(
//                                           colors: [
//                                             Color.fromARGB(
//                                                 255, 5, 150, 253), // First color
//                                             Color.fromARGB(
//                                                 255, 0, 127, 230), // Second color
//                                             Color.fromARGB(
//                                                 255, 0, 117, 225) // Light green
//                                           ],
//                                           begin: Alignment.topLeft,
//                                           end: Alignment.bottomRight,
//                                         ).createShader(Rect.fromLTWH(
//                                             0.0, 0.0, bounds.width, bounds.height)),
//                                         blendMode: BlendMode.srcIn,
//                                         child: FittedBox(
//                                           child: Text_Widget(
//                                             text: "${value.storeManagerAprovePendingList.length} ",
//                                             fontSize: font24,
//                                             fontweight: FontWeight.w800,
//                                           ),
//                                         ),
//                                       ),
//                                       Container(
//                                         width: width,
//                                         height: 0.5,
//                                         decoration: BoxDecoration(
//                                           gradient: LinearGradient(
//                                             colors: [
//                                               Colors.white, Colors.grey[300]!,
//                                               Colors.white // Light grayish-white
//                                             ],
//                                             stops: [
//                                               0.0,
//                                               0.5,
//                                               1.0
//                                             ], // Color stops for equal distribution
//                                             begin: Alignment
//                                                 .topLeft, // Gradient starts here
//                                             end: Alignment
//                                                 .bottomRight, // Gradient ends here
//                                           ),
//                                         ),
//                                       ),
//                                       ShaderMask(
//                                         shaderCallback: (bounds) => LinearGradient(
//                                           colors: [
//                                             Color.fromARGB(
//                                                 255, 5, 150, 253), // First color
//                                             Color.fromARGB(
//                                                 255, 0, 127, 230), // Second color
//                                             Color.fromARGB(
//                                                 255, 0, 117, 225), // Light green
//                                           ],
//                                           begin: Alignment.topLeft,
//                                           end: Alignment.bottomRight,
//                                         ).createShader(Rect.fromLTWH(
//                                             0.0, 0.0, bounds.width, bounds.height)),
//                                         blendMode: BlendMode.srcIn,
//                                         child: FittedBox(
//                                           child: Text_Widget(
//                                             text: "Total Routes",
//                                             fontSize: font10,
//                                             fontweight: FontWeight.w500,
//                                           ),
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               ),
//                               sizedBoxWT5,
//                               Expanded(
//                                 child: Container(
//                                   padding: EdgeInsets.symmetric(
//                                       vertical: 8, horizontal: 18),
//                                   decoration: BoxDecoration(
//                                       color: whiteFFFF,
//                                       borderRadius: BorderRadius.circular(12)),
//                                   child: Column(
//                                     children: [
//                                       ShaderMask(
//                                         shaderCallback: (bounds) => LinearGradient(
//                                           colors: [
//                                             Color.fromARGB(
//                                                 255, 0, 207, 117), // First color
//                                             Color.fromARGB(
//                                                 255, 0, 188, 94), // Second color
//                                             Color.fromARGB(
//                                                 255, 0, 158, 45), // Light green
//
//                                           ],
//                                           begin: Alignment.topLeft,
//                                           end: Alignment.bottomRight,
//                                         ).createShader(Rect.fromLTWH(
//                                             0.0, 0.0, bounds.width, bounds.height)),
//                                         blendMode: BlendMode.srcIn,
//                                         child: Text_Widget(
//                                           text: closedCount.toString(),
//                                           fontSize: font24,
//                                           fontweight: FontWeight.w800,
//                                         ),
//                                       ),
//                                       Container(
//                                         width: width,
//                                         height: 0.5,
//                                         decoration: BoxDecoration(
//                                           gradient: LinearGradient(
//                                             colors: [
//                                               Colors.white, Colors.grey[300]!,
//                                               Colors.white // Light grayish-white
//                                             ],
//                                             stops: [
//                                               0.0,
//                                               0.5,
//                                               1.0
//                                             ], // Color stops for equal distribution
//                                             begin: Alignment
//                                                 .topLeft, // Gradient starts here
//                                             end: Alignment
//                                                 .bottomRight, // Gradient ends here
//                                           ),
//                                         ),
//                                       ),
//                                       ShaderMask(
//                                         shaderCallback: (bounds) => LinearGradient(
//                                           colors: [
//                                             Color.fromARGB(
//                                                 255, 0, 207, 117), // First color
//                                             Color.fromARGB(
//                                                 255, 0, 188, 94), // Second color
//                                             Color.fromARGB(
//                                                 255, 0, 158, 45), // Light green
//                                           ],
//                                           begin: Alignment.topLeft,
//                                           end: Alignment.bottomRight,
//                                         ).createShader(Rect.fromLTWH(
//                                             0.0, 0.0, bounds.width, bounds.height)),
//                                         blendMode: BlendMode.srcIn,
//                                         child: FittedBox(
//                                           child: Text_Widget(
//                                             text: "Closed",
//                                             fontSize: font10,
//                                             fontweight: FontWeight.w500,
//                                           ),
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               ),
//                               sizedBoxWT5,
//                               Expanded(
//                                 child: Container(
//                                   padding: EdgeInsets.symmetric(
//                                       vertical: 8, horizontal: 4),
//                                   decoration: BoxDecoration(
//                                       color: whiteFFFF,
//                                       borderRadius: BorderRadius.circular(12)),
//                                   child: Column(
//                                     children: [
//                                       ShaderMask(
//                                         shaderCallback: (bounds) => LinearGradient(
//                                           colors: [
//                                             Color.fromARGB(255, 255, 0, 0), // Red color
//                                             Color.fromARGB(255, 220, 0, 0), // Darker Red
//                                             Color.fromARGB(255, 200, 0, 0), // Even Darker Red
//                                           ],
//                                           begin: Alignment.topLeft,
//                                           end: Alignment.bottomRight,
//                                         ).createShader(Rect.fromLTWH(0.0, 0.0, bounds.width, bounds.height)),
//                                         blendMode: BlendMode.srcIn,
//                                         child: FittedBox(
//                                           child: Text_Widget(
//                                             text: pendingCount.toString(), // Pending count
//                                             fontSize: font24,
//                                             fontweight: FontWeight.w800,
//                                           ),
//                                         ),
//                                       ),
//
//                                       Container(
//                                         width: width,
//                                         height: 0.5,
//                                         decoration: BoxDecoration(
//                                           gradient: LinearGradient(
//                                             colors: [
//                                               Colors.white,
//                                               Colors.grey[300]!,
//                                               Colors.white
//                                             ],
//                                             stops: [
//                                               0.0,
//                                               0.5,
//                                               1.0
//                                             ], // Color stops for equal distribution
//                                             begin: Alignment
//                                                 .topLeft, // Gradient starts here
//                                             end: Alignment
//                                                 .bottomRight, // Gradient ends here
//                                           ),
//                                         ),
//                                       ),
//                                       ShaderMask(
//                                         shaderCallback: (bounds) => LinearGradient(
//                                           colors: [
//                                             Color.fromARGB(255, 255, 0, 0), // Red color
//                                             Color.fromARGB(255, 220, 0, 0), // Darker Red
//                                             Color.fromARGB(255, 200, 0, 0), // Even Darker Red
//                                           ],
//                                           begin: Alignment.topLeft,
//                                           end: Alignment.bottomRight,
//                                         ).createShader(Rect.fromLTWH(0.0, 0.0, bounds.width, bounds.height)),
//                                         blendMode: BlendMode.srcIn,
//                                         child: FittedBox(
//                                           child: Text_Widget(
//                                             text: "Pending",
//                                             fontSize: font10,
//                                             fontweight: FontWeight.w500,
//                                           ),
//                                         ),
//                                       ),
//
//                                     ],
//                                   ),
//                                 ),
//                               ),
//                               sizedBoxWT5,
//                               Expanded(
//                                 child: Container(
//                                   padding: EdgeInsets.symmetric(
//                                       vertical: 8, horizontal: 4),
//                                   decoration: BoxDecoration(
//                                       color: whiteFFFF,
//                                       borderRadius: BorderRadius.circular(12)),
//                                   child: Column(
//                                     children: [
//                                       ShaderMask(
//                                         shaderCallback: (bounds) => LinearGradient(
//                                           colors: [
//                                             Color.fromARGB(
//                                                 255, 248, 186, 0), // First color
//                                             Color.fromARGB(
//                                                 255, 246, 169, 0), // Second color
//                                             Color.fromARGB(
//                                                 255, 242, 146, 0), // Third color
//                                           ],
//                                           begin: Alignment.topLeft,
//                                           end: Alignment.bottomRight,
//                                         ).createShader(Rect.fromLTWH(
//                                             0.0, 0.0, bounds.width, bounds.height)),
//                                         blendMode: BlendMode.srcIn,
//                                         child: FittedBox(
//                                           child: Text_Widget(
//                                             text: approvalPendingCount.toString(),
//                                             fontSize: font24,
//                                             fontweight: FontWeight.w800,
//                                           ),
//                                         ),
//                                       ),
//                                       Container(
//                                         width: width,
//                                         height: 0.5,
//                                         decoration: BoxDecoration(
//                                           gradient: LinearGradient(
//                                             colors: [
//                                               Colors.white,
//                                               Colors.grey[300]!,
//                                               Colors.white
//                                             ],
//                                             stops: [
//                                               0.0,
//                                               0.5,
//                                               1.0
//                                             ], // Color stops for equal distribution
//                                             begin: Alignment
//                                                 .topLeft, // Gradient starts here
//                                             end: Alignment
//                                                 .bottomRight, // Gradient ends here
//                                           ),
//                                         ),
//                                       ),
//                                       ShaderMask(
//                                         shaderCallback: (bounds) => LinearGradient(
//                                           colors: [
//                                             Color.fromARGB(
//                                                 255, 248, 186, 0), // First color
//                                             Color.fromARGB(
//                                                 255, 246, 169, 0), // Second color
//                                             Color.fromARGB(
//                                                 255, 242, 146, 0), // Third color
//                                             // Light green
//                                           ],
//                                           begin: Alignment.topLeft,
//                                           end: Alignment.bottomRight,
//                                         ).createShader(Rect.fromLTWH(
//                                             0.0, 0.0, bounds.width, bounds.height)),
//                                         blendMode: BlendMode.srcIn,
//                                         child: FittedBox(
//                                           child: Text_Widget(
//                                             text: "Approval Pending",
//                                             fontSize: font10,
//                                             fontweight: FontWeight.w500,
//                                           ),
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                   SizedBox(
//                     height: 15,
//                   ),
//                   TextField(
//                     textAlign: TextAlign.left,
//                     decoration: InputDecoration(
//                       contentPadding:
//                           const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
//                       border: const OutlineInputBorder(
//                         borderRadius: BorderRadius.all(Radius.circular(8)),
//                         borderSide: BorderSide(width: 0.5, color: greyEBEB),
//                       ),
//                       focusedBorder: const OutlineInputBorder(
//                         borderRadius: BorderRadius.all(Radius.circular(8)),
//                         borderSide:
//                             BorderSide(width: 0.5, color: greyEBEB), // grey5454
//                       ),
//                       enabledBorder: const OutlineInputBorder(
//                         borderRadius: BorderRadius.all(Radius.circular(8)),
//                         borderSide:
//                             BorderSide(width: 0.5, color: greyEBEB), // grey5454
//                       ),
//                       hintText: "Select Routes",
//                       prefixIcon: Icon(
//                         Icons.search_rounded,
//                         color: grey9B9B,
//                       ),
//                       hintStyle: TextStyle(
//                         color: grey9B9B,
//                         fontSize: 14,
//                         fontFamily: 'Poppins',
//                         fontWeight: wt500,
//                         height: 0,
//                       ),
//                     ),
//                     style: TextStyle(fontWeight: wt400, fontSize: 14),
//                   ),
//                   sizedBoxHT10,
//
//                   ListView.builder(
//                     shrinkWrap: true,
//                     itemCount: value.storeManagerAprovePendingList.length,
//                     physics: const NeverScrollableScrollPhysics(),
//                     itemBuilder: (context, index) {
//                       final item = value.storeManagerAprovePendingList[index];
//                       final String status = item.transferStatus ?? "";
//
//                       return Padding(
//                         padding: EdgeInsets.only(bottom: 10),
//                         child: InkWell(
//                           onTap: () {
//
//                             value.getStoreManagerApprovalPending();
//                             value.setSelectedRouteee(item);
//
//                             if (status == "Closed") {
//                               provider.showDailyClosingPage();
//                             } else {
//                               provider.showRouteBottleStoreWebScreen();
//                             }
//                           },
//                           child: Container(
//                             margin: EdgeInsets.only(bottom: 5, left: 2, right: 2),
//                             height: 48,
//                             padding: const EdgeInsets.symmetric(horizontal: 16),
//                             decoration: BoxDecoration(
//                               color: whiteFFFF,
//                               boxShadow: [
//                                 BoxShadow(
//                                   color: Color(0x0F000000),
//                                   offset: Offset(0, 1),
//                                   blurRadius: 16,
//                                   spreadRadius: 0,
//                                 ),
//                               ],
//                               borderRadius: BorderRadius.circular(12),
//                             ),
//                             child: Row(
//                               children: [
//                                 CircleAvatar(
//                                   radius: 14,
//                                   backgroundColor: const Color(0x26008ED0),
//                                   child: Image.asset(
//                                     "assets/icons/route-03New.png",
//                                     scale: 4,
//                                     color: black0000,
//                                   ),
//                                 ),
//                                 SizedBox(width: 8),
//                                 Text_Widget(
//                                   text: item.routeNumber.toString(),
//                                   fontSize: font14,
//                                   fontweight: FontWeight.w500,
//                                 ),
//                                 Spacer(),
//                                 Text_Widget(
//                                   text: item.transferStatus.toString(),
//                                   fontSize: font12,
//                                   fontweight: FontWeight.w600,
//                                   color: item.transferStatus == "Closed"
//                                       ? Color(0xFF00B315)
//                                       : Color(0xFFFF9500),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//                       );
//                     },
//                   ),
//
//                 ],
//               ),
//             ),
//           ),
//         );
//       }
//     );
//   }
// }


class RouteStoreweb extends StatelessWidget {
  RouteStoreweb({super.key});

  @override
  Widget build(BuildContext context) {
    final provider =
    Provider.of<DashboardScreenProviderForStoreManager>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: whiteFFFF,
        body: Container(
          padding: EdgeInsets.symmetric(horizontal: width / 80, vertical: width / 80),
          height: height,
          decoration: BoxDecoration(
            color: whiteFFFF,
            border: Border.all(color: greyEBEB),
          ),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
                child: Container(
                  color: Colors.white,
                  width: double.infinity,
                  child: Consumer<StoreManagerWebProvider>(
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
                        unselectedLabelStyle: TextStyle(fontSize: font18, fontWeight: wt500),
                        dividerColor: Colors.transparent,
                        isScrollable: false,
                        tabs: const [
                          Tab(text: 'Route'),
                          Tab(text: 'Sales Executive'),
                        ],
                      );
                    },
                  ),
                ),
              ),
              // TabBarView for content (Use Expanded instead of Flexible)
              Expanded(
                child: TabBarView(
                  children: [
                    RouteListManager(),
                    ExecutiveListManager(),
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



// RouteList..................

class RouteListManager extends StatelessWidget {
  const RouteListManager({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final TextEditingController searchController = TextEditingController();
    final ValueNotifier<List<StockTransferClass>> filteredListNotifier =
    ValueNotifier<List<StockTransferClass>>([]);

    return Consumer<DashboardScreenProviderForStoreManager>(
      builder: (context2,value2,child) {
        return Consumer<StoreManagerWebProvider>(
          builder: (context, value3, child) {
            if (filteredListNotifier.value.isEmpty) {
              filteredListNotifier.value =
                  value3.storeManagerAprovePendingListRoute;
            }
            int closedCount = 0;
        int pendingCount = 0;
        int approvalPendingCount = 0;
        for (var item in value3.storeManagerAprovePendingListRoute) {
          if (item.transferStatus == "Closed") {
            closedCount++;
          } else if (item.transferStatus == "Pending") {
            pendingCount++;
          } else if (item.transferStatus == "Approval Pending") {
            approvalPendingCount++;
          }
        }
            return Column(
              children: [
                sizedBoxHT10,
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Container(
                    padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      gradient: LinearGradient(
                        colors: [
                          Color.fromRGBO(44, 63, 157, 1), // First color
                          Color.fromRGBO(0, 127, 230, 1), // Second color
                        ],
                        begin: Alignment.topLeft, // Gradient starting point
                        end: Alignment.bottomRight, // Gradient ending point
                      ),
                    ),
                    child: Column(
                      children: [
                        FittedBox(
                          child: Text_Widget(
                            text: "Store Status",
                            fontSize: 20,
                            fontweight: wt500,
                            color: whiteFFFF,
                          ),
                        ),
                        Container(
                          width: double.infinity,
                          height: 0.5,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Color.fromRGBO(255, 255, 255, 0), // Pure white
                                Color.fromRGBO(
                                    245, 245, 245, 1), // Slightly off-white
                                Color.fromRGBO(
                                    235, 235, 235, 0), // Light grayish-white
                              ],
                              stops: [
                                0.0,
                                0.5,
                                1.0
                              ], // Color stops for equal distribution
                              begin: Alignment.topLeft, // Gradient starts here
                              end: Alignment.bottomRight, // Gradient ends here
                            ),
                          ),
                        ),
                        sizedBoxHT10,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Expanded(
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                    vertical: 8, horizontal: 18),
                                decoration: BoxDecoration(
                                    color: whiteFFFF,
                                    borderRadius: BorderRadius.circular(12)),
                                child: Column(
                                  children: [
                                    ShaderMask(
                                      shaderCallback: (bounds) => LinearGradient(
                                        colors: [
                                          Color.fromARGB(
                                              255, 5, 150, 253), // First color
                                          Color.fromARGB(
                                              255, 0, 127, 230), // Second color
                                          Color.fromARGB(
                                              255, 0, 117, 225) // Light green
                                        ],
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                      ).createShader(Rect.fromLTWH(
                                          0.0, 0.0, bounds.width, bounds.height)),
                                      blendMode: BlendMode.srcIn,
                                      child: FittedBox(
                                        child: Text_Widget(
                                          text: "${value3.storeManagerAprovePendingListRoute.length} ",
                                          fontSize: font24,
                                          fontweight: FontWeight.w800,
                                        ),
                                      ),
                                    ),
                                    Container(
                                      width: double.infinity,
                                      height: 0.5,
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                            Colors.white, Colors.grey[300]!,
                                            Colors.white // Light grayish-white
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
                                    ShaderMask(
                                      shaderCallback: (bounds) => LinearGradient(
                                        colors: [
                                          Color.fromARGB(
                                              255, 5, 150, 253), // First color
                                          Color.fromARGB(
                                              255, 0, 127, 230), // Second color
                                          Color.fromARGB(
                                              255, 0, 117, 225), // Light green
                                        ],
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                      ).createShader(Rect.fromLTWH(
                                          0.0, 0.0, bounds.width, bounds.height)),
                                      blendMode: BlendMode.srcIn,
                                      child: FittedBox(
                                        child: Text_Widget(
                                          text: "Total Routes",
                                          fontSize: font10,
                                          fontweight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            sizedBoxWT5,
                            Expanded(
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                    vertical: 8, horizontal: 18),
                                decoration: BoxDecoration(
                                    color: whiteFFFF,
                                    borderRadius: BorderRadius.circular(12)),
                                child: Column(
                                  children: [
                                    ShaderMask(
                                      shaderCallback: (bounds) => LinearGradient(
                                        colors: [
                                          Color.fromARGB(
                                              255, 0, 207, 117), // First color
                                          Color.fromARGB(
                                              255, 0, 188, 94), // Second color
                                          Color.fromARGB(
                                              255, 0, 158, 45), // Light green

                                        ],
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                      ).createShader(Rect.fromLTWH(
                                          0.0, 0.0, bounds.width, bounds.height)),
                                      blendMode: BlendMode.srcIn,
                                      child: Text_Widget(
                                        text: closedCount.toString(),
                                        fontSize: font24,
                                        fontweight: FontWeight.w800,
                                      ),
                                    ),
                                    Container(
                                      width: double.infinity,
                                      height: 0.5,
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                            Colors.white, Colors.grey[300]!,
                                            Colors.white // Light grayish-white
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
                                    ShaderMask(
                                      shaderCallback: (bounds) => LinearGradient(
                                        colors: [
                                          Color.fromARGB(
                                              255, 0, 207, 117), // First color
                                          Color.fromARGB(
                                              255, 0, 188, 94), // Second color
                                          Color.fromARGB(
                                              255, 0, 158, 45), // Light green
                                        ],
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                      ).createShader(Rect.fromLTWH(
                                          0.0, 0.0, bounds.width, bounds.height)),
                                      blendMode: BlendMode.srcIn,
                                      child: FittedBox(
                                        child: Text_Widget(
                                          text: "Closed",
                                          fontSize: font10,
                                          fontweight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            sizedBoxWT5,
                            Expanded(
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                    vertical: 8, horizontal: 4),
                                decoration: BoxDecoration(
                                    color: whiteFFFF,
                                    borderRadius: BorderRadius.circular(12)),
                                child: Column(
                                  children: [
                                    ShaderMask(
                                      shaderCallback: (bounds) => LinearGradient(
                                        colors: [
                                          Color.fromARGB(255, 255, 0, 0), // Red color
                                          Color.fromARGB(255, 220, 0, 0), // Darker Red
                                          Color.fromARGB(255, 200, 0, 0), // Even Darker Red
                                        ],
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                      ).createShader(Rect.fromLTWH(0.0, 0.0, bounds.width, bounds.height)),
                                      blendMode: BlendMode.srcIn,
                                      child: FittedBox(
                                        child: Text_Widget(
                                          text: pendingCount.toString(), // Pending count
                                          fontSize: font24,
                                          fontweight: FontWeight.w800,
                                        ),
                                      ),
                                    ),

                                    Container(
                                      width: double.infinity,
                                      height: 0.5,
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                            Colors.white,
                                            Colors.grey[300]!,
                                            Colors.white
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
                                    ShaderMask(
                                      shaderCallback: (bounds) => LinearGradient(
                                        colors: [
                                          Color.fromARGB(255, 255, 0, 0), // Red color
                                          Color.fromARGB(255, 220, 0, 0), // Darker Red
                                          Color.fromARGB(255, 200, 0, 0), // Even Darker Red
                                        ],
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                      ).createShader(Rect.fromLTWH(0.0, 0.0, bounds.width, bounds.height)),
                                      blendMode: BlendMode.srcIn,
                                      child: FittedBox(
                                        child: Text_Widget(
                                          text: "Pending",
                                          fontSize: font10,
                                          fontweight: FontWeight.w500,
                                        ),
                                      ),
                                    ),

                                  ],
                                ),
                              ),
                            ),
                            sizedBoxWT5,
                            Expanded(
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                    vertical: 8, horizontal: 4),
                                decoration: BoxDecoration(
                                    color: whiteFFFF,
                                    borderRadius: BorderRadius.circular(12)),
                                child: Column(
                                  children: [
                                    ShaderMask(
                                      shaderCallback: (bounds) => LinearGradient(
                                        colors: [
                                          Color.fromARGB(
                                              255, 248, 186, 0), // First color
                                          Color.fromARGB(
                                              255, 246, 169, 0), // Second color
                                          Color.fromARGB(
                                              255, 242, 146, 0), // Third color
                                        ],
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                      ).createShader(Rect.fromLTWH(
                                          0.0, 0.0, bounds.width, bounds.height)),
                                      blendMode: BlendMode.srcIn,
                                      child: FittedBox(
                                        child: Text_Widget(
                                          text: approvalPendingCount.toString(),
                                          fontSize: font24,
                                          fontweight: FontWeight.w800,
                                        ),
                                      ),
                                    ),
                                    Container(
                                      width: double.infinity,
                                      height: 0.5,
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                            Colors.white,
                                            Colors.grey[300]!,
                                            Colors.white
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
                                    ShaderMask(
                                      shaderCallback: (bounds) => LinearGradient(
                                        colors: [
                                          Color.fromARGB(
                                              255, 248, 186, 0), // First color
                                          Color.fromARGB(
                                              255, 246, 169, 0), // Second color
                                          Color.fromARGB(
                                              255, 242, 146, 0), // Third color
                                          // Light green
                                        ],
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                      ).createShader(Rect.fromLTWH(
                                          0.0, 0.0, bounds.width, bounds.height)),
                                      blendMode: BlendMode.srcIn,
                                      child: FittedBox(
                                        child: Text_Widget(
                                          text: "Approval Pending",
                                          fontSize: font10,
                                          fontweight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                sizedBoxHT10,

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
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
                                // filteredRoutesNotifier.value =
                                //     currentStaffDetails?.staffRoute ?? [];
                              },
                            )
                                : SizedBox();
                          },
                        ),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(vertical: 12),
                      ),
                      onChanged: (query) {
                        if (query.isEmpty) {
                          filteredListNotifier.value = value3.storeManagerAprovePendingListRoute;
                        } else {
                          filteredListNotifier.value = value3.storeManagerAprovePendingListRoute
                              .where((item) =>

                              item.routeNumber?.toLowerCase().contains(query.toLowerCase()) == true)
                              .toList();
                        }
                      },
                    ),
                  ),
                ),
                sizedBoxHT10,
                value3.storeManagerAprovePendingListRoute.isEmpty?Text('No Routes'):
                ValueListenableBuilder<List<StockTransferClass>>(
                    valueListenable: filteredListNotifier,
                    builder: (context, filteredList, child) {
                      return ListView.builder(
                        shrinkWrap: true,
                        itemCount: filteredList.length,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        final item = value3.storeManagerAprovePendingListRoute[index];
                        final String status = item.transferStatus ?? "";

                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: InkWell(
                            onTap: () {
                              value3.setSelectedRouteee(item);

                              if (status == "Closed") {
                                value2.showDailyClosingPage();
                              } else {
                                value2.showRouteBottleStoreWebScreen();
                              }
                            },
                            child: Container(
                              margin: const EdgeInsets.only(bottom: 5, left: 2, right: 2),
                              height: 48,
                              padding: const EdgeInsets.symmetric(horizontal: 16),
                              decoration: BoxDecoration(
                                color: whiteFFFF,
                                boxShadow: const [
                                  BoxShadow(
                                    color: Color(0x0F000000),
                                    offset: Offset(0, 1),
                                    blurRadius: 16,
                                    spreadRadius: 0,
                                  ),
                                ],
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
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
                                  const SizedBox(width: 8),
                                  Text_Widget(
                                    text: item.routeNumber.toString(),
                                    fontSize: font14,
                                    fontweight: FontWeight.w500,
                                  ),
                                  const Spacer(),
                                  Text_Widget(
                                    text: item.transferStatus.toString(),
                                    fontSize: font12,
                                    fontweight: FontWeight.w600,
                                    color: item.transferStatus == "Closed"
                                        ? const Color(0xFF00B315)
                                        : const Color(0xFFFF9500),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  }
                ),
              ],
            );
          },
        );
      }
    );
  }
}





// Executive list .....
class ExecutiveListManager extends StatelessWidget {
  const ExecutiveListManager({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final TextEditingController searchController = TextEditingController();
    final ValueNotifier<List<StockTransferClass>> filteredListNotifier = ValueNotifier<List<StockTransferClass>>([]);
    return Consumer<DashboardScreenProviderForStoreManager>(
        builder: (context2,value2,child) {
          return Consumer<StoreManagerWebProvider>(
            builder: (context, value3, child) {
              if (filteredListNotifier.value.isEmpty) {
                filteredListNotifier.value = value3.storeManagerAprovePendingListExecutive;
              }
              int closedCount = 0;
              int pendingCount = 0;
              int approvalPendingCount = 0;
              for (var item in value3.storeManagerAprovePendingListExecutive) {
                if (item.transferStatus == "Closed") {
                  closedCount++;
                } else if (item.transferStatus == "Pending") {
                  pendingCount++;
                } else if (item.transferStatus == "Approval Pending") {
                  approvalPendingCount++;
                }
              }
              return Column(
                children: [
                  sizedBoxHT10,
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Container(
                      padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        gradient: LinearGradient(
                          colors: [
                            Color.fromRGBO(44, 63, 157, 1), // First color
                            Color.fromRGBO(0, 127, 230, 1), // Second color
                          ],
                          begin: Alignment.topLeft, // Gradient starting point
                          end: Alignment.bottomRight, // Gradient ending point
                        ),
                      ),
                      child: Column(
                        children: [
                          FittedBox(
                            child: Text_Widget(
                              text: "Store Status",
                              fontSize: 20,
                              fontweight: wt500,
                              color: whiteFFFF,
                            ),
                          ),
                          Container(
                            width: double.infinity,
                            height: 0.5,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  Color.fromRGBO(255, 255, 255, 0), // Pure white
                                  Color.fromRGBO(
                                      245, 245, 245, 1), // Slightly off-white
                                  Color.fromRGBO(
                                      235, 235, 235, 0), // Light grayish-white
                                ],
                                stops: [
                                  0.0,
                                  0.5,
                                  1.0
                                ], // Color stops for equal distribution
                                begin: Alignment.topLeft, // Gradient starts here
                                end: Alignment.bottomRight, // Gradient ends here
                              ),
                            ),
                          ),
                          sizedBoxHT10,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Expanded(
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                      vertical: 8, horizontal: 18),
                                  decoration: BoxDecoration(
                                      color: whiteFFFF,
                                      borderRadius: BorderRadius.circular(12)),
                                  child: Column(
                                    children: [
                                      ShaderMask(
                                        shaderCallback: (bounds) => LinearGradient(
                                          colors: [
                                            Color.fromARGB(
                                                255, 5, 150, 253), // First color
                                            Color.fromARGB(
                                                255, 0, 127, 230), // Second color
                                            Color.fromARGB(
                                                255, 0, 117, 225) // Light green
                                          ],
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight,
                                        ).createShader(Rect.fromLTWH(
                                            0.0, 0.0, bounds.width, bounds.height)),
                                        blendMode: BlendMode.srcIn,
                                        child: FittedBox(
                                          child: Text_Widget(
                                            text: "${value3.storeManagerAprovePendingListExecutive.length} ",
                                            fontSize: font24,
                                            fontweight: FontWeight.w800,
                                          ),
                                        ),
                                      ),
                                      Container(
                                        width: double.infinity,
                                        height: 0.5,
                                        decoration: BoxDecoration(
                                          gradient: LinearGradient(
                                            colors: [
                                              Colors.white, Colors.grey[300]!,
                                              Colors.white // Light grayish-white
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
                                      ShaderMask(
                                        shaderCallback: (bounds) => LinearGradient(
                                          colors: [
                                            Color.fromARGB(
                                                255, 5, 150, 253), // First color
                                            Color.fromARGB(
                                                255, 0, 127, 230), // Second color
                                            Color.fromARGB(
                                                255, 0, 117, 225), // Light green
                                          ],
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight,
                                        ).createShader(Rect.fromLTWH(
                                            0.0, 0.0, bounds.width, bounds.height)),
                                        blendMode: BlendMode.srcIn,
                                        child: FittedBox(
                                          child: Text_Widget(
                                            text: "Total Routes",
                                            fontSize: font10,
                                            fontweight: FontWeight.w500,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              sizedBoxWT5,
                              Expanded(
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                      vertical: 8, horizontal: 18),
                                  decoration: BoxDecoration(
                                      color: whiteFFFF,
                                      borderRadius: BorderRadius.circular(12)),
                                  child: Column(
                                    children: [
                                      ShaderMask(
                                        shaderCallback: (bounds) => LinearGradient(
                                          colors: [
                                            Color.fromARGB(
                                                255, 0, 207, 117), // First color
                                            Color.fromARGB(
                                                255, 0, 188, 94), // Second color
                                            Color.fromARGB(
                                                255, 0, 158, 45), // Light green

                                          ],
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight,
                                        ).createShader(Rect.fromLTWH(
                                            0.0, 0.0, bounds.width, bounds.height)),
                                        blendMode: BlendMode.srcIn,
                                        child: Text_Widget(
                                          text: closedCount.toString(),
                                          fontSize: font24,
                                          fontweight: FontWeight.w800,
                                        ),
                                      ),
                                      Container(
                                        width: double.infinity,
                                        height: 0.5,
                                        decoration: BoxDecoration(
                                          gradient: LinearGradient(
                                            colors: [
                                              Colors.white, Colors.grey[300]!,
                                              Colors.white // Light grayish-white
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
                                      ShaderMask(
                                        shaderCallback: (bounds) => LinearGradient(
                                          colors: [
                                            Color.fromARGB(
                                                255, 0, 207, 117), // First color
                                            Color.fromARGB(
                                                255, 0, 188, 94), // Second color
                                            Color.fromARGB(
                                                255, 0, 158, 45), // Light green
                                          ],
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight,
                                        ).createShader(Rect.fromLTWH(
                                            0.0, 0.0, bounds.width, bounds.height)),
                                        blendMode: BlendMode.srcIn,
                                        child: FittedBox(
                                          child: Text_Widget(
                                            text: "Closed",
                                            fontSize: font10,
                                            fontweight: FontWeight.w500,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              sizedBoxWT5,
                              Expanded(
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                      vertical: 8, horizontal: 4),
                                  decoration: BoxDecoration(
                                      color: whiteFFFF,
                                      borderRadius: BorderRadius.circular(12)),
                                  child: Column(
                                    children: [
                                      ShaderMask(
                                        shaderCallback: (bounds) => LinearGradient(
                                          colors: [
                                            Color.fromARGB(255, 255, 0, 0), // Red color
                                            Color.fromARGB(255, 220, 0, 0), // Darker Red
                                            Color.fromARGB(255, 200, 0, 0), // Even Darker Red
                                          ],
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight,
                                        ).createShader(Rect.fromLTWH(0.0, 0.0, bounds.width, bounds.height)),
                                        blendMode: BlendMode.srcIn,
                                        child: FittedBox(
                                          child: Text_Widget(
                                            text: pendingCount.toString(), // Pending count
                                            fontSize: font24,
                                            fontweight: FontWeight.w800,
                                          ),
                                        ),
                                      ),

                                      Container(
                                        width: double.infinity,
                                        height: 0.5,
                                        decoration: BoxDecoration(
                                          gradient: LinearGradient(
                                            colors: [
                                              Colors.white,
                                              Colors.grey[300]!,
                                              Colors.white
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
                                      ShaderMask(
                                        shaderCallback: (bounds) => LinearGradient(
                                          colors: [
                                            Color.fromARGB(255, 255, 0, 0), // Red color
                                            Color.fromARGB(255, 220, 0, 0), // Darker Red
                                            Color.fromARGB(255, 200, 0, 0), // Even Darker Red
                                          ],
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight,
                                        ).createShader(Rect.fromLTWH(0.0, 0.0, bounds.width, bounds.height)),
                                        blendMode: BlendMode.srcIn,
                                        child: FittedBox(
                                          child: Text_Widget(
                                            text: "Pending",
                                            fontSize: font10,
                                            fontweight: FontWeight.w500,
                                          ),
                                        ),
                                      ),

                                    ],
                                  ),
                                ),
                              ),
                              sizedBoxWT5,
                              Expanded(
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                      vertical: 8, horizontal: 4),
                                  decoration: BoxDecoration(
                                      color: whiteFFFF,
                                      borderRadius: BorderRadius.circular(12)),
                                  child: Column(
                                    children: [
                                      ShaderMask(
                                        shaderCallback: (bounds) => LinearGradient(
                                          colors: [
                                            Color.fromARGB(
                                                255, 248, 186, 0), // First color
                                            Color.fromARGB(
                                                255, 246, 169, 0), // Second color
                                            Color.fromARGB(
                                                255, 242, 146, 0), // Third color
                                          ],
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight,
                                        ).createShader(Rect.fromLTWH(
                                            0.0, 0.0, bounds.width, bounds.height)),
                                        blendMode: BlendMode.srcIn,
                                        child: FittedBox(
                                          child: Text_Widget(
                                            text: approvalPendingCount.toString(),
                                            fontSize: font24,
                                            fontweight: FontWeight.w800,
                                          ),
                                        ),
                                      ),
                                      Container(
                                        width: double.infinity,
                                        height: 0.5,
                                        decoration: BoxDecoration(
                                          gradient: LinearGradient(
                                            colors: [
                                              Colors.white,
                                              Colors.grey[300]!,
                                              Colors.white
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
                                      ShaderMask(
                                        shaderCallback: (bounds) => LinearGradient(
                                          colors: [
                                            Color.fromARGB(
                                                255, 248, 186, 0), // First color
                                            Color.fromARGB(
                                                255, 246, 169, 0), // Second color
                                            Color.fromARGB(
                                                255, 242, 146, 0), // Third color
                                            // Light green
                                          ],
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight,
                                        ).createShader(Rect.fromLTWH(
                                            0.0, 0.0, bounds.width, bounds.height)),
                                        blendMode: BlendMode.srcIn,
                                        child: FittedBox(
                                          child: Text_Widget(
                                            text: "Approval Pending",
                                            fontSize: font10,
                                            fontweight: FontWeight.w500,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  sizedBoxHT10,

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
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
                          hintText: "Search Executive",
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
                                  // Update with proper type casting
                                  filteredListNotifier.value = List<StockTransferClass>.from(
                                      value3.storeManagerAprovePendingListExecutive
                                  );
                                },
                              )
                                  : SizedBox();
                            },
                          ),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(vertical: 12),
                        ),
                       onChanged: (query) {
                         if (query.isEmpty) {
                           filteredListNotifier.value = value3.storeManagerAprovePendingListExecutive;
                         } else {
                           filteredListNotifier.value = value3.storeManagerAprovePendingListExecutive
                               .where((item) =>
                           item.executiveName?.toLowerCase().contains(query.toLowerCase()) == true ||
                               item.routeNumber?.toLowerCase().contains(query.toLowerCase()) == true)
                               .toList();
                         }
                       },
                      ),
                    ),
                  ),
                  sizedBoxHT10,
                  value3.storeManagerAprovePendingListExecutive.isEmpty?Text("No Executive"):
                  ValueListenableBuilder<List<StockTransferClass>>(
                      valueListenable: filteredListNotifier,
                      builder: (context, filteredList, child) {
                      return ListView.builder(
                        shrinkWrap: true,
                        itemCount: filteredList.length,
                        physics: const NeverScrollableScrollPhysics(),
                        itemBuilder: (context, index) {
                          final item = value3.storeManagerAprovePendingListExecutive[index];
                          final String status = item.transferStatus ?? "";
                          print("Building item at index $index: ${item.executiveName}");

                          return Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: InkWell(
                              onTap: () {
                                // value3.getStoreManagerApprovalPendingExecutive();
                                value3.setSelectedExecutiveName(item);

                                if (status == "Closed") {
                                  value2.showDailyClosingPage();
                                } else {
                                  value2.showRouteBottleStoreWebScreen(executive: true);
                                }
                              },
                              child: Container(
                                margin: const EdgeInsets.only(bottom: 5, left: 2, right: 2),
                                height: 48,
                                padding: const EdgeInsets.symmetric(horizontal: 16),
                                decoration: BoxDecoration(
                                  color: whiteFFFF,
                                  boxShadow: const [
                                    BoxShadow(
                                      color: Color(0x0F000000),
                                      offset: Offset(0, 1),
                                      blurRadius: 16,
                                      spreadRadius: 0,
                                    ),
                                  ],
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Row(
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
                                    const SizedBox(width: 8),
                                    Text_Widget(
                                      text: item.executiveName?? "noName",
                                      fontSize: font14,
                                      fontweight: FontWeight.w500,
                                    ),
                                    const Spacer(),
                                    Text_Widget(
                                      text: item.transferStatus.toString(),
                                      fontSize: font12,
                                      fontweight: FontWeight.w600,
                                      color: item.transferStatus == "Closed"
                                          ? const Color(0xFF00B315)
                                          : const Color(0xFFFF9500),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      );
                    }
                  ),
                ],
              );
            },
          );
        }
    );
  }
}
