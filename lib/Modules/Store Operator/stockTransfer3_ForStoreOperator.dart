import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Widgets/AccessoriesWidget.dart';
import 'package:riviere/Widgets/petBottlesWidget.dart';

import '../../Constants/SizedBox.dart';
import '../../Constants/fontSize.dart';
import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';
import '../../Widgets/AlertBoxes/AlertBox_ProcessCompleted.dart';
import '../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../Widgets/containerWidgets/capacity100Container_Widget.dart';
import '../../Widgets/containerWidgets/stockTransferContainer_Widget.dart';
import '../../Widgets/textWidget/texts_Widget.dart';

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
                      {'label': 'Hot & Cool Dispenser', 'count': '3'},
                      {'label': 'Mini Water Dispenser', 'count': '4'},
                      {'label': 'Bottle Rak', 'count': '4'},
                      {'label': '330 ml x 24 Pcs', 'count': '100'},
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
                // TransferpreviewchartWidget(),
                sizedBoxHT10,
                // Products
                Row(
                  children: [
                    Padding(
                      padding:
                          const EdgeInsets.only(left: 15, top: 5, bottom: 5),
                      child: Text_Widget(
                        text: 'Pet Bottles',
                        fontSize: font16,
                        fontweight: wt600,
                        color: black1111,
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14.0),
                  child: PetBottlesWidget(),
                ),
                Row(
                  children: [
                    Padding(
                      padding:
                          const EdgeInsets.only(left: 15, top: 5, bottom: 5),
                      child: Text_Widget(
                        text: 'Accessories',
                        fontSize: font16,
                        fontweight: wt600,
                        color: black1111,
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 14, right: 14),
                  child: AccessoriesWidget(),
                ),
                // sizedBoxHT65,
              ],
            ),
          ),
          // Positioned(
          //   top: height / 1.38,
          //   // top: 650,
          //   child:
          // ),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 18),
        child: PrimaryButton_Widget(
            text: "Submit",
            onPressed: () {
              showDialog(
                context: context,
                builder: (BuildContext context) {
                  // return AlertBox_ProcessCompleted();
                  return AlertBox_ProcessCompleted(
                    stockTransfer3ForStoreOperator: true,
                    stockTransferScreenForDriver: false,
                    fromStoreManagerInventory: false,
                    fromStoreManagerStockTransfer: false,
                    stockTransferScreenForSalesExecutive: false,
                    stockTransferScreenForStoreManagerWeb: false,
                    stockInventoryTransferScreenForStoreManagerWeb: false,
                  );
                },
              );
            }),
        // child: AlertBox_ProcessCompleted(),
      ),
    );
  }
}
