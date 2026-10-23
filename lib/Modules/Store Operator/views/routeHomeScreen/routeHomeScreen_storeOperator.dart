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
import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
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
import '../../Provider/authProviderForStoreOperator.dart';
import '../../Widgets/dailyFinalClosingScreen.dart';
import '../../closedScreenSalesExecutive.dart';
import '../../modals/staffDetails.dart';
import '../../native_date_monitor.dart';
import '../../pendingScreenSalesExecutive.dart';

class routeHomeScreen_storeOperator extends StatefulWidget {
  String addedById;
  String addedByPhone;
  String addedByName;
  String regionId;
  String? region;
  routeHomeScreen_storeOperator(
      {super.key,
        required this.addedById,
        required this.addedByName,
        required this.addedByPhone,required this.regionId,this.region});

  @override
  State<routeHomeScreen_storeOperator> createState() => _routeHomeScreen_storeOperatorState();
}

class _routeHomeScreen_storeOperatorState extends State<routeHomeScreen_storeOperator>
    with SingleTickerProviderStateMixin {
  bool _isAppInitiatedChange = false;
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);

    // Add listener to keep provider in sync when user manually taps a tab
    _tabController.addListener(() {
      if (!_tabController.indexIsChanging && mounted) {
        Provider.of<StoreOperator_provider>(context, listen: false)
            .updateTabIndex(_tabController.index);
      }
    });

    // After the first frame, jump to the tab index stored in the provider
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        final storePro = Provider.of<StoreOperator_provider>(context, listen: false);
        _tabController.animateTo(storePro.selectedTabIndex, duration: Duration.zero);
      }
    });

    _startDateMonitoring();
  }
  void _startDateMonitoring() {
    NativeDateMonitor.startMonitoring(
      onDateChanged: (type, oldDate, newDate) {
        if (!_isAppInitiatedChange) {
          _showDateChangeWarning(type, oldDate, newDate);
        } else {
          print('Date changed by app - no warning needed');
          _isAppInitiatedChange = false; // Reset flag
        }
      },
    );
  }
  Widget buildWorkingDatePicker(AuthProviderForStoreOperator driver) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(Icons.calendar_today, color: Colors.blue, size: 22),
          SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Working Date',
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.grey.shade600,
                ),
              ),
              SizedBox(height: 2),
              Text(
                DateFormat('dd-MM-yyyy').format(
                    driver.selectedDate ?? DateTime.now()
                ),
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue.shade700,
                ),
              ),
            ],
          ),
          Spacer(),
          InkWell(
            onTap: () async {
              print("fffffffffffffffffffffff");
              DateTime? pickedDate = await showDatePicker(
                context: context,
                initialDate: driver.selectedDate ?? DateTime.now(),
                firstDate: DateTime(2020),
                lastDate: DateTime.now(),
                builder: (context, child) {
                  return Theme(
                    data: Theme.of(context).copyWith(
                      colorScheme: ColorScheme.light(
                        primary: Colors.blue,
                      ),
                    ),
                    child: child!,
                  );
                },
              );

              if (pickedDate != null) {
                print("clikeddddddddddddddd1");
                _isAppInitiatedChange = true;

                driver.updateSelectedDate(pickedDate);
                print("clikedddddddddddddddcallllllllllllll");
                await _changeSystemDate(pickedDate,driver);
              }
            },
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 8,
              ),
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(6),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Change',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(width: 6),
                  Icon(
                    Icons.edit_calendar,
                    color: Colors.white,
                    size: 18,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
  Future<void> _changeSystemDate(DateTime newDate,AuthProviderForStoreOperator driver) async {
    try {
      print(" Trying to change system date...");
      bool isRooted = await NativeDateMonitor.isDeviceRooted();

      if (!isRooted) {
        _showManualDateChangeDialog(newDate);
        return;
      }
      _isAppInitiatedChange = true;
      driver.updateSelectedDate(newDate);
      bool success = await NativeDateMonitor.setSystemDate(newDate);

      if (success) {
        print('System date changed successfully');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(' Phone date updated to ${DateFormat('dd-MM-yyyy').format(newDate)}'),
            backgroundColor: Colors.green,
            duration: Duration(seconds: 2),
          ),
        );
      } else {
        print('Auto change failed');
        _isAppInitiatedChange = false;
        _showManualDateChangeDialog(newDate);
      }
    } catch (e) {
      print('Error changing system date: $e');
      _isAppInitiatedChange = false;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('⚠️ Error: $e'),
          backgroundColor: Colors.red,
          duration: Duration(seconds: 3),
        ),
      );
    }
  }
  void _showManualDateChangeDialog(DateTime newDate) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: Row(
          children: [
            Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.indigo.shade50,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.info_outline,
                color: Colors.indigo,
                size: 26,
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: Text(
                'Manual Date Change Required',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Please change phone date manually to:',
              style: TextStyle(color: Colors.grey.shade700),
            ),
            SizedBox(height: 14),

            /// Date Card
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                color: Colors.indigo.shade50,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: Colors.indigo.withOpacity(0.08),
                    blurRadius: 8,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Center(
                child: Text(
                  DateFormat('dd-MM-yyyy').format(newDate),
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.indigo.shade800,
                  ),
                ),
              ),
            ),

            SizedBox(height: 18),

            /// Steps Card
            Container(
              padding: EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '📍 Steps:',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text('1. Click "Open Settings" below'),
                  Text('2. Turn OFF "Automatic date & time"'),
                  Text('3. Set date to: ${DateFormat('dd-MM-yyyy').format(newDate)}'),
                  Text('4. Return to app'),
                ],
              ),
            ),
          ],
        ),
        actionsPadding: EdgeInsets.fromLTRB(16, 0, 16, 16),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: TextStyle(color: Colors.grey.shade600),
            ),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(context);
              await NativeDateMonitor.openDateSettings();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.indigo,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            ),
            child: Text('Open Settings',style:TextStyle(color: Colors.white),),
          ),
        ],
      ),
    );
  }
  void _showDateChangeWarning(String type, DateTime oldDate, DateTime newDate) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => WillPopScope(
        onWillPop: () async => false,
        child: AlertDialog(
          backgroundColor: Colors.white,
          title: Row(
            children: [
              Icon(Icons.warning_amber_rounded, color: Colors.red, size: 35),
              SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Date Changed Manually!',
                  style: TextStyle(
                    color: Colors.red.shade900,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.red.shade50,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.red.shade200, width: 2),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '⚠️ System date/time was changed manually from phone settings!',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: Colors.red.shade900,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Change Type: $type',
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
                    ),
                    Divider(height: 15),
                    Row(
                      children: [
                        Icon(Icons.access_time, size: 16, color: Colors.grey.shade700),
                        SizedBox(width: 5),
                        Text('Old: ', style: TextStyle(fontSize: 12)),
                        Expanded(
                          child: Text(
                            DateFormat('dd-MM-yyyy HH:mm:ss').format(oldDate),
                            style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 5),
                    Row(
                      children: [
                        Icon(Icons.access_time, size: 16, color: Colors.red),
                        SizedBox(width: 5),
                        Text('New: ', style: TextStyle(fontSize: 12)),
                        Expanded(
                          child: Text(
                            DateFormat('dd-MM-yyyy HH:mm:ss').format(newDate),
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: Colors.red,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 15),
              Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.orange.shade50,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  '⚠️ Please do NOT change phone date/time manually during duty hours. Use the app date picker instead!',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.orange.shade900,
                  ),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              style: TextButton.styleFrom(
                backgroundColor: Colors.blue,
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              ),
              child: Text(
                'I Understand',
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    NativeDateMonitor.stopMonitoring();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    final value = Provider.of<DbProviderForStoreOperator>(context);
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(200),
        child: Container(
          color: Colors.white,
          width: double.infinity,
          child: TabBar(
            controller: _tabController,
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
          ),
        ),
      ),
      body: Column(
        children: [
          // sizedBoxHT10,
          // Padding(
          //   padding: const EdgeInsets.symmetric(horizontal: 12),
          //   child: Consumer<AuthProviderForStoreOperator>(
          //       builder: (context, driver, child) {
          //         return buildWorkingDatePicker(driver);
          //       }
          //   ),
          // ),

          // Expanded TabBarView
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                RouteListWidget(
                  addedById: widget.addedById,
                  addedByName: widget.addedByName,
                  addedByPhone: widget.addedByPhone,
                  currentStaffDetails: value.currentStaffDetails,
                  regionId: widget.regionId,
                  region: widget.region??'',
                ),
                SalesExecutiveList(
                  addedByName: widget.addedByName,
                  addedById: widget.addedById,
                  addedByPhone: widget.addedByPhone,
                  regionId: widget.regionId,
                  region: widget.region??'',
                ),
              ],
            ),
          ),
        ],
      ),
    );

  }
}


class RouteListWidget extends StatefulWidget {
  final StaffDetailsClass? currentStaffDetails;
  final String addedById;
  final String addedByName;
  final String addedByPhone;
  final String regionId;
  final String region;

  RouteListWidget({
    this.currentStaffDetails,
    super.key,
    required this.addedById,
    required this.addedByName,
    required this.addedByPhone,
    required this.regionId,
    required this.region,
  });

  @override
  _RouteListWidgetState createState() => _RouteListWidgetState();
}


class _RouteListWidgetState extends State<RouteListWidget> {
  final ValueNotifier<List<RouteModel>> filteredRoutesNotifier = ValueNotifier([]);
  List<RouteModel> allRoutes = [];
  bool isLoading = true;
  Map<String, int> statusCounts = {};
  bool isStatusLoading = true;
  Map<String, String> routeStatusMap = {};
  StreamSubscription<QuerySnapshot>? _routeStatusSubscription;
  @override
  void didUpdateWidget(RouteListWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.regionId != widget.regionId ||
        oldWidget.currentStaffDetails != widget.currentStaffDetails) {
      _loadData();
    }
  }
  @override
  void initState() {
    super.initState();
    _loadData();
  }
  @override
  void dispose() {
    _routeStatusSubscription?.cancel();
    filteredRoutesNotifier.dispose();
    super.dispose();
  }

  String selectedStatus = 'All';

  void filterRoutesByStatus(String status) {
    final provider = Provider.of<DbProviderForStoreOperator>(context, listen: false);
    if (status == 'All') {
      filteredRoutesNotifier.value = List.from(allRoutes);
    } else if (status == 'Closed') {
      List<RouteModel> filteredRoutes = allRoutes.where((route) {
        int pCount = provider.routePendingCount[route.routeId] ?? 0;
        int cCount = provider.routeClosedCount[route.routeId] ?? 0;
        return pCount == 0 && cCount > 0;
      }).toList();
      filteredRoutesNotifier.value = List.from(filteredRoutes);
    } else if (status == 'Pending') {
      List<RouteModel> filteredRoutes = allRoutes.where((route) {
        int pCount = provider.routePendingCount[route.routeId] ?? 0;
        return pCount > 0;
      }).toList();
      filteredRoutesNotifier.value = List.from(filteredRoutes);
    }
  }

  Future<void> _loadData() async {
    final provider =
    Provider.of<DbProviderForStoreOperator>(context, listen: false);

    String? userRegion = widget.region;

    print("🟢 DEBUG: _loadData() started at ${DateTime.now()} for region: $userRegion");

    if (userRegion != null) {
      setState(() {
        isLoading = true;
        isStatusLoading = true;
      });

      /// 🔹 STEP 1: GET ROUTES
      final routes = await provider.getRouteNumbersByRegion(userRegion);
      final uniqueRoutes = routes.toSet().toList();

      /// 🔹 STEP 2: FETCH COUNTS
      await provider.fetchDailyClosingCounts(regionId: widget.regionId);

      /// 🔹 STEP 3: UPDATE UI
      if (mounted) {
        setState(() {
          allRoutes = uniqueRoutes;
          filteredRoutesNotifier.value = uniqueRoutes;

          /// 🔥 MAIN COUNTS
          statusCounts = {
            provider.pendingStatus: provider.pendingCount,
            provider.closedStatus: provider.closedCount,
          };

          isLoading = false;
          isStatusLoading = false;
        });
      }
    }
  }

  void _navigateToScreen(BuildContext context, String routeName, String status,String routeId) async {
    final provider = Provider.of<DbProviderForStoreOperator>(context, listen: false);
    final value3 = Provider.of<DriverProvider>(context, listen: false);
    if (routeId.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: Route or Region ID is missing")),
      );
      return;
    }
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Center(child: Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp', scale: 5)
        );
      },
    );

    try {
      if (status == "Pending" || status == '') {
        print('dscascasc');
        await Future.wait([
          provider.fetchRouteStocks(routeId,routeName),
          // provider.getOperatorSpecialOrders(routeName),
          provider.fetchDamageDataForOperator(routeName),
          provider.getExcessShortageData(routeName),
          provider.getDriverAndSalesmanByRoute(routeName),
        ]);
      }
      // else if (status == "Approval Pending" || status == "Closed") {
      //   await provider.getStockTransferForRouteStockFromStocks(routeName, widget.regionId);
      //
      // }
      else if (status == "Closed") {
        await Future.wait([
        provider.fetchAllStockTransferData(routeNumber: routeName),
           provider.fetchDailyFinalClosingCounts(routeNumber: routeName),
           provider.fetchDailyFinalProductsDetails(routeNumber: routeName, regionId: widget.regionId),
        ]);

      }

      Navigator.pop(context);

      if (status == "Pending" || status == '') {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => RoutePendingScreen(
              addedById: widget.addedById,
              addedByName: widget.addedByName,
              addedByPhone: widget.addedByPhone,
              regionId: widget.regionId,
              routeid: routeId,
            ),
            settings: RouteSettings(arguments: routeName),
          ),
        );
      }
      else if (status == "Closed") {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DailyfinalclosingscreenForRoute(  routeName: routeName,
              addedByPhone: widget.addedByPhone,
              addedById: widget.addedById,
              addedByName: widget.addedByName,
              isApprovalPending: true,
              regionId: widget.regionId,
              routeid: routeId,),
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

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Center(child: Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp', scale: 5));
    }

    if (allRoutes.isEmpty) {
      return Center(child: Text("No Routes"));
    }

    return Consumer<StoreOperator_provider>(
      builder: (context, pro, child) {
        // Reset filtered routes when tab changes
        if (pro.selectedTabIndex == 0 && pro.routesearchController.text.isEmpty) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted && filteredRoutesNotifier.value != allRoutes) {
              filteredRoutesNotifier.value = allRoutes;
            }
          });
        }

        return  Consumer<DbProviderForStoreOperator>(
            builder: (context, provider, child) {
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
                      Consumer<DbProviderForStoreOperator>(
                        builder: (context, provider, child) {
                          int closedRoutesCount = 0;
                          int pendingRoutesCount = 0;
                          for (var route in allRoutes) {
                            int pCount = provider.routePendingCount[route.routeId] ?? 0;
                            int cCount = provider.routeClosedCount[route.routeId] ?? 0;
                            if (pCount > 0) {
                              pendingRoutesCount++;
                            } else if (cCount > 0) {
                              closedRoutesCount++;
                            }
                          }
                          return Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              _buildStatusContainer(
                                context,
                                value: allRoutes.length,
                                label: "Total Routes",
                                colors: [
                                  Color.fromARGB(255, 5, 150, 253),
                                  Color.fromARGB(255, 0, 127, 230),
                                ],
                                onTap: () => filterRoutesByStatus("All"),
                                statusType: "All",
                              ),

                              sizedBoxWT5,

                              _buildStatusContainer(
                                context,
                                value: closedRoutesCount,
                                label: "Closed",
                                colors: [
                                  Color.fromARGB(255, 0, 207, 117),
                                  Color.fromARGB(255, 0, 188, 94),
                                ],
                                onTap: () => filterRoutesByStatus(provider.closedStatus),
                                statusType: "Closed",
                              ),

                              sizedBoxWT5,

                              _buildStatusContainer(
                                context,
                                value: pendingRoutesCount,
                                label: "Pending",
                                colors: [
                                  Color.fromARGB(255, 255, 0, 0),
                                  Color.fromARGB(255, 220, 0, 0),
                                ],
                                onTap: () => filterRoutesByStatus(provider.pendingStatus),
                                statusType: "Pending",
                              ),
                            ],
                          );
                        },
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
                        controller: pro.routesearchController,
                        decoration: InputDecoration(
                          hintText: "Search Routes",
                          prefixIcon: Icon(Icons.search),
                          suffixIcon: ValueListenableBuilder<TextEditingValue>(
                            valueListenable: pro.routesearchController,
                            builder: (context, value, child) {
                              return value.text.isNotEmpty
                                  ? IconButton(
                                icon: Icon(Icons.close, color: Colors.grey),
                                onPressed: () {
                                  pro.routesearchController.clear();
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
                              route.routeNo.toLowerCase().contains(searchText.toLowerCase()))
                              .toList();
                        },
                      ),
                    ),
                  ),
                  sizedBoxHT10,
                  ValueListenableBuilder<List<RouteModel>>(
                    valueListenable: filteredRoutesNotifier,
                    builder: (context, filteredRoutes, _) {
                      // print("ValueListenableBuilder: Filtered Routes Count: ${filteredRoutes.length}");
                    return  filteredRoutes.isEmpty
                      ? Center(child: Text("No routes found")):
                       ListView.builder(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: filteredRoutes.length,
                        padding: EdgeInsets.zero,
                        itemBuilder: (context, index) {
                          final provider = Provider.of<DbProviderForStoreOperator>(context, listen: false);
                          final route = filteredRoutes[index];

                          int pendingCount = provider.routePendingCount[route.routeId] ?? 0;
                          int closedCount = provider.routeClosedCount[route.routeId] ?? 0;

                          String status = '';
                          if (pendingCount > 0) {
                            status = provider.pendingStatus;  // "Pending"
                          } else if (closedCount > 0) {
                            status = provider.closedStatus;   // "Closed"
                          }
                          if (status.isEmpty) status = "";

                          Color statusColor = Colors.red;
                          if (status == provider.closedStatus) {
                            statusColor = Colors.green;
                          } else if (status == provider.pendingStatus) {
                            statusColor = Colors.red;
                          }
                          return Padding(
                            padding: EdgeInsets.only(bottom: 10),
                            child: InkWell(
                              onTap: () {
                                print("selected route........."+route.routeNo);
                                _navigateToScreen(context, route.routeNo, status, route.routeId);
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
                                            text: route.routeNo,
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
        );
      },
    );
  }
}



class SalesExecutiveList extends StatefulWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  String regionId;
  String region;

  SalesExecutiveList({
    Key? key,
    required this.addedById,
    required this.addedByPhone,
    required this.addedByName,
    required this.regionId,
    required this.region,
  }) : super(key: key);

  @override
  State<SalesExecutiveList> createState() => _SalesExecutiveListState();
}

class _SalesExecutiveListState extends State<SalesExecutiveList> {
  final ValueNotifier<List<StaffDetailsClass>> filteredExecutivesNotifier = ValueNotifier([]);
  Map<String, String> executiveStatusMap = {};
  List<StaffDetailsClass> allExecutives = [];
  String selectedStatus = 'All';
  Map<String, int> statusCounts = {'Total': 0, 'Closed': 0, 'Pending': 0, 'Approval Pending': 0};
  bool isLoading = true;
  List<StreamSubscription> _subscriptions = [];

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  @override
  void dispose() {
    for (var sub in _subscriptions) {
      sub.cancel();
    }
    super.dispose();
  }

  void filterExecutivesByStatus(String status) {
    final provider = Provider.of<DbProviderForStoreOperator>(context, listen: false);
    if (status == 'All') {
      filteredExecutivesNotifier.value = List.from(allExecutives);
      print('Showing all executives: ${allExecutives.length}');
    } else if (status == 'Closed') {
      List<StaffDetailsClass> filtered = allExecutives.where((executive) {
        int pCount = provider.executivePendingCount[executive.staffId] ?? 0;
        int cCount = provider.executiveClosedCount[executive.staffId] ?? 0;
        return pCount == 0 && cCount > 0;
      }).toList();
      filteredExecutivesNotifier.value = List.from(filtered);
      print('Filtered closed executives count: ${filtered.length}');
    } else if (status == 'Pending') {
      List<StaffDetailsClass> filtered = allExecutives.where((executive) {
        int pCount = provider.executivePendingCount[executive.staffId] ?? 0;
        return pCount > 0;
      }).toList();
      filteredExecutivesNotifier.value = List.from(filtered);
      print('Filtered pending executives count: ${filtered.length}');
    }

    setState(() {
      selectedStatus = status;
    });
  }
  Future<void> _loadData() async {
    final provider = Provider.of<DbProviderForStoreOperator>(context, listen: false);
    String currentRegion = provider.currentStaffDetails?.staffRegion ?? '';
    List<StaffDetailsClass> regionExecutives = provider.regionSalesExecutives[currentRegion] ?? [];
    if (regionExecutives.isNotEmpty) {
      for (var executive in regionExecutives) {
        final sub = provider.dailyClosingStatusChange(executiveId: executive.staffId,).listen((status) {
          if (mounted) {
            setState(() {
              executiveStatusMap[executive.staffId] = status;
              statusCounts = _getFilteredStatusCounts(filteredExecutivesNotifier.value);
            });
          }
        });
        _subscriptions.add(sub);
      }
      setState(() {
        allExecutives = regionExecutives;
        filteredExecutivesNotifier.value = regionExecutives;
        statusCounts = _getFilteredStatusCounts(filteredExecutivesNotifier.value);
        isLoading = false;
      });
    } else {
      setState(() {
        isLoading = false;
      });
    }
  }
  Map<String, int> _getFilteredStatusCounts(List<StaffDetailsClass> executives) {
    final provider = Provider.of<DbProviderForStoreOperator>(context, listen: false);
    Map<String, int> counts = {
      'Total': allExecutives.length,
      provider.closedStatus: 0,
      provider.pendingStatus: 0,
    };

    for (var executive in allExecutives) {
      String status = executiveStatusMap[executive.staffId] ?? "";

      if (status == provider.closedStatus) {
        counts[provider.closedStatus] = (counts[provider.closedStatus] ?? 0) + 1;
      } else if (status == provider.pendingStatus) {
        counts[provider.pendingStatus] = (counts[provider.pendingStatus] ?? 0) + 1;
      }
    }

    return counts;
  }

  void _navigateToScreen(BuildContext context, String status, String executiveName,String staffId,String staffRegion) async {
    final provider = Provider.of<DbProviderForStoreOperator>(context, listen: false);

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Center(child: Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp', scale: 5));
      },
    );

    try {
      if (status == "Pending" || status == "") {
        await Future.wait([
          provider.fetchDamageDataForOperatorExe(staffId),
          provider.getExcessShortageDataExe(staffId),
          provider.fetchExecutiveStocks(staffRegion,staffId),
          provider.checkApprovedByStatus(staffId, isExecutive: true),
          // provider.getDriverAndSalesmanByExecutiveName(executiveName),
        ]);
        Navigator.pop(context);
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => pendingScreenSaleseExecutive(
              addedByPhone: widget.addedByPhone,
              addedById: widget.addedById,
              addedByName: widget.addedByName,
              exeId: staffId,
              exename: executiveName,
              regionId: widget.regionId,
            ),
            settings: RouteSettings(arguments: executiveName),
          ),
        );
      } else if (status == "Closed") {
        provider.fetchAllStockTransferData(executiveId: staffId,);
        provider.fetchDailyFinalClosingCountsExecutive(executiveId: staffId);
        Navigator.pop(context);
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => AprovalForPendingSalesExecutive(salesExecutiveName: executiveName),
            settings: RouteSettings(arguments: executiveName),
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

  @override
  Widget build(BuildContext context) {
    return Consumer2<DbProviderForStoreOperator, StoreOperator_provider>(
      builder: (context2222, value, pro, child) {
        String currentRegion = value.currentStaffDetails?.staffRegion ?? '';
        List<StaffDetailsClass> regionExecutives = value.regionSalesExecutives[currentRegion] ?? [];

        if (pro.selectedTabIndex == 1 && pro.execsearchController.text.isEmpty && selectedStatus == 'All') {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted && filteredExecutivesNotifier.value != regionExecutives) {
              filteredExecutivesNotifier.value = regionExecutives;
            }
          });
        }

        if (isLoading) {
          return Center(child: Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp', scale: 5));
        }

        return regionExecutives.isEmpty
            ? Center(child: Text('No sales executives found for this region'))
            : SingleChildScrollView(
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
                      Consumer<DbProviderForStoreOperator>(
                        builder: (context, value, child) {
                          int closedExecutivesCount = 0;
                          int pendingExecutivesCount = 0;
                          for (var executive in regionExecutives) {
                            int pCount = value.executivePendingCount[executive.staffId] ?? 0;
                            int cCount = value.executiveClosedCount[executive.staffId] ?? 0;
                            if (pCount > 0) {
                              pendingExecutivesCount++;
                            } else if (cCount > 0) {
                              closedExecutivesCount++;
                            }
                          }
                          return Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [

                              /// TOTAL EXECUTIVES
                              _buildStatusContainer(
                                context,
                                value: regionExecutives.length,
                                label: "Total Executive",
                                colors: [
                                  Color.fromARGB(255, 5, 150, 253),
                                  Color.fromARGB(255, 0, 127, 230),
                                ],
                                onTap: () => filterExecutivesByStatus("All"),
                                statusType: "All",
                              ),

                              sizedBoxWT5,

                              /// CLOSED (EXECUTIVE-WISE)
                              _buildStatusContainer(
                                context,
                                value: closedExecutivesCount,
                                label: "Closed",
                                colors: [
                                  Color.fromARGB(255, 0, 207, 117),
                                  Color.fromARGB(255, 0, 188, 94),
                                ],
                                onTap: () => filterExecutivesByStatus(value.closedStatus),
                                statusType: "Closed",
                              ),

                              sizedBoxWT5,

                              /// PENDING (EXECUTIVE-WISE)
                              _buildStatusContainer(
                                context,
                                value: pendingExecutivesCount,
                                label: "Pending",
                                colors: [
                                  Color.fromARGB(255, 255, 0, 0),
                                  Color.fromARGB(255, 220, 0, 0),
                                ],
                                onTap: () => filterExecutivesByStatus(value.pendingStatus),
                                statusType: "Pending",
                              ),
                            ],
                          );
                        },
                      ),                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Container(
                      height: 50,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey.withOpacity(0.34)),
                      ),
                      child: TextField(
                        controller: pro.execsearchController,
                        decoration: InputDecoration(
                          hintText: "Search executive",
                          prefixIcon: Icon(Icons.search),
                          suffixIcon: ValueListenableBuilder<TextEditingValue>(
                            valueListenable: pro.execsearchController,
                            builder: (context, value, child) {
                              return value.text.isNotEmpty
                                  ? IconButton(
                                icon: Icon(Icons.close, color: Colors.grey),
                                onPressed: () {
                                  pro.execsearchController.clear();
                                  FocusScope.of(context).unfocus();
                                  filteredExecutivesNotifier.value = regionExecutives;
                                },
                              )
                                  : SizedBox();
                            },
                          ),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(vertical: 12),
                        ),
                        onChanged: (searchText) {
                          final filtered = regionExecutives
                              .where((exec) => exec.staffName.toLowerCase().contains(searchText.toLowerCase()))
                              .toList();
                          filteredExecutivesNotifier.value = filtered;
                        },
                      ),
                    ),
                  ),
                  ValueListenableBuilder<List<StaffDetailsClass>>(
                    valueListenable: filteredExecutivesNotifier,
                    builder: (context22222, filteredExecutives, _) {
                      return filteredExecutives.isEmpty
                          ? Center(child: Text("No executives found"))
                          : ListView.builder(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: filteredExecutives.length,
                        padding: EdgeInsets.zero,
                        itemBuilder: (context2222, index) {
                          final executive = filteredExecutives[index];
                          return Consumer<DbProviderForStoreOperator>(
                            builder: (context, provider, child) {
                              final int closedCount =
                                  provider.executiveClosedCount[executive.staffId] ?? 0;
                              final int pendingCount =
                                  provider.executivePendingCount[executive.staffId] ?? 0;

                              String status = pendingCount > 0
                                  ? provider.pendingStatus
                                  : closedCount > 0
                                  ? provider.closedStatus
                                  : '';

                              Color statusColor = status == "Approval Pending"
                                  ? Colors.orange
                                  : status == "Closed"
                                  ? Colors.green
                                  : Colors.red;

                              return Padding(
                                padding: const EdgeInsets.only(bottom: 10),
                                child: InkWell(
                                  onTap: () {
                                    _navigateToScreen(context, status, executive.staffName, executive.staffId, executive.staffRegionId);
                                  },
                                  child: Container(
                                    margin: EdgeInsets.symmetric(horizontal: 12),
                                    width: double.infinity,
                                    height: 53,
                                    padding: const EdgeInsets.symmetric(horizontal: 16),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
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
                                        // Name Section - Takes available space but doesn't overflow
                                        Expanded(
                                          child: Row(
                                            children: [
                                              CircleAvatar(
                                                radius: 14,
                                                backgroundColor: const Color(0x26008ED0),
                                                child: Image.asset(
                                                  "assets/images/salesExecutiveIcon.png",
                                                  scale: 4,
                                                  color: Colors.black,
                                                ),
                                              ),
                                              const SizedBox(width: 8),

                                              // This is the key fix
                                              Expanded(
                                                child: SingleChildScrollView(
                                                  scrollDirection: Axis.horizontal,
                                                  child: Text_Widget(
                                                    text: executive.staffName,
                                                    fontSize: font14,
                                                    fontweight: FontWeight.w500,
                                                    maxLine: 1,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),

                                        // Status - Always visible
                                        Padding(
                                          padding: const EdgeInsets.only(left: 8.0),
                                          child: Text_Widget(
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
                      );
                    },
                  )
                ],
              ),
            );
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
      required VoidCallback onTap,
      String? statusType,
    }) {
  return Expanded(
    child: GestureDetector(
      onTap: onTap,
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
    ),
  );
}
