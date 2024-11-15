import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Store%20Operator/views/navBar_StoreOperator/navBar_storeOperator.dart';
import 'package:riviere/Widgets/AccessoriesWidget.dart';

import '../../Constants/SizedBox.dart';
import '../../Constants/fontSize.dart';
import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';
import '../../Widgets/TransferPreviewChart_Widget.dart';
import '../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../Widgets/containerWidgets/capacity100Container_Widget.dart';
import '../../Widgets/containerWidgets/stockTransferContainer_Widget.dart';
import '../../Widgets/petBottlesWidget.dart';
import '../../Widgets/textWidget/texts_Widget.dart';
import '../Store Manager/views/Home Screen/view/Route_ForStoreManager.dart';
import 'Route_ForStoreOperator.dart';

class stockTransfer3_ForStoreOperator extends StatelessWidget {
  const stockTransfer3_ForStoreOperator({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Stock Transfer',
        onBackPressed: () {
          back(context);
        },
        height: height / 12.7,
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: StockTransferContainer_Widget(
                    title: 'Loaded',
                    filledCount: 10,
                    emptyCount: 20,
                    backgroundColor: green80FFBA,
                    items: [
                      {'label': 'Cooler', 'count': '3'},
                      {'label': 'Dispenser', 'count': '4'},
                      {'label': 'Bottle Rak', 'count': '4'},
                      {'label': '330 ml Bottle', 'count': '100'},
                    ],
                    icon: CupertinoIcons.arrow_up_circle_fill,
                    color: greenA140,
                  ),
                ),
                sizedBoxHT5,
                // Transfer Preview text
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 15, bottom: 15),
                      child: Text_Widget(
                        text: 'Transfer Preview',
                        fontSize: font16,
                        fontweight: wt600,
                        color: black1111,
                      ),
                    ),
                  ],
                ),
                Capacuty100_Container(
                  backgroundColor: whiteFFFF,
                ),
                TransferpreviewchartWidget(),
                sizedBoxHT10,
                // Products
                Row(
                  children: [
                    Padding(
                      padding:
                          const EdgeInsets.only(left: 15, top: 5, bottom: 15),
                      child: Text_Widget(
                        text: 'Products',
                        fontSize: font16,
                        fontweight: wt600,
                        color: black1111,
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 15,right: 15),
                  child: AccessoriesWidget(),
                ),
                sizedBoxHT65,
              ],
            ),
          ),
          Positioned(
            top: height/1.38,
            // top: 650,
            child: Container(
              height: height/12,
              width: width/1,
              decoration: BoxDecoration(
                color: greyF4F4,
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 10,horizontal: 18),
                child: PrimaryButton_Widget(
                    text: 'Submit',
                    width: width / 1.1,
                    height: height / 16,
                    onPressed: () {
                      // showDialog(
                      //   context: context,
                      //   builder: (BuildContext context) {
                      //     return AlertDialog(
                      //       backgroundColor: whiteFFFF,
                      //       title: Text_Widget(text: 'Process Completed', fontSize: font16,fontweight: wt500,),
                      //       content: Text_Widget(text: 'process Successfully Completed. Confirm to update on inventory records.', fontSize: font12,fontweight: wt400),
                      //       actions: [
                      //         InkWell(
                      //           onTap: () {
                      //
                      //           },
                      //           child: Container(
                      //             height: height/23,
                      //             width: width/5,
                      //             decoration: BoxDecoration(
                      //               borderRadius: BorderRadius.circular(8),
                      //               color: greyF4F4,
                      //             ),
                      //             child: Center(child: Text_Widget(text: "Cancel", fontSize: font14,fontweight: wt600,color: black1111,)),
                      //           ),
                      //         ),
                      //         InkWell(
                      //           onTap: () async {
                      //             await Future.delayed(Duration(seconds: 2));
                      //
                      //             showDialog(
                      //               context: context,
                      //               builder: (BuildContext context) {
                      //                 return AlertDialog(
                      //                   backgroundColor: Colors.green,
                      //                   content: Row(
                      //                     mainAxisSize: MainAxisSize.min,
                      //                     children: [
                      //                       Icon(Icons.check_circle, color: Colors.white), // Add a checkmark icon
                      //                       SizedBox(width: 10),
                      //                       Text(
                      //                         'Process Completed',
                      //                         style: TextStyle(
                      //                           color: Colors.white,
                      //                           fontSize: 16,
                      //                           fontWeight: FontWeight.bold,
                      //                         ),
                      //                       ),
                      //                     ],
                      //                   ),
                      //                 );
                      //               },
                      //             );
                      //           },
                      //           child: Container(
                      //             height: height/23,
                      //             width: width/5,
                      //             decoration: BoxDecoration(
                      //               borderRadius: BorderRadius.circular(8),
                      //               color: blue3F9D,
                      //             ),
                      //             child: Center(child: Text_Widget(text: "Confirm", fontSize: font14,fontweight: wt600,color: whiteFFFF,)),
                      //           ),
                      //         ),
                      //       ],
                      //     );
                      //   },
                      // );
                    }

                ),
              ),
            ),
          ),

        ],
      ),
    );
  }
}


