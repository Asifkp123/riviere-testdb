import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/SalesManager/views/SalesManScreen/Widgets/salesReport_SalesReportScreenSalesman.dart';
import 'package:riviere/Modules/SalesManager/views/SalesManScreen/Widgets/salesmanReportDashboard.dart';
import 'package:riviere/Modules/SalesManager/views/SalesManScreen/Widgets/settlementReports_CreditForReportScreen.dart';
import 'package:riviere/Modules/Salesman/controllers/saleReportScreenController.dart';
import 'package:riviere/Modules/Salesman/views/salesReportScreen.dart/salesReport_creditReportScreen.dart';
import 'package:riviere/Modules/Salesman/views/salesReportScreen.dart/salesReport_dashboardScreen.dart';
import 'package:riviere/Modules/Salesman/views/salesReportScreen.dart/salesReports_salesReportScreen.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/containerButton_Widget.dart';

class ReportForSalesman_ForSalesManager extends StatelessWidget {
  const ReportForSalesman_ForSalesManager({super.key});
  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Reports',
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 10),
              child: Consumer<SaleReportScreenController>(
                  builder: (context, provider, child) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween, // Ensure even spacing
                  children: [
                    Expanded(
                      child: ContainerButton_Widget(
                        label: 'Dashboard',
                        fontweight: wt400,
                        fontSize: font14,
                        borderRadius: 8,
                        backgroundColor: provider.selectedCategory == 'Dashboard'
                            ? blue3F9D
                            : whiteFFFF,
                        labelColor: provider.selectedCategory == 'Dashboard'
                            ? whiteFFFF
                            : grey5454,
                        onPressed: () => provider.selectCategory('Dashboard'),
                      ),
                    ),
                    sizedBoxWT5,
                    Expanded(
                      child: ContainerButton_Widget(
                        label: 'Sales Reports',
                        fontweight: wt400,
                        fontSize: font14,
                        borderRadius: 8,
                        backgroundColor: provider.selectedCategory == 'Sales Reports'
                            ? blue3F9D
                            : whiteFFFF,
                        labelColor: provider.selectedCategory == 'Sales Reports'
                            ? whiteFFFF
                            : grey5454,
                        onPressed: () => provider.selectCategory('Sales Reports'),
                      ),
                    ),
                    sizedBoxWT5,
                    Expanded(
                      child: ContainerButton_Widget(
                        label: 'Credit Settlement',
                        fontweight: wt400,
                        fontSize: font14,
                        borderRadius: 8,
                        backgroundColor: provider.selectedCategory == 'Credit Settlement'
                            ? blue3F9D
                            : whiteFFFF,
                        labelColor: provider.selectedCategory == 'Credit Settlement'
                            ? whiteFFFF
                            : grey5454,
                        onPressed: () => provider.selectCategory('Credit Settlement'),
                      ),
                    ),
                  ],
                );
              }),
            ),
            Consumer<SaleReportScreenController>(
                builder: (context, provider, child) {
              switch (provider.selectedCategory) {
                case 'Dashboard':
                  return const salesmanReportDashboard();
                case 'Sales Reports':
                  return salesReport_SalesReportScreenSalesman();
                case 'Credit Settlement':
                  return settlementReports_CreditForReportScreen();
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
