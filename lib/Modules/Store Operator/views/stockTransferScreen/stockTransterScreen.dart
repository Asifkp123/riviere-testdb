import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Store%20Operator/Provider/StoreOperator_provider.dart';
import 'package:riviere/Modules/Store%20Operator/stockTranscferWithContinue2_ForStoreOperator.dart';
import 'package:riviere/Modules/Store%20Operator/views/stockTransferScreen/stockTransferApproved.dart';
import 'package:riviere/Modules/Store%20Operator/views/stockTransferScreen/stockTransferPending.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../Route_ForStoreOperator.dart';

// class StockTransferScreen_StoreOprator extends StatelessWidget {
//   const StockTransferScreen_StoreOprator({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//     bool selectedTab = true;
//     return DefaultTabController(
//       length: 2,
//       child: Scaffold(
//         backgroundColor: whiteF7F7,
//         appBar: PreferredSize(
//           preferredSize: const Size.fromHeight(50),
//           child: Container(
//             color: whiteF7F7,
//             child: Align(
//               alignment: Alignment.centerLeft,
//               child: TabBar(
//                 indicatorColor: blue8ED0,
//                 labelColor: black1111,
//                 unselectedLabelColor: black1111,
//                 labelStyle: TextStyle(fontSize: font22, fontWeight: wt500),
//                 unselectedLabelStyle:
//                     TextStyle(fontSize: font14, fontWeight: wt400),
//                 dividerColor: Colors.transparent,
//                 isScrollable: true,
//                 tabAlignment: TabAlignment.start,
//                 tabs:  [
//                   Tab(child: Row(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       const Text('Pending'),
//                       const SizedBox(width: 8),
//                       selectedTab?Container(
//                        height: 32,
//                         width: 32,
//                         decoration: const BoxDecoration(
//                           color: Colors.white,
//                          shape: BoxShape.circle
//                         ),
//                         child: Center(
//                           child: Text(
//                             '15',
//                             style: TextStyle(
//                               color: blue8ED0,
//                               fontSize: 18,
//                               fontWeight: wt600,
//                             ),
//                           ),
//                         ),
//                       ):Text('15')
//                     ],
//                   ),),
//                   Tab(
//                     child: Row(
//                       mainAxisSize: MainAxisSize.min,
//                       children: [
//                         const Text('Approved'),
//                         const SizedBox(width: 8),
//                        Container(
//                           padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                           decoration: BoxDecoration(
//                             color: Colors.white,
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                           child: Text(
//                             '10',
//                             style: TextStyle(
//                               color: black1111,
//                               fontSize: 14,
//                               fontWeight: wt500
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   )
//                 ],
//               ),
//             ),
//           ),
//         ),
//         body: const TabBarView(
//           children: [
//             StockTransferPending_storeOperator(),
//             StockTransferApproved_storeOperator(),
//           ],
//         ),
//         // bottomNavigationBar: Padding(
//         //   padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
//         //   child: PrimaryButton_Widget(
//         //     text: 'Transfer',
//         //     backgroundColor: blue3F9D,
//         //     width: width / 1.1,
//         //     height: height / 17,
//         //     onPressed: () {
//         //       callNext(const stockTranscferWithContinue2_ForStoreOperator(),
//         //           context);
//         //     },
//         //   ),
//         // ),
//       ),
//     );
//   }
// }

