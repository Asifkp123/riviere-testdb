import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/calendarWidgets/horizontalCalender_Widget.dart';
import '../../../../Widgets/containerWidgets/stockTransferContainer_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';

class StockTransferApproved_storeOperator extends StatelessWidget {
  const StockTransferApproved_storeOperator({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return SingleChildScrollView(
      child: Column(
        children: [
          Container(
            margin: const EdgeInsets.symmetric(
              horizontal: 16,
            ),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 16),
            decoration: BoxDecoration(
              color: whiteFFFF,
              borderRadius: BorderRadius.circular(22),
              boxShadow: [
                BoxShadow(
                  color: grey.withOpacity(0.1),
                  spreadRadius: 0,
                  blurRadius: 2,
                  offset: const Offset(0, 0),
                ),
              ],
            ),
            child: const HorizontalCalendar(),
          ),
          sizedBoxHT16,
          Container(
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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
                              Text_Widget(
                                text: 'Route : ',
                                fontSize: font16,
                                fontweight: wt500,
                              ),
                              Text_Widget(
                                text: '121',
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
                            text: 'Approved',
                            fontSize: font14,
                            fontweight: wt500,
                            color: greenB315,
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
                const StockTransferContainer_Widget(
                  title: 'Unloaded',
                  filledCount: 10,
                  emptyCount: 20,
                  backgroundColor: redFD0CA,
                  items: [
                    {'label': 'Hot & Cool Dispenser', 'count': '3'},
                    {'label': 'Mini Water Dispenser', 'count': '4'},
                    {'label': 'Bottle Rak', 'count': '4'},
                    {'label': '330 ml x 24 Pcs', 'count': '100'},
                  ],
                  icon: CupertinoIcons.arrow_down_circle_fill,
                ),
              ],
            ),
          ),
          sizedBoxHT10,
          Container(
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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
                              Text_Widget(
                                text: 'Route : ',
                                fontSize: font16,
                                fontweight: wt500,
                              ),
                              Text_Widget(
                                text: '121',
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
                            text: 'Approved',
                            fontSize: font14,
                            fontweight: wt500,
                            color: greenB315,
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
                const StockTransferContainer_Widget(
                  title: 'Loaded',
                  filledCount: 10,
                  emptyCount: 20,
                  backgroundColor: greenFFBA,
                  items: [
                    {'label': 'Hot & Cool Dispenser', 'count': '3'},
                    {'label': 'Mini Water Dispenser', 'count': '4'},
                    {'label': 'Bottle Rak', 'count': '4'},
                    {'label': '330 ml x 24 Pcs', 'count': '100'},
                  ],
                  icon: CupertinoIcons.arrow_up_circle_fill,
                  color: greenA140,
                ),
                const StockTransferContainer_Widget(
                  title: 'Unloaded',
                  filledCount: 10,
                  emptyCount: 20,
                  backgroundColor: redFD0CA,
                  items: [
                    {'label': 'Hot & Cool Dispenser', 'count': '3'},
                    {'label': 'Mini Water Dispenser', 'count': '4'},
                    {'label': 'Bottle Rak', 'count': '4'},
                    {'label': '330 ml x 24 Pcs', 'count': '100'},
                  ],
                  icon: CupertinoIcons.arrow_down_circle_fill,
                ),
              ],
            ),
          ),
          sizedBoxHT10,
          Container(
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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
                              Text_Widget(
                                text: 'Route : ',
                                fontSize: font16,
                                fontweight: wt500,
                              ),
                              Text_Widget(
                                text: '121',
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
                            text: 'Approved',
                            fontSize: font14,
                            fontweight: wt500,
                            color: greenB315,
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
                const StockTransferContainer_Widget(
                  title: 'Loaded',
                  filledCount: 10,
                  emptyCount: 20,
                  backgroundColor: greenFFBA,
                  items: [
                    {'label': 'Hot & Cool Dispenser', 'count': '3'},
                    {'label': 'Mini Water Dispenser', 'count': '4'},
                    {'label': 'Bottle Rak', 'count': '4'},
                    {'label': '330 ml x 24 Pcs', 'count': '100'},
                  ],
                  icon: CupertinoIcons.arrow_up_circle_fill,
                  color: greenA140,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
