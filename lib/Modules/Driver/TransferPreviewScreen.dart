import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Widgets/AccessoriesWidget.dart';

import '../../Constants/SizedBox.dart';
import '../../Constants/fontSize.dart';
import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';
import '../../Widgets/AlertBoxes/AlertBox_ProcessCompleted.dart';
import '../../Widgets/TransferPreviewChart_Widget.dart';
import '../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../Widgets/containerWidgets/capacity100Container_Widget.dart';
import '../../Widgets/containerWidgets/stockTransferContainer_Widget.dart';
import '../../Widgets/petBottlesWidget.dart';
import '../../Widgets/textWidget/texts_Widget.dart';
import 'Transfer.dart';

class TransferPreviewScreen extends StatelessWidget {
  TransferPreviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Transfer Preview',
        onBackPressed: () {
          Navigator.pushReplacement(
              context, MaterialPageRoute(builder: (context) => Transfer()));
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
                    icon: CupertinoIcons.arrow_up_circle_fill,
                    color: greenA140,
                    filledCount: 12,
                    emptyCount: 23,
                    items: [
                      {'label': 'Cooler', 'count': '3'},
                      {'label': 'Dispenser', 'count': '4'},
                      {'label': 'Bottle Rak', 'count': '4'},
                      {'label': '330 ml Bottle', 'count': '100'},
                    ],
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
                // petBottles text
                Row(
                  children: [
                    Padding(
                      padding:
                          const EdgeInsets.only(left: 15, top: 5, bottom: 15),
                      child: Text_Widget(
                        text: 'Pet Bottles',
                        fontSize: font16,
                        fontweight: wt600,
                        color: black1111,
                      ),
                    ),
                  ],
                ),
                PetBottlesWidget(),
                // Accessories
                Row(
                  children: [
                    Padding(
                      padding:
                          const EdgeInsets.only(left: 15, top: 5, bottom: 15),
                      child: Text_Widget(
                        text: 'Accessories',
                        fontSize: font16,
                        fontweight: wt600,
                        color: black1111,
                      ),
                    ),
                  ],
                ),
                AccessoriesWidget(),

                sizedBoxHT87,
              ],
            ),
          ),
          Positioned(
            top: height / 1.38,
            // top: 650,
            child: Container(
              height: height / 12,
              width: width / 1,
              decoration: BoxDecoration(
                color: greyF4F4,
              ),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 10, horizontal: 18),
                child: PrimaryButton_Widget(
                  text: 'Submit',
                  onPressed: () {
                    showCustomDialog(context);
                  },
                  width: width / 12,
                  // height: height/18.5,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

void showCustomDialog(BuildContext context) {
  var width = MediaQuery.of(context).size.width;
  var height = MediaQuery.of(context).size.height;
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertBox_ProcessCompleted(
        StockTransferScreenForDriver: true,
        fromStoreManagerInventory: false,
        fromStoreManagerStockTransfer: false,
        stockTransfer3_ForStoreOperator: false,
      );
    },
  );
}
