import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Store%20Operator/views/navBar_StoreOperator/navBar_storeOperator.dart';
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
          callNextReplacement(NavBar_storeOparator(), context);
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
                  child: StockTransferContainer_Widget_StockTranfer(
                    title: 'Loaded',
                    filledCount: 10,
                    emptyCount: 0,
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

// ignore: camel_case_types
class StockTransferContainer_Widget_StockTranfer extends StatelessWidget {
  final String? title;
  final Color? backgroundColor;
  final IconData? icon;
  final Color? color;

  final double? size;
  final int filledCount;
  final int emptyCount;
  final List<Map<String, String>> items;

  const StockTransferContainer_Widget_StockTranfer({
    super.key,
    this.title,
    this.backgroundColor,
    this.icon,
    this.color,
    this.size,
    required this.filledCount,
    required this.emptyCount,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: backgroundColor ?? Color.fromARGB(255, 204, 255, 204),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          if (title != null) // Check if title is not null
            Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Spacer(),
                    Text_Widget(
                      text: title!,
                      fontSize: font16,
                      fontweight: wt500,
                    ),
                    const Spacer(),
                    Icon(
                      icon,
                      color: color ?? grey5D5D,
                      size: size ?? 26,
                    ),
                  ],
                ),
                sizedBoxHT10,
              ],
            ),
          Padding(
            padding: const EdgeInsets.only(left: 5, right: 5),
            child: Container(
              decoration: const BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: grey9B9B,
                    width: 1.0,
                  ),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Image.asset(
                    'assets/bottleFilled_Img.png',
                    scale: 4,
                  ),
                  sizedBoxWT5,
                  Text_Widget(
                    text: 'Filled',
                    fontSize: font22,
                    fontweight: wt500,
                  ),
                  const Spacer(),
                  Text_Widget(
                    text: filledCount.toString(),
                    fontSize: font22,
                    fontweight: wt500,
                  ),
                ],
              ),
            ),
          ),
          sizedBoxHT10,
          Padding(
            padding: const EdgeInsets.only(left: 5, right: 5),
            child: Container(
              decoration: const BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: grey9B9B,
                    width: 1.0,
                  ),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Image.asset(
                    'assets/bottleEmpty_Img.png',
                    scale: 4,
                  ),
                  sizedBoxWT5,
                  Text_Widget(
                    text: 'Empty',
                    fontSize: font22,
                    fontweight: wt500,
                  ),
                  Spacer(),
                  Text_Widget(
                    text: emptyCount.toString(),
                    fontSize: font22,
                    fontweight: wt500,
                  ),
                ],
              ),
            ),
          ),
          sizedBoxHT10,
          Wrap(
            spacing: 5, // Horizontal spacing between items
            runSpacing: 5, // Vertical spacing between rows
            children: items.map((item) {
              return Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: whiteFFFF,
                ),
                child: Text_Widget(
                  text: '${item['label']} ${item['count']}',
                  fontSize: font14,
                  fontweight: wt500,
                ),
              );
            }).toList(),
          ),
          sizedBoxHT3,
        ],
      ),
    );
  }
}
