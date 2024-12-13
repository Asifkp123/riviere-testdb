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
  const SalesReportScreen({super.key, this.showAppBar});
  final bool? showAppBar;
  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: showAppBar == true
          ? Appbar_Widget(
              title: "Sales Report",
              fontSize: 16,
            )
          : null,
      backgroundColor: whiteF7F7,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 10),
              child: Consumer<SaleReportScreenController>(
                  builder: (context, provider, child) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ContainerButton_Widget(
                      label: 'Dashboard',
                      fontweight: wt400,
                      fontSize: font14,
                      borderRadius: 8,
                      height: 40,
                      width: width / 3.45,
                      backgroundColor: provider.selectedCategory == 'Dashboard'
                          ? blue3F9D
                          : whiteFFFF,
                      labelColor: provider.selectedCategory == 'Dashboard'
                          ? whiteFFFF
                          : grey5454,
                      onPressed: () => provider.selectCategory('Dashboard'),
                    ),
                    ContainerButton_Widget(
                      label: 'Sales Reports',
                      fontweight: wt400,
                      fontSize: font14,
                      borderRadius: 8,
                      height: 40,
                      width: width / 3.45,
                      backgroundColor:
                          provider.selectedCategory == 'Sales Reports'
                              ? blue3F9D
                              : whiteFFFF,
                      labelColor: provider.selectedCategory == 'Sales Reports'
                          ? whiteFFFF
                          : grey5454,
                      onPressed: () => provider.selectCategory('Sales Reports'),
                    ),
                    ContainerButton_Widget(
                      label: 'Credit Report',
                      fontweight: wt400,
                      fontSize: font14,
                      borderRadius: 8,
                      height: 40,
                      width: width / 3.45,
                      backgroundColor:
                          provider.selectedCategory == 'Credit Report'
                              ? blue3F9D
                              : whiteFFFF,
                      labelColor: provider.selectedCategory == 'Credit Report'
                          ? whiteFFFF
                          : grey5454,
                      onPressed: () => provider.selectCategory('Credit Report'),
                    ),
                  ],
                );
              }),
            ),
            Consumer<SaleReportScreenController>(
                builder: (context, provider, child) {
              switch (provider.selectedCategory) {
                case 'Dashboard':
                  return salesReport_dashboardScreen();
                case 'Sales Reports':
                  return salesReports_salesReportScreen();
                case 'Credit Report':
                  return salesReport_creditReportScreen();
                default:
                  return const Center(child: Text('Invalid Selection'));
              }
            }),
          ],
        ),
      ),
    );
  }
}