//
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:riviere/Modules/Store%20Operator/stockTranscferWithContinue2_ForStoreOperator.dart';
// import 'package:riviere/Modules/Store%20Operator/views/stockTransferScreen/stockTransferApproved.dart';
// import 'package:riviere/Modules/Store%20Operator/views/stockTransferScreen/stockTransferPending.dart';
//
// import '../../../../Constants/SizedBox.dart';
// import '../../../../Constants/fontSize.dart';
// import '../../../../Constants/fontWeights.dart';
// import '../../../../Constants/myColors.dart';
// import '../../../../Constants/my_functions.dart';
// import '../../../../Providers/MainProvider.dart';
// import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
// import '../../../../Widgets/textWidget/texts_Widget.dart';
// import '../../Route_ForStoreOperator.dart';
// class StockTransferScreen_StoreOprator extends StatelessWidget {
//   const StockTransferScreen_StoreOprator({super.key});
//   @override
//   Widget build(BuildContext context) {
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//     return Scaffold(
//       backgroundColor: whiteF7F7,
//       body: Stack(
//         children: [
//           SingleChildScrollView(
//             child: Column(
//               children: [
//                 sizedBoxHT16,
//                 Consumer<MainProvider>(builder: (context, value, child) {
//                   return Padding(
//                     padding:
//                     const EdgeInsets.symmetric(horizontal: 32, vertical: 8.0),
//                     child: Row(
//                       children: [
//                         Column(
//                           children: [
//                             InkWell(
//                               child: Text_Widget(
//                                 text: 'Pending',
//                                 fontSize: value.currentItem == 'Pending'
//                                     ? font22
//                                     : font14,
//                                 fontweight: wt500,
//                               ),
//                               onTap: () {
//                                 value.updateString('Pending');
//                               },
//                             ),
//                             if (value.currentItem == 'Pending')
//                               Container(
//                                 margin: const EdgeInsets.only(top: 4),
//                                 height: 3,
//                                 width: 90,
//                                 color: blue8ED0,
//                               ),
//                           ],
//                         ),
//                         sizedBoxWT20,
//                         Column(
//                           children: [
//                             InkWell(
//                               child: Text_Widget(
//                                   text: 'Approved',
//                                   fontweight: wt500,
//                                   fontSize: value.currentItem == 'Approved'
//                                       ? font22
//                                       : font14),
//                               onTap: () {
//                                 value.updateString('Approved');
//                               },
//                             ),
//                             if (value.currentItem == 'Approved')
//                               Container(
//                                 margin: const EdgeInsets.only(top: 4),
//                                 height: 3,
//                                 width: 110,
//                                 color: blue8ED0,
//                               ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   );
//                 }),
//                 sizedBoxHT20,
//                 Consumer<MainProvider>(builder: (context, value, child) {
//                   return value.currentItem == 'Pending'
//                       ? const StockTransferPending_storeOperator()
//                       : const StockTransferApproved_storeOperator();
//                 }),
//
//               ],
//             ),
//           ),
//           Positioned(
//             top: height/1.55,
//             // top: 650,
//             child: Container(
//               height: height/12,
//               width: width/1,
//               decoration: BoxDecoration(
//                 color: greyF4F4,
//               ),
//               child: Padding(
//                 padding: const EdgeInsets.symmetric(vertical: 10,horizontal: 18),
//                 child: PrimaryButton_Widget(
//                     text: 'Transfer',
//                     width: width / 1.1,
//                     height: height / 16,
//                     onPressed: () {
//                       Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) =>
//                                 stockTranscferWithContinue2_ForStoreOperator(),
//                           ));
//                     }
//
//                 ),
//               ),
//             ),
//           ),
//         ],
//
//       ),
//     );
//   }
// }
class StockTransferScreen_StoreOprator extends StatelessWidget {
  const StockTransferScreen_StoreOprator({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return ChangeNotifierProvider(
      create: (_) => StoreOperator_provider(),
      child: DefaultTabController(
        length: 2,
        child: Scaffold(
          backgroundColor: whiteF7F7,
          appBar: PreferredSize(
            preferredSize: const Size.fromHeight(50),
            child: Container(
              color: whiteF7F7,
              child: Align(
                alignment: Alignment.centerLeft,
                child: Consumer<StoreOperator_provider>(
                  builder: (context, tabProvider, child) {
                    return TabBar(
                      onTap: (index) {

                            tabProvider.updateTabIndex(index);
                      },
                      indicatorColor: blue8ED0,
                      labelColor: black1111,
                      unselectedLabelColor: black1111,
                      labelStyle: TextStyle(fontSize: font22, fontWeight: wt500),
                      unselectedLabelStyle:
                      TextStyle(fontSize: font14, fontWeight: wt400),
                      dividerColor: Colors.transparent,
                      isScrollable: true,
                      tabAlignment: TabAlignment.start,
                      tabs: [
                        Tab(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Text('Pending'),
                              const SizedBox(width: 8),
                              tabProvider.selectedTabIndex == 0
                                  ? Container(
                                height: 32,
                                width: 32,
                                decoration: const BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,
                                ),
                                child: Center(
                                  child: Text(
                                    '15',
                                    style: TextStyle(
                                      color: black1111,
                                      fontSize: 18,
                                      fontWeight: wt600,
                                    ),
                                  ),
                                ),
                              )
                                  : Text(
                                '15',
                                style: TextStyle(
                                  color: black1111,
                                  fontSize: 14,
                                  fontWeight: wt500
                                ),
                              ),
                            ],
                          ),
                        ),
                        Tab(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Text('Approved'),
                              const SizedBox(width: 8),
                              tabProvider.selectedTabIndex == 1
                                  ? Container(
                                height: 32,
                                width: 32,
                                decoration: const BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,
                                ),
                                child: Center(
                                  child: Text(
                                    '10',
                                    style: TextStyle(
                                      color: black1111,
                                      fontSize: 18,
                                      fontWeight: wt600,
                                    ),
                                  ),
                                ),
                              )
                                  : Text(
                                '10',
                                style: TextStyle(
                                  color: black1111,
                                  fontSize: 14,
                                  fontWeight: wt500
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
          body: const TabBarView(
            children: [
              StockTransferPending_storeOperator(),
              StockTransferApproved_storeOperator(),
            ],
          ),
        ),
      ),
    );
  }
}