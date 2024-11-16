
import 'package:flutter/material.dart';

import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Store%20Manager/views/stockTransferScreen/stockTransferApproved_stockManager.dart';
import 'package:riviere/Modules/Store%20Manager/views/stockTransferScreen/stockTransferPending_stockManager.dart';
import 'package:riviere/Modules/Store%20Manager/views/stockTransferScreen/view/stockTranscferWithContinue2_ForStoreManager.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';

// class  StockTransferScreen_StoreManager extends StatelessWidget {
//   const StockTransferScreen_StoreManager({super.key});
//   @override
//   Widget build(BuildContext context) {
//     var height =MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//     return Scaffold(
//       backgroundColor: whiteF7F7,
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             sizedBoxHT16,
//             Consumer<MainProvider>(
//                 builder: (context,value,child) {
//                   return Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 32,vertical: 8.0),
//                     child: Row(
//                       children: [
//                         Column(
//                           children: [
//                             InkWell(
//                               child: Text_Widget(text: 'Pending',
//                                 fontSize:value.currentItem=='Pending'?font22:font14,
//                                 fontweight: wt500,),
//                               onTap: (){
//                                 value.updateString('Pending');
//                               },
//                             ),
//                             if(value.currentItem=='Pending')
//                               Container(
//                                 margin: const EdgeInsets.only(top: 4),
//                                 height: 3,
//                                 width: 90,
//                                 color: blue8ED0,
//
//                               ),
//                           ],
//                         ),
//                         sizedBoxWT20,
//                         Column(
//                           children: [
//                             InkWell(
//                               child: Text_Widget(text: 'Approved',
//                                   fontweight: wt500,
//                                   fontSize: value.currentItem=='Approved'?font22:font14),
//                               onTap: (){
//                                 value.updateString('Approved');
//                               },
//                             ),
//                             if(value.currentItem=='Approved')
//                               Container(
//                                 margin: const EdgeInsets.only(top: 4),
//                                 height: 3,
//                                 width: 110,
//                                 color: blue8ED0,
//
//                               ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   );
//                 }
//             ),
//             sizedBoxHT20,
//             Consumer<MainProvider>(
//                 builder: (context,value,child) {
//                   return value.currentItem=='Pending'?
//                   const StockTransferPending_storeManager():
//                   const StockTransferApproved_storeManager();
//
//                 }),
//             Padding(
//               padding: const EdgeInsets.only(top: 10,bottom: 8,right: 16,left: 16),
//               child: PrimaryButton_Widget(
//                   text: 'Transfer',
//                   backgroundColor: blue3F9D,
//                   width: width/1.1,
//                   height: height/17,
//                   onPressed:(){
//                     callNext(StockTranscferWithContinue2_ForStoreManager(), context);
//                   }),
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }

// ignore: camel_case_types
class StockTransferScreen_StoreManager extends StatelessWidget {
  const StockTransferScreen_StoreManager({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: whiteF7F7,
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(50),
          child: Container(
            color: whiteF7F7,
            child:  Align(
              alignment: Alignment.centerLeft,
              child: TabBar(
                indicatorColor: blue8ED0,
                labelColor: black1111,
                unselectedLabelColor: black1111,
                labelStyle: TextStyle(fontSize: font22, fontWeight: wt500),
                unselectedLabelStyle: TextStyle(fontSize: font14, fontWeight:wt400),
                dividerColor: Colors.transparent,
                isScrollable: true,
                tabAlignment: TabAlignment.start,
                tabs: const [
                  Tab(text: 'Pending'),
                  Tab(text: 'Approved'),
                ],
              ),
            ),
          ),
        ),
        body: const TabBarView(
          children: [
            StockTransferPending_storeManager(),
            StockTransferApproved_storeManager(),
          ],
        ),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
          child: PrimaryButton_Widget(
            text: 'Transfer',
            backgroundColor: blue3F9D,
            width: width / 1.1,
            height: height / 17,
            onPressed: () {
              callNext(const StockTranscferWithContinue2_ForStoreManager(), context);
            },
          ),
        ),
      ),
    );
  }
}

