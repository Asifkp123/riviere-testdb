import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Modules/Salesman/controllers/saleReportScreenController.dart';
import 'package:riviere/Modules/Salesman/views/salesReportScreen.dart/salesReport_creditReportScreen.dart';
import 'package:riviere/Modules/Salesman/views/salesReportScreen.dart/salesReport_dashboardScreen.dart';
import 'package:riviere/Modules/Salesman/views/salesReportScreen.dart/salesReports_salesReportScreen.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/containerButton_Widget.dart';

import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';

class SalesReportScreen extends StatelessWidget {
  String userId,route,fromWhere;
   SalesReportScreen({super.key, this.showAppBar,required this.userId,required this.route,required this.fromWhere});
  final bool? showAppBar;
  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: fromWhere == "SALES_MANAGER"
          ? const Appbar_Widget(
              title: "Sales Report",
              fontSize: 16,
            )
          : null,
      backgroundColor: whiteF7F7,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 5),
                child: Consumer<SaleReportScreenProvider>(
                    builder: (context45, provider, child) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Expanded(
                          flex: 1,
                          child: ContainerButton_Widget(
                            label: 'Dashboard',
                            fontweight: wt400,
                            fontSize: font14,
                            borderRadius: 8,
                            height: 40,
                            // width: width / 3.45,
                            backgroundColor: provider.selectedCategory == 'Dashboard'
                                ? blue3F9D
                                : whiteFFFF,
                            labelColor: provider.selectedCategory == 'Dashboard'
                                ? whiteFFFF
                                : grey5454,
                            onPressed: () => provider.selectCategory('Dashboard'),
                          ),
                        ),
                        const SizedBox(width: 10,),
                        Expanded(
                          flex: 1,
                          child: ContainerButton_Widget(
                            label: 'Sales Reports',
                            fontweight: wt400,
                            fontSize: font14,
                            borderRadius: 8,
                            height: 40,
                            // width: width / 3.45,
                            backgroundColor:
                                provider.selectedCategory == 'Sales Reports'
                                    ? blue3F9D
                                    : whiteFFFF,
                            labelColor: provider.selectedCategory == 'Sales Reports'
                                ? whiteFFFF
                                : grey5454,
                            onPressed: () {
                              provider.selectCategory('Sales Reports');
                          DateTime day = DateTime.now();
                          DateTime firstDate = DateTime(day.year, day.month, day.day);
                          DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                              provider.fetchSalesReportForSalesman(userId,firstDate,endDate);
                              provider.resetToToday();
                          }
                          ),
                        ),
                        // ContainerButton_Widget(
                        //   label: 'Credit Report',
                        //   fontweight: wt400,
                        //   fontSize: font14,
                        //   borderRadius: 8,
                        //   height: 40,
                        //   width: width / 3.45,
                        //   backgroundColor:
                        //       provider.selectedCategory == 'Credit Report'
                        //           ? blue3F9D
                        //           : whiteFFFF,
                        //   labelColor: provider.selectedCategory == 'Credit Report'
                        //       ? whiteFFFF
                        //       : grey5454,
                        //   onPressed: () {
                        //     DateTime day = DateTime.now();
                        //     DateTime firstDate = DateTime(day.year, day.month, day.day);
                        //     DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                        //     provider.selectCategory('Credit Report');
                        //     provider.fetchCreditReportForSalesman(userId,firstDate,endDate);
                        // }
                        // ),
                      ],
                    ),
                  );
                }),
              ),
              Consumer<SaleReportScreenProvider>(
                  builder: (context56, provider, child) {
                switch (provider.selectedCategory) {
                  case 'Dashboard':
                    return salesReport_dashboardScreen(route: route, userId: userId, fromWhere: fromWhere,);
                  case 'Sales Reports':
                    return SalesReportForSalesMan(userId: userId,);
                  case 'Credit Report':
                    return CreditReportScreenForSalesMan();
                  default:
                    return const Center(child: Text('Invalid Selection'));
                }
              }),
            ],
          ),
        ),
      ),
    );
  }
}
