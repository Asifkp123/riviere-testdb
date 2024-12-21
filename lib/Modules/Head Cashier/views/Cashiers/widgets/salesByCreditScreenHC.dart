import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';

import 'package:riviere/Modules/Head%20Cashier/views/Cashiers/widgets/tableDataForSalesByCreditHC.dart';
import 'package:riviere/Modules/Head%20Cashier/views/DashboardScreen/widgets/summerySection.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Controllers/headCashierDashboardScreenController.dart';
import '../../../Controllers/head_cashier_controllers.dart';
import '../../Corporate Customers/widgets/custom_tabs_for_FM.dart';

class SalesByCreditDetailScreenCashierForHeadCashier extends StatelessWidget {
  SalesByCreditDetailScreenCashierForHeadCashier({super.key});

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
                          text: 'Sales BY Credit',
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
              child: SummerySectionForHeadCashier(
                title: "Sales By Credit",
                amount: '1234',
                count: '60',
                iconImg: "assets/finantialManager/salesbycredit.png",
                themeColor: blueAFC2,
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
        return TableDataForSalesByCreditCashierForHeadCashier();
      case "Ariff Muhammed":
        return TableDataForSalesByCreditCashierForHeadCashier();
      case "Aminah Zahra":
        return TableDataForSalesByCreditCashierForHeadCashier();
      case "Khalid Al-Mansoor":
        return TableDataForSalesByCreditCashierForHeadCashier();
      case "Fatima Noor":
        return TableDataForSalesByCreditCashierForHeadCashier();
      default:
        return const Center(child: Text("No Data Available"));
    }
  }
}
