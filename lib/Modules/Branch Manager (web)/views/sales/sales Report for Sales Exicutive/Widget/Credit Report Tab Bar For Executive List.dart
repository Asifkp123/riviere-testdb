import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/branchControllers.dart';

import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';
import 'Creditors List Widget For Sales Executive.dart';
import 'Settled List For Sales Executive.dart';

Widget Credit_Report_ListFor_Sales_Executive(BuildContext context, int index) {
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;

  return Consumer<BranchProvider>(builder: (context, branchValue, child) {
    return Container(
      height: height,
      // width: width,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 40, top: 16),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    children: [
                      InkWell(
                        child: Text_Widget(
                          text: 'Creditors',
                          fontSize: branchValue.currentItem == 'Creditors'
                              ? font22
                              : font14,
                          fontweight: wt500,
                        ),
                        onTap: () {
                          branchValue.creditReportScreenTabString('Creditors');
                        },
                      ),
                      if (branchValue.currentItem == 'Creditors')
                        Container(
                          margin: const EdgeInsets.only(top: 4),
                          height: 3,
                          width: 450,
                          color: blue8ED0,
                        ),
                    ],
                  ),
                ),
                sizedBoxWT20,
                Expanded(
                  child: Column(
                    children: [
                      InkWell(
                        child: Text_Widget(
                          text: 'Settled',
                          fontweight: wt500,
                          fontSize: branchValue.currentItem == 'Settled'
                              ? font22
                              : font14,
                        ),
                        onTap: () {
                          branchValue.creditReportScreenTabString('Settled');
                        },
                      ),
                      if (branchValue.currentItem == 'Settled')
                        Container(
                          margin: const EdgeInsets.only(top: 4),
                          height: 3,
                          width: 450,
                          color: blue8ED0,
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // sizedBoxHT20,
          Expanded(
            child: branchValue.currentItem == 'Creditors'
                ? Creditors_ListFor_SalesExecutive(context)
                : branchValue.currentItem == 'Settled'
                    ? Settled_ListFor_SalesExecutive(context)
                    : Center(child: Text("No data")),
          ),
        ],
      ),
    );
  });
}
