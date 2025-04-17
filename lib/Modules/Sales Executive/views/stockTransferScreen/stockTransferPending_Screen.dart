import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Widgets/AlertBoxes/alertBox_Approved.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/containerWidgets/stockTransferContainer_Widget.dart';
import '../../../../Widgets/containerWidgets/tranferListStockTranferPending.dart';
import '../../../../Widgets/containerWidgets/wareHouseListStockTransferPending.dart';
import '../../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';

class StockTransferPending_Screen extends StatelessWidget {
  const StockTransferPending_Screen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: SizedBox(
            height: 45,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  height: 45,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(6),
                    color: whiteFFFF,
                    boxShadow: [
                      BoxShadow(
                        color: grey.withOpacity(0.1),
                        spreadRadius: 0,
                        blurRadius: 2,
                        offset: const Offset(0, 0),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      const CircleAvatar(
                        backgroundColor: yellowFFC1,
                        radius: 7,
                      ),
                      sizedBoxWT5,
                      Text_Widget(text: 'Warehouse', fontSize: font12),
                      sizedBoxWT20,
                      const CircleAvatar(
                        backgroundColor: blueF3FF,
                        radius: 7,
                      ),
                      sizedBoxWT5,
                      Text_Widget(text: 'Route', fontSize: font12),
                      sizedBoxWT20,
                    ],
                  ),
                ),
                sizedBoxWT10,
                Expanded(
                  child: Container(
                    //height: height / 20.4,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(6),
                      color: whiteFFFF,
                      boxShadow: [
                        BoxShadow(
                          color: grey.withOpacity(0.1),
                          spreadRadius: 0,
                          blurRadius: 2,
                          offset: const Offset(0, 0),
                        ),
                      ],
                    ),
                    child: DropDownButton_Widget(
                      label: 'All',
                      items: ['All', 'Warehouse', 'Route'],
                      // hint:'Rainbow Water LLC' ,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        warehouseListStockTranfer(context),
        // sizedBoxHT15,
        // tranferListStockTranfer(context),
        sizedBoxHT20,
      ],
    );
  }
}
