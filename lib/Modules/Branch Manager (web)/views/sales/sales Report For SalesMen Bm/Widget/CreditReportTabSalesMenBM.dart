import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/branchControllers.dart';

import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';
import 'CreditorsListSalesMenBM.dart';
import 'SettledListSalseMenBM.dart';

Widget Credit_Reportt_Tab_SalesMen_BM(BuildContext context, int index) {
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
                          fontSize:
                              branchValue.currentSalesMenBMTab == 'Creditors'
                                  ? font22
                                  : font14,
                          fontweight: wt500,
                        ),
                        onTap: () {
                          branchValue.updateSalesMenBMTab('Creditors');
                        },
                      ),
                      if (branchValue.currentSalesMenBMTab == 'Creditors')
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
                          fontSize:
                              branchValue.currentSalesMenBMTab == 'Settled'
                                  ? font22
                                  : font14,
                        ),
                        onTap: () {
                          branchValue.updateSalesMenBMTab('Settled');
                        },
                      ),
                      if (branchValue.currentSalesMenBMTab == 'Settled')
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
            child: branchValue.currentSalesMenBMTab == 'Creditors'
                ? Creditors_ListFor_SalesMen_BM(context)
                : branchValue.currentSalesMenBMTab == 'Settled'
                    ? Settled_ListFor_SalesMen_BM(context)
                    : Center(child: Text("No data")),
          ),
        ],
      ),
    );
  });
}
