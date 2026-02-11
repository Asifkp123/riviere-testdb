import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Modules/Sales%20Executive/views/salesReportScreen/reportDashboard_Screen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/salesReportScreen/reportSalesReport_Screen.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';

class ReportScreen extends StatelessWidget {
  String userId,regionId,fromWhere;
   ReportScreen({super.key,required this.userId,required this.regionId,required this.fromWhere});

  @override
  Widget build(BuildContext context) {
    print("User ID in Report Screen: $userId");
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: fromWhere=="SALES_MANAGER"?Appbar_Widget(
        title: "Reports",
        fontSize: 16,
        fontWeight: wt600,
      ):null,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Consumer<MainProvider>(builder: (context81, value, child) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    PrimaryButton_Widget(
                        text: 'Dashboard',
                        fontweight: wt400,
                        shapeBorder: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14)),
                        height: 45,
                        width: width / 2.2,
                        backgroundColor: value.currentItem == 'Dashboard'
                            ? blue3F9D
                            : whiteFFFF,
                        textColor: value.currentItem == 'Dashboard'
                            ? whiteFFFF
                            : grey5454,
                        onPressed: () {
                          value.updateString('Dashboard');
                        }),
                    Consumer<SalesExecutiveProvider>(
                      builder: (context23,saleExPro,child) {
                        return PrimaryButton_Widget(
                            text: 'Sales Reports',
                            fontweight: wt400,
                            shapeBorder: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14)),
                            height: 45,
                            width: width / 2.2,
                            backgroundColor: value.currentItem == 'Sales Reports'
                                ? blue3F9D
                                : whiteFFFF,
                            textColor: value.currentItem == 'Sales Reports'
                                ? whiteFFFF
                                : grey5454,
                            onPressed: () {
                              value.updateString('Sales Reports');
                              DateTime day = DateTime.now();
                              DateTime firstDate = DateTime(day.year, day.month, day.day);
                              DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                              saleExPro.fetchSalesReportForSe(userId,firstDate,endDate);
                              saleExPro.resetToToday();
                            });
                      }
                    )
                  ],
                );
              }),
            ),
            Consumer<MainProvider>(builder: (context55, value, child) {
              return value.currentItem == 'Dashboard'
                  ?  ReportDashboard_Screen(userId: userId, regionId: regionId,)
                  :  ReportSalesReport_Screen(userId: userId,);
            }),
          ],
        ),
      ),
    );
  }
}
