import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/branchControllers.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Controllers/generalcontroller.dart';
import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';
import 'Creditors_ListFor_SalseMen_GM.dart';
import 'Settled_ListFor_SalesMen_GM.dart';

Widget Credit_Reportt_Tab_SalseMen_GM(BuildContext context, int index) {
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;

  return Consumer<GeneralProvider>(builder: (context, generalValue, child) {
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
                              generalValue.currentSalesReportSalesMenTabGM ==
                                      'Creditors'
                                  ? font22
                                  : font14,
                          fontweight: wt500,
                        ),
                        onTap: () {
                          generalValue
                              .updateSalesReportSalesMenTab('Creditors');
                        },
                      ),
                      if (generalValue.currentSalesReportSalesMenTabGM ==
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
                          fontSize:
                              generalValue.currentSalesReportSalesMenTabGM ==
                                      'Settled'
                                  ? font22
                                  : font14,
                        ),
                        onTap: () {
                          generalValue.updateSalesReportSalesMenTab('Settled');
                        },
                      ),
                      if (generalValue.currentSalesReportSalesMenTabGM ==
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
            child: generalValue.currentSalesReportSalesMenTabGM == 'Creditors'
                ? Creditors_ListFor_SalesMen_GM(context)
                : generalValue.currentSalesReportSalesMenTabGM == 'Settled'
                    ? Settled_ListFor_SalesMen_GM(context)
                    : Center(child: Text("No data")),
          ),
        ],
      ),
    );
  });
}
