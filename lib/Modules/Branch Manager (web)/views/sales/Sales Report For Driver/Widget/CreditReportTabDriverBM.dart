import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/branchControllers.dart';

import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';
import 'CreditorsListDriverBM.dart';
import 'SettledListDriverBM.dart';

Widget Credit_Reportt_Tab_Driver_BM(BuildContext context, int index) {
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
                          fontSize: branchValue.currentSalesReportDriverBmTab ==
                                  'Creditors'
                              ? font22
                              : font14,
                          fontweight: wt500,
                        ),
                        onTap: () {
                          branchValue.updateSalesReportDriverBmTab('Creditors');
                        },
                      ),
                      if (branchValue.currentSalesReportDriverBmTab ==
                          'Creditors')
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
                          fontSize: branchValue.currentSalesReportDriverBmTab ==
                                  'Settled'
                              ? font22
                              : font14,
                        ),
                        onTap: () {
                          branchValue.updateSalesReportDriverBmTab('Settled');
                        },
                      ),
                      if (branchValue.currentSalesReportDriverBmTab ==
                          'Settled')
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
            child: branchValue.currentSalesReportDriverBmTab == 'Creditors'
                ? Creditors_ListFor_Driver_BM(context)
                : branchValue.currentSalesReportDriverBmTab == 'Settled'
                    ? Settled_ListFor_Driver_BM(context)
                    : Center(child: Text("No data")),
          ),
        ],
      ),
    );
  });
}
