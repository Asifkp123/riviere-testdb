import 'package:flutter/material.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';

class StockTransferPendingScreenForVacationedDriver extends StatelessWidget {
  const StockTransferPendingScreenForVacationedDriver(
      {super.key,
      this.warehouseBackground,
      this.routBackground,
      this.warehouseinnerCardBackground,
      this.routinnerCardBackground});
  final Color? warehouseBackground;
  final Color? warehouseinnerCardBackground;
  final Color? routBackground;
  final Color? routinnerCardBackground;

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return SingleChildScrollView(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 0),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 5, vertical: 15),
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
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircleAvatar(
                          backgroundColor: yellowFFEB,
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
                      ],
                    ),
                  ),
                ),
                sizedBoxWT10,
                Container(
                    // padding: EdgeInsets.symmetric(vertical: 0),
                    width: width / 3,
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
                    child: const DropDownButton_Widget(
                      items: ["All", 'Warehouse', 'Route'],
                      label: 'All',
                    )),
              ],
            ),
          ),
          SizedBox(
            height: 10,
          ),
          Center(
            child: Text_Widget(text: "No Pending Data", fontSize: 14),
          )
        ],
      ),
    );
  }
}
