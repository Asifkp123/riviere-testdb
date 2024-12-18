import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/Controllers/dashboardScreenController.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/Controllers/finance_manager_controllers.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/DashboardScreen/views/tableData.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../Corporate Customers/widgets/custom_tabs_for_FM.dart';

class SalesByCardForFM extends StatelessWidget {
  SalesByCardForFM({super.key});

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
        return Column(
          children: [
            InkWell(
              onTap: () {
                provider.backToPreviousScreen();
              },
              child: Row(
                children: [
                  const Icon(
                    Icons.arrow_back_ios_new,
                    size: 18,
                    color: black1B1F,
                  ),
                  sizedBoxWT10,
                  Text_Widget(
                    text: 'Sales By Card',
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
                child:
                    _getContentForSelectedCategory(selectedCategory, context)),
          ],
        );
      }),
    );
  }

  Widget _getContentForSelectedCategory(String category, BuildContext context) {
    switch (category) {
      case "All":
        return const TableData();
      case "Ariff Muhammed":
        return Text('Ariff Muhammed');
      case "Aminah Zahra":
        return Text('Aminah Zahra');
      case "Khalid Al-Mansoor":
        return Text('Khalid Al-Mansoor');
      case "Fatima Noor":
        return Text('Fatima Noor');
      default:
        return const Center(child: Text("No Data Available"));
    }
  }
}
