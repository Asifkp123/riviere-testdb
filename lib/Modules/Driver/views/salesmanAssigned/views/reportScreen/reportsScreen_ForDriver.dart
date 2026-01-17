import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Driver/views/salesmanAssigned/views/reportScreen/reportsDashboardScreen_ForDriver.dart';
import 'package:riviere/Modules/Driver/views/salesmanAssigned/views/reportScreen/reportsSalesReportScreen_ForDriver.dart';

import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Providers/MainProvider.dart';
import '../../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../Salesman/controllers/saleReportScreenController.dart';

class ReportScreenForDriver extends StatelessWidget {
  String userId;
    ReportScreenForDriver({super.key,required this.userId});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Reports',
        onBackPressed: () {
          Navigator.pop(context);
        },
        height: height / 12.7,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Consumer2<MainProvider,SaleReportScreenProvider>(
                    builder: (context58,value,provider,child) {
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
                      PrimaryButton_Widget(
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
                            provider.fetchSalesReportForSalesman(userId,firstDate,endDate);
                            provider.resetToToday();
                          }),
                    ],
                  );
                }),
              ),
              Consumer<MainProvider>(builder: (context58, value, child) {
                return value.currentItem == 'Sales Reports'
                    ? ReportsSalesReportScreenForDriver(userId:userId,)
                    : ReportDashboardScreenForDriver(userId: userId,);
              }),
            ],
          ),
        ),
      ),
    );
  }
}






