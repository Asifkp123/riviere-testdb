import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/Controllers/dashboardScreenController.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/Corporate%20Customers/widgets/custom_tabs_for_FM.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/DashboardScreen/views/tableData.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/DashboardScreen/widgets/summerySection.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/head_cashiers/widgets/tableDataForMaintenanceChargeHC.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Controllers/finance_manager_controllers.dart';

class MaintenanceChargeDetailScreenHC extends StatelessWidget {
  MaintenanceChargeDetailScreenHC({super.key});

  final List<String> _names = [
    'All',
    'Ariff Muhammed',
    'Aminah Zahra',
    'Khalid Al-Mansoor',
    'Fatima Noor',
  ];

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenController>(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child:
          Consumer<FinanceManagerController>(builder: (context, value, child) {
        String selectedCategory = value.selectedTab;
        return Row(
          children: [
            Expanded(
              flex: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  InkWell(
                    onTap: () {
                      provider.backToPreviousHeadCashierInfoScreen();
                    },
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.arrow_back_ios_new,
                          size: 18,
                          color: black1B1F,
                        ),
                        sizedBoxWT10,
                        Text_Widget(
                          text: 'Maintenance Charge',
                          fontSize: 16,
                          fontweight: wt600,
                          color: black1111,
                        )
                      ],
                    ),
                  ),
                  sizedBoxHT20,
                  Align(
                    alignment: Alignment.centerLeft,
                    child: CustomTabBarForFM(
                      tabs: _names,
                      onTabChanged: (selectedTab) {
                        value.selectTab(selectedTab);
                      },
                    ),
                  ),
                  Expanded(
                      child: _getContentForSelectedCategory(
                          selectedCategory, context)),
                ],
              ),
            ),
            Expanded(
              flex: 1,
              child: SummerySection(
                title: "Maintenance Charge",
                amount: '1234',
                count: '60',
                iconImg: "assets/finantialManager/maintenancecharge.png",
                themeColor: greenA500,
              ),
            )
          ],
        );
      }),
    );
  }

  Widget _getContentForSelectedCategory(String category, BuildContext context) {
    switch (category) {
      case "All":
        return TableDataForMaintenanceChargeHC();
      case "Ariff Muhammed":
        return TableDataForMaintenanceChargeHC();
      case "Aminah Zahra":
        return TableDataForMaintenanceChargeHC();
      case "Khalid Al-Mansoor":
        return TableDataForMaintenanceChargeHC();
      case "Fatima Noor":
        return TableDataForMaintenanceChargeHC();
      default:
        return const Center(child: Text("No Data Available"));
    }
  }
}
