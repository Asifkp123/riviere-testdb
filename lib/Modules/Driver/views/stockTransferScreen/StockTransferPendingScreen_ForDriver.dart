import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Widgets/StockTransferContainerSeparate_Widget.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/containerWidgets/stockTransferContainer_Widget.dart';
import '../../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';

class StockTransferPendingScreenForDriver extends StatelessWidget {
  const StockTransferPendingScreenForDriver({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return SingleChildScrollView(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Container(
                  height: height / 18,
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 12),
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
                      CircleAvatar(
                        backgroundColor: yellowFFEB,
                        radius: 7,
                      ),
                      sizedBoxWT5,
                      Text_Widget(text: 'Warehouse', fontSize: font12),
                      sizedBoxWT20,
                      CircleAvatar(
                        backgroundColor: blueF3FF,
                        radius: 7,
                      ),
                      sizedBoxWT5,
                      Text_Widget(text: 'Route', fontSize: font12),
                      sizedBoxWT40,
                    ],
                  ),
                ),
                sizedBoxWT10,
                Container(
                    height: height / 18,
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
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text_Widget(
                            text: "All",
                            fontSize: font14,
                            fontweight: wt400,
                            color: black1111,
                          ),
                          Icon(Icons.keyboard_arrow_down)
                        ],
                      ),
                    )),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
            margin: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: yellowFFEB,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: grey.withOpacity(0.1),
                  spreadRadius: 0.8,
                  blurRadius: 1.8,
                  offset: const Offset(0, 1),
                ),
              ],
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text_Widget(
                            text: 'Warehouse AUH',
                            fontSize: font16,
                            fontweight: wt500,
                          ),
                          Text_Widget(
                            text: '08/12/2024',
                            fontSize: font14,
                            fontweight: wt500,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text_Widget(
                            text: 'Pending',
                            fontSize: font14,
                            fontweight: wt500,
                            color: red30000,
                          ),
                          Text_Widget(
                            text: '10:00 AM',
                            fontSize: font14,
                            fontweight: wt500,
                            color: grey5454,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                StockTransferContainer_Widget(
                  title: 'Loaded',
                  filledCount: 10,
                  emptyCount: 20,
                  items: [
                    {'label': 'Cooler', 'count': '3'},
                    {'label': 'Dispenser', 'count': '4'},
                    {'label': 'Bottle ', 'count': '4'},
                    {'label': '33 Bottle', 'count': '10'},
                  ],
                  icon: CupertinoIcons.arrow_up_circle_fill,
                  color: greenA140,
                  backgroundColor: greenFFCC,
                ),
                StockTransferContainer_Widget(
                  title: 'Unloaded',
                  filledCount: 10,
                  emptyCount: 20,
                  items: [
                    {'label': 'Cooler', 'count': '3'},
                    {'label': 'Dispenser', 'count': '4'},
                    {'label': 'Bottle ', 'count': '4'},
                    {'label': '33 Bottle', 'count': '10'},
                  ],
                  icon: CupertinoIcons.arrow_down_circle_fill,
                  backgroundColor: redE4E0,
                ),
                sizedBoxHT10,
                PrimaryButton_Widget(
                    text: 'Approve',
                    backgroundColor: blue8ED0,
                    width: width / 1,
                    height: height / 18,
                    onPressed: () {})
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
            margin: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: whiteFFFF,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: grey.withOpacity(0.2),
                  spreadRadius: 1,
                  blurRadius: 4,
                  offset: const Offset(0, 1),
                ),
              ],
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                CupertinoIcons.arrow_up_circle_fill,
                                color: greenA140,
                                size: 18,
                              ),
                              sizedBoxWT3,
                              Text_Widget(
                                text: 'Transfer From : ',
                                fontSize: font16,
                                fontweight: wt500,
                              ),
                              Text_Widget(
                                text: 'Route 102',
                                fontSize: font16,
                                fontweight: wt500,
                              ),
                            ],
                          ),
                          Text_Widget(
                            text: '08/12/2024',
                            fontSize: font14,
                            fontweight: wt500,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text_Widget(
                            text: 'Pending',
                            fontSize: font14,
                            fontweight: wt500,
                            color: red30000,
                          ),
                          Text_Widget(
                            text: '10:00 AM',
                            fontSize: font14,
                            fontweight: wt500,
                            color: grey5454,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                StockTransferContainer_Widget(
                  backgroundColor: blueF3FF,
                  filledCount: 10,
                  emptyCount: 20,
                  items: [
                    {'label': 'Cooler', 'count': '3'},
                    {'label': 'Dispenser', 'count': '4'},
                    {'label': 'Bottle Rak', 'count': '4'},
                    {'label': '330 ml Bottle', 'count': '100'},
                  ],
                ),
                StockTransferContainer_Widget(
                  backgroundColor: blueF3FF,
                  filledCount: 10,
                  emptyCount: 20,
                  items: [
                    {'label': 'Cooler', 'count': '3'},
                    {'label': 'Dispenser', 'count': '4'},
                    {'label': 'Bottle Rak', 'count': '4'},
                    {'label': '330 ml Bottle', 'count': '100'},
                  ],
                ),
              ],
            ),
          ),
          sizedBoxHT16,
          Container(
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
            margin: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: whiteFFFF,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: grey.withOpacity(0.2),
                  spreadRadius: 1,
                  blurRadius: 4,
                  offset: const Offset(0, 1),
                ),
              ],
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                CupertinoIcons.arrow_down_circle_fill,
                                color: grey5D5D,
                                size: 18,
                              ),
                              sizedBoxWT3,
                              Text_Widget(
                                text: 'Transfer From : ',
                                fontSize: font16,
                                fontweight: wt500,
                              ),
                              Text_Widget(
                                text: 'Route 102',
                                fontSize: font16,
                                fontweight: wt500,
                              ),
                            ],
                          ),
                          Text_Widget(
                            text: '08/12/2024',
                            fontSize: font14,
                            fontweight: wt500,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text_Widget(
                            text: 'Pending',
                            fontSize: font14,
                            fontweight: wt500,
                            color: red30000,
                          ),
                          Text_Widget(
                            text: '10:00 AM',
                            fontSize: font14,
                            fontweight: wt500,
                            color: grey5454,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                StockTransferContainer_Widget(
                  backgroundColor: blueF3FF,
                  filledCount: 10,
                  emptyCount: 20,
                  items: [
                    {'label': 'Cooler', 'count': '3'},
                    {'label': 'Dispenser', 'count': '4'},
                    {'label': 'Bottle Rak', 'count': '4'},
                    {'label': '330 ml Bottle', 'count': '100'},
                  ],
                ),
                sizedBoxHT5,
                PrimaryButton_Widget(
                    text: 'Approve',
                    backgroundColor: blue8ED0,
                    width: width / 1,
                    height: height / 18,
                    onPressed: () {})
              ],
            ),
          ),
          sizedBoxHT16,
          Container(
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
            margin: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: whiteFFFF,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: grey.withOpacity(0.1),
                  spreadRadius: 0.8,
                  blurRadius: 1.8,
                  offset: const Offset(0, 1),
                ),
              ],
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                CupertinoIcons.arrow_up_circle_fill,
                                color: greenA140,
                                size: 18,
                              ),
                              sizedBoxWT3,
                              Text_Widget(
                                text: 'Transfer From : ',
                                fontSize: font16,
                                fontweight: wt500,
                              ),
                              Text_Widget(
                                text: 'Route 102',
                                fontSize: font16,
                                fontweight: wt500,
                              ),
                            ],
                          ),
                          Text_Widget(
                            text: '08/12/2024',
                            fontSize: font14,
                            fontweight: wt500,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text_Widget(
                            text: 'Pending',
                            fontSize: font14,
                            fontweight: wt500,
                            color: red30000,
                          ),
                          Text_Widget(
                            text: '10:00 AM',
                            fontSize: font14,
                            fontweight: wt500,
                            color: grey5454,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                sizedBoxHT16,
                StockTransferContainerSeparate_Widget(
                  statusText: 'Filled',
                  count: '15',
                  backgroundColor: blueF3FF,
                ),
                sizedBoxHT16,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      child: Row(
                        children: [
                          Icon(
                            CupertinoIcons.arrow_down_circle_fill,
                            color: grey5D5D,
                            size: 18,
                          ),
                          sizedBoxWT3,
                          Text_Widget(
                            text: 'Transfer From : ',
                            fontSize: font16,
                            fontweight: wt500,
                          ),
                          Text_Widget(
                            text: 'Route 102',
                            fontSize: font16,
                            fontweight: wt500,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      child: Text_Widget(
                        text: 'Pending',
                        fontSize: font14,
                        fontweight: wt500,
                        color: red30000,
                      ),
                    ),
                  ],
                ),
                sizedBoxHT16,
                StockTransferContainerSeparate_Widget(
                  statusText: 'Empty',
                  count: '10',
                  backgroundColor: blueF3FF,
                )
              ],
            ),
          ),
          sizedBoxHT120,
        ],
      ),
    );
  }
}
