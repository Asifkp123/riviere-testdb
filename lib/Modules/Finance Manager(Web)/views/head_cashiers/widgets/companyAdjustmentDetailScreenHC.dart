import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/Controllers/dashboardScreenController.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/DashboardScreen/widgets/summerySection.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/DashboardScreen/widgets/tableDataForCompanyAdjustment.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Controllers/finance_manager_controllers.dart';
import '../../Corporate Customers/widgets/custom_tabs_for_FM.dart';

class CompanyAdjustmentDetailScreenHC extends StatelessWidget {
  CompanyAdjustmentDetailScreenHC({super.key});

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
                        const Icon(
                          Icons.arrow_back_ios_new,
                          size: 18,
                          color: black1B1F,
                        ),
                        sizedBoxWT10,
                        Text_Widget(
                          text: 'Company Adjustment',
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
                title: "Company Adjustment",
                amount: '1234',
                count: '60',
                iconImg: "assets/finantialManager/companyadjustment.png",
                themeColor: greenC500,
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
        return TableDataForCompanyAdjustment();
      case "Ariff Muhammed":
        return TableDataForCompanyAdjustment();
      case "Aminah Zahra":
        return TableDataForCompanyAdjustment();
      case "Khalid Al-Mansoor":
        return TableDataForCompanyAdjustment();
      case "Fatima Noor":
        return TableDataForCompanyAdjustment();
      default:
        return const Center(child: Text("No Data Available"));
    }
  }
}
