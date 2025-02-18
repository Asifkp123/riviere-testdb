import 'package:flutter/material.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/buttonWidgets/primaryButtonWithIcon_Widget.dart';
import '../../../../Widgets/searchBar_Widget.dart';
import '../../Provider/Driver_provider.dart';
import '../../Transfer.dart';
import 'StockTransferApprovedScreen_ForDriver.dart';
import 'StockTransferPendingScreen_ForDriver.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Import your custom widgets and colors here
// import 'your_widgets.dart';
// import 'your_colors.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Import your custom widgets and colors here
// import 'your_widgets.dart';
// import 'your_colors.dart';

// class stockTransferScreenForDriver extends StatelessWidget {
//   const stockTransferScreenForDriver({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     var width = MediaQuery.of(context).size.width;
//
//     // return ChangeNotifierProvider(
//     //   create: (_) => Driver_provider(),
//     //   child: DefaultTabController( // Add DefaultTabController
//     //     length: 2, // Number of tabs
//     //     child: Scaffold(
//     //       backgroundColor: whiteF7F7, // Replace with your background color
//     //       body: Padding(
//     //         padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//     //         child: SingleChildScrollView(
//     //           child: Column(
//     //             mainAxisSize: MainAxisSize.min,
//     //             children: [
//     //               // Search bar and Transfer button
//     //               Row(
//     //                 children: [
//     //                   SearchBar_Widget(
//     //                     length: width / 1.63,
//     //                     label: "Search",
//     //                   ),
//     //                   sizedBoxWT5, // Replace with your sized box widget
//     //                   Expanded(
//     //                     flex: 1,
//     //                     child: InkWell(
//     //                       onTap: () {
//     //                         Navigator.push(
//     //                           context,
//     //                           MaterialPageRoute(builder: (context) => Transfer()),
//     //                         );
//     //                       },
//     //                       child: PrimaryButtonWithIcon_Widget(
//     //                         onPressed: () {},
//     //                         text: 'Transfer',
//     //                       ),
//     //                     ),
//     //                   ),
//     //                 ],
//     //               ),
//     //               // TabBar Section
//     //               Align(
//     //                 alignment: Alignment.centerLeft,
//     //                 child: Consumer<Driver_provider>(
//     //                   builder: (context, provider, _) {
//     //                     return TabBar(
//     //                       onTap: (index) {
//     //                         provider.setTabIndex(index); // Updated method call
//     //                       },
//     //                       isScrollable: true,
//     //                       labelColor: Colors.black,
//     //                       unselectedLabelColor: Colors.grey,
//     //                       labelStyle: TextStyle(
//     //                         fontSize: font22, // Replace with your font size
//     //                         fontWeight: FontWeight.w500,
//     //                       ),
//     //                       unselectedLabelStyle: TextStyle(
//     //                         fontSize: font14, // Replace with your font size
//     //                         fontWeight: FontWeight.w400,
//     //                       ),
//     //                       dividerColor: Colors.transparent,
//     //                       indicator: const BoxDecoration(
//     //                         border: Border(
//     //                           bottom: BorderSide(
//     //                             color: blue8ED0, // Replace with your color
//     //                             width: 3,
//     //                           ),
//     //                         ),
//     //                       ),
//     //                       tabs: const [
//     //                         Tab(text: 'Pending'),
//     //                         Tab(text: 'Approved'),
//     //                       ],
//     //                     );
//     //                   },
//     //                 ),
//     //               ),
//     //               sizedBoxHT20, // Replace with your sized box widget
//     //               // Tab Content based on selected tab index
//     //               Consumer<Driver_provider>(
//     //                 builder: (context, provider, _) {
//     //                   return IndexedStack(
//     //                     index: provider.currentTabIndex, // Updated getter
//     //                     children: [
//     //                       StockTransferPendingScreenForDriver(),
//     //                       StockTransferApprovedScreenForDriver(),
//     //                     ],
//     //                   );
//     //                 },
//     //               ),
//     //             ],
//     //           ),
//     //         ),
//     //       ),
//     //     ),
//     //   ),
//     // );
//     ///
//     return ChangeNotifierProvider(
//       create: (_) => Driver_provider(),
//       child: DefaultTabController(
//         length: 2,
//         child: Scaffold(
//           backgroundColor: whiteF7F7,
//           body: Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//             child: SingleChildScrollView(
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   // Search bar and Transfer button
//                   Row(
//                     children: [
//                       SearchBar_Widget(
//                         length: width / 1.63,
//                         label: "Search",
//                       ),
//                       sizedBoxWT5,
//                       Expanded(
//                         flex: 1,
//                         child: InkWell(
//                           onTap: () {
//                             Navigator.push(
//                               context,
//                               MaterialPageRoute(builder: (context) => Transfer()),
//                             );
//                           },
//                           child: PrimaryButtonWithIcon_Widget(
//                             onPressed: () {},
//                             text: 'Transfer',
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                   // TabBar Section
//                   Consumer<Driver_provider>(
//                     builder: (context, provider, _) {
//                       return Container(
//
//                         width: 200,
//                         alignment: Alignment.topLeft,
//                         child: TabBar(
//                           onTap: (index) {
//                             provider.setTabIndex(index);
//                           },
//                           isScrollable: true,
//                           labelColor: Colors.black,
//                           unselectedLabelColor: Colors.grey,
//                           labelStyle: TextStyle(
//                             fontSize: font22,
//                             fontWeight: FontWeight.w500,
//                           ),
//                           unselectedLabelStyle: TextStyle(
//                             fontSize: font14,
//                             fontWeight: FontWeight.w400,
//                           ),
//                           dividerColor: Colors.transparent,
//                           indicator: const BoxDecoration(
//                             border: Border(
//                               bottom: BorderSide(
//                                 color: blue8ED0,
//                                 width: 3,
//                               ),
//                             ),
//                           ),
//                           tabs: const [
//                             Tab(text: 'Pending'),
//                             Tab(text: 'Approved'),
//                           ],
//                         ),
//                       );
//                     },
//                   ),
//                   sizedBoxHT20,
//                   // Tab Content based on selected tab index
//                   Consumer<Driver_provider>(
//                     builder: (context, provider, _) {
//                       return IndexedStack(
//                         index: provider.currentTabIndex,
//                         children: [
//                           StockTransferPendingScreenForDriver(),
//                           StockTransferApprovedScreenForDriver(),
//                         ],
//                       );
//                     },
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//
//
//   }
// }

