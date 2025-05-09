import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Cashier(Web)/Views/cashier_settlementreport.dart';

import '../../../../Constants/fontWeights.dart';
import '../../../../Providers/MainProvider.dart';
import '../../Controllers/head_cashier_controllers.dart';
import 'headCashierSettlementReport.dart';

class HeadCashierSettlementTab extends StatelessWidget {
  const HeadCashierSettlementTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<HeadCashierProvider>(builder: (context, value, child) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // CustomTabBarForFM(
          //   tabs: _locations,
          //   onTabChanged: (selectedTab) {},
          // ),
          FinanceSettlementReport(context),
        ],
      );
    });
  }

}

Widget FinanceSettlementReport(BuildContext context) {
  ScrollController verticalScrollCT = ScrollController();

  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  return Expanded(
    child: Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: 15,
        ),
        child: Column(
          children: [
            Flexible(
              fit: FlexFit.tight,
              child: Container(
                height: height / 1.2,
                // width: width,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: Colors.white,
                ),
                child: Column(
                  children: [
                    Flexible(
                      fit: FlexFit.tight,
                      child: Consumer<MainProvider>(
                          builder: (context, val, child) {
                        return HeadCashierSettlementReport();
                      }),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
