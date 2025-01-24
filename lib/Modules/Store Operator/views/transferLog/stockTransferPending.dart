import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/my_functions.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/containerWidgets/stockTransferContainer_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../stockTransfer1_ForStoreOperator.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/my_functions.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/containerWidgets/stockTransferContainer_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../stockTransfer1_ForStoreOperator.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/my_functions.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/containerWidgets/stockTransferContainer_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../stockTransfer1_ForStoreOperator.dart';

class StockTransferPending_storeOperator extends StatelessWidget {
  const StockTransferPending_storeOperator({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    // Fixed list of values for loaded and unloaded status
    List<String> sectionsToShow = ["unloaded","loaded and Unloaded", "loaded", "unloaded",];

    return SingleChildScrollView(
      child: Column(
        children: [
          ListView.separated(
            shrinkWrap: true,
            physics: const ScrollPhysics(),
            itemBuilder: (context, index) {
              String section = sectionsToShow[index];

              return Container(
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
                child: InkWell(
                  onTap: () {
                    callNext( stockTransfer1_ForStoreOperator(section: section,), context);
                  },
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
                      // Check the section type and show appropriate container
                      if (section == "loaded and Unloaded")
                        Column(
                          children: [
                            // Show "Loaded" section
                            const StockTransferContainer_Widget(
                              title: 'Loaded',
                              filledCount: 10,
                              emptyCount: 0,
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
                            // Show "Unloaded" section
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
                      if (section == "loaded")
                        const StockTransferContainer_Widget(
                          title: 'Loaded',
                          filledCount: 10,
                          emptyCount: 0,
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
                      if (section == "unloaded")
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
              );
            },
            separatorBuilder: (context, index) {
              return sizedBoxHT5;
            },
            itemCount: sectionsToShow.length,  // The number of sections to display
          ),
          sizedBoxHT10,
        ],
      ),
    );
  }
}