class stockTransferScreenForDriver extends StatelessWidget {
  const stockTransferScreenForDriver({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;

    return ChangeNotifierProvider(
      create: (_) => DriverProvider(),
      child: DefaultTabController(
        length: 2, // Number of tabs
        child: Scaffold(
          backgroundColor: whiteF7F7, // Replace with your background color
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment:
                    CrossAxisAlignment.start, // Align column items to start
                children: [
                  // Search bar and Transfer button
                  SizedBox(
                    height: 45,
                    child: Row(
                      children: [
                        SearchBar_Widget(
                          length: width / 1.63,
                          label: "Search",
                        ),
                        sizedBoxWT5, // Replace with your sized box widget
                        Expanded(
                          flex: 1,
                          child: FittedBox(
                            child: InkWell(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => Transfer()),
                                );
                              },
                              child: PrimaryButtonWithIcon_Widget(
                                onPressed: () {},
                                text: 'Transfer',
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  // TabBar Section
                  Consumer<DriverProvider>(
                    builder: (context, provider, _) {
                      return Container(
                        width: 250,
                        alignment: Alignment
                            .topLeft, // Align tabs to the start of the row
                        child: TabBar(
                          onTap: (index) {
                            provider.setTabIndex(index);
                          },
                          isScrollable: false,
                          labelColor: Colors.black,
                          unselectedLabelColor: Colors.grey,
                          labelStyle: TextStyle(
                            fontSize: font22, // Replace with your font size
                            fontWeight: FontWeight.w500,
                          ),
                          unselectedLabelStyle: TextStyle(
                            fontSize: font14, // Replace with your font size
                            fontWeight: FontWeight.w400,
                          ),
                          indicator: BoxDecoration(
                            border: Border(
                              bottom: BorderSide(
                                color: blue8ED0, // Replace with your color
                                width: 3,
                              ),
                            ),
                          ),
                          dividerColor: transparent,
                          tabs: const [
                            Tab(text: 'Pending'),
                            Tab(text: 'Approved'),
                          ],
                        ),
                      );
                    },
                  ),
                  sizedBoxHT20, // Replace with your sized box widget
                  // Tab Content based on selected tab index
                  Consumer<DriverProvider>(
                    builder: (context, provider, _) {
                      return IndexedStack(
                        index: provider.currentTabIndex,
                        children: [
                          StockTransferPendingScreenForDriver(),
                          StockTransferApprovedScreenForDriver(),
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}


///running code
// class stockTransferScreenForDriver extends StatelessWidget {
//   const stockTransferScreenForDriver({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     var width = MediaQuery.of(context).size.width;
//
//     return ChangeNotifierProvider(
//       create: (_) => Driver_provider(),
//       child: DefaultTabController( // Add DefaultTabController
//         length: 2, // Number of tabs
//         child: Scaffold(
//           backgroundColor: whiteF7F7, // Replace with your background color
//           body: Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//             child: SingleChildScrollView(
//               child: Column(
//
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   // Search bar and Transfer button
//                   Row(
//                     children: [
//                       SearchBar_Widget(
//                         length: width / 1.63,
//                         label: "Search",
//                       ),
//                       sizedBoxWT5, // Replace with your sized box widget
//                       Expanded(
//                         flex: 1,
//                         child: InkWell(
//                           onTap: () {
//                             Navigator.push(
//                               context,
//                               MaterialPageRoute(builder: (context) => Transfer()),
//                             );
//                           },
//                           child: PrimaryButtonWithIcon_Widget(
//                             onPressed: () {},
//                             text: 'Transfer',
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                   // TabBar Section
//                   Align(
//                     alignment: Alignment.centerLeft,
//                     child: Consumer<Driver_provider>(
//                       builder: (context, provider, _) {
//                         return TabBar(
//                           onTap: (index) {
//                             provider.setTabIndex(index); // Updated method call
//                           },
//                           isScrollable: true,
//                           labelColor: Colors.black,
//                           unselectedLabelColor: Colors.grey,
//                           labelStyle: TextStyle(
//                             fontSize: font22, // Replace with your font size
//                             fontWeight: FontWeight.w500,
//                           ),
//                           unselectedLabelStyle: TextStyle(
//                             fontSize: font14, // Replace with your font size
//                             fontWeight: FontWeight.w400,
//                           ),
//                           dividerColor: Colors.transparent,
//                           indicator: const BoxDecoration(
//                             border: Border(
//                               bottom: BorderSide(
//                                 color: blue8ED0, // Replace with your color
//                                 width: 3,
//                               ),
//                             ),
//                           ),
//                           tabs: const [
//                             Tab(text: 'Pending'),
//                             Tab(text: 'Approved'),
//                           ],
//                         );
//                       },
//                     ),
//                   ),
//                   sizedBoxHT20, // Replace with your sized box widget
//                   // Tab Content based on selected tab index
//                   Consumer<Driver_provider>(
//                     builder: (context, provider, _) {
//                       return IndexedStack(
//                         index: provider.currentTabIndex, // Updated getter
//                         children: [
//                           StockTransferPendingScreenForDriver(),
//                           StockTransferApprovedScreenForDriver(),
//                         ],
//                       );
//                     },
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

///old code
// class stockTransferScreenForDriver extends StatelessWidget {
//   const stockTransferScreenForDriver({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//
//     return DefaultTabController(
//       length: 2,
//       child: Scaffold(
//         backgroundColor: whiteF7F7,
//         body: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//           child: SingleChildScrollView(
//             child: Column(mainAxisSize: MainAxisSize.min,
//               children: [
//                 Row(
//                   // mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     SearchBar_Widget(
//                       length: width /1.63,
//                       label: "Search",
//                     ),
//                     sizedBoxWT5,
//                     Expanded(
//                       flex: 1,
//                       child: InkWell(
//                         onTap: () {
//                           Navigator.push(
//                             context,
//                             MaterialPageRoute(builder: (context) => Transfer()),
//                           );
//                         },
//                         child: PrimaryButtonWithIcon_Widget(
//                           onPressed: () {},
//                           text: 'Transfer',
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//                 // TabBar Section
//                 Align(
//                   alignment: Alignment.centerLeft,
//                   child: TabBar(
//                     tabAlignment: TabAlignment.start,
//                     isScrollable: true,
//                     labelColor: Colors.black,
//                     unselectedLabelColor: Colors.grey,
//                     labelStyle: TextStyle(
//                       fontSize: font22,
//                       fontWeight: FontWeight.w500,
//                     ),
//                     unselectedLabelStyle: TextStyle(
//                       fontSize: font14,
//                       fontWeight: FontWeight.w400,
//                     ),
//                     dividerColor: Colors.transparent,
//                     indicator: const BoxDecoration(
//                       border: Border(
//                         bottom: BorderSide(
//                           color: blue8ED0,
//                           width: 3,
//                         ),
//                       ),
//                     ),
//                     tabs: const [
//                       Tab(text: 'Pending'),
//                       Tab(text: 'Approved'),
//                     ],
//                   ),
//                 ),
//                 sizedBoxHT20,
//                 // TabBarView Section
//                 SizedBox(
//                   height: double.maxFinite,
//                   child: TabBarView(
//                     children: [
//                       StockTransferPendingScreenForDriver(),
//                       StockTransferApprovedScreenForDriver(),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
