import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';

import 'package:riviere/Modules/Head%20Cashier/Controllers/headCashierDashboardScreenController.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/head_cashier_controllers.dart';
import 'package:riviere/Modules/Head%20Cashier/views/Cashiers/widgets/tableDataForSalesByCardHC.dart';
import 'package:riviere/Modules/Head%20Cashier/views/DashboardScreen/widgets/summerySection.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../Corporate Customers/widgets/custom_tabs_for_FM.dart';

class SalesByCardDetailScreenForCashierForHeadCashier extends StatelessWidget {
  SalesByCardDetailScreenForCashierForHeadCashier({super.key});

  final List<String> _names = [
    'All',
    'Ariff Muhammed',
    'Aminah Zahra',
    'Khalid Al-Mansoor',
    'Fatima Noor',
  ];

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<HeadCashierDashboardScreenController>(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child:
          Consumer<HeadCashierController>(builder: (context, value, child) {
        String selectedCategory = value.selectedTab;
        return Row(
          children: [
            Expanded(
              flex: 3,
              child: Column(
                children: [
                  InkWell(
                    onTap: () {
                      provider.backToPreviousHeadCashierInfoScreen();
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
                      child: _getContentForSelectedCategory(
                          selectedCategory, context)),
                ],
              ),
            ),
            Expanded(
              flex: 1,
              child: const SummerySectionForHeadCashier(
                title: "Sales By Card",
                amount: '1234',
                count: '60',
                iconImg: "assets/finantialManager/salesbycard.png",
                themeColor: green7100,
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
        return TableDataForSalesByCardCashierForHeadCashier();
      case "Ariff Muhammed":
        return TableDataForSalesByCardCashierForHeadCashier();
      case "Aminah Zahra":
        return TableDataForSalesByCardCashierForHeadCashier();
      case "Khalid Al-Mansoor":
        return TableDataForSalesByCardCashierForHeadCashier();
      case "Fatima Noor":
        return TableDataForSalesByCardCashierForHeadCashier();
      default:
        return const Center(child: Text("No Data Available"));
    }
  }
}
