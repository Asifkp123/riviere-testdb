import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/HeadCashierMainProvider.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/headCashierDashboardScreenController.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/head_cashier_controllers.dart';
import 'package:riviere/Modules/Head%20Cashier/views/Corporate%20Customers/widgets/custom_tabs_for_FM.dart';
import 'package:riviere/Modules/Head%20Cashier/views/DashboardScreen/widgets/summerySection.dart';
import 'package:riviere/Modules/Head%20Cashier/views/DashboardScreen/widgets/tableDataForPenalty.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';

class PenaltyDetailScreenForHeadCashier extends StatelessWidget {
  PenaltyDetailScreenForHeadCashier({super.key});

  final List<String> _names = [
    'All',
    'Ariff Muhammed',
    'Aminah Zahra',
    'Khalid Al-Mansoor',
    'Fatima Noor',
  ];

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<HeadCashierDashboardScreenProvider>(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child: Consumer<HeadCashierProvider>(builder: (context, value, child) {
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
                      provider.backToPreviousScreen();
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
                          text: 'Bottle Lost',
                          fontSize: 16,
                          fontweight: wt600,
                          color: black1111,
                        )
                      ],
                    ),
                  ),
                  sizedBoxHT20,
                  // Align(
                  //   alignment: Alignment.centerLeft,
                  //   child: CustomTabBarForFM(
                  //     tabs: _names,
                  //     onTabChanged: (selectedTab) {
                  //       value.selectTab(selectedTab);
                  //     },
                  //   ),
                  // ),
                  Expanded(
                      child: _getContentForSelectedCategory(
                          selectedCategory, context)),
                ],
              ),
            ),
            Consumer<HeadCashierMainProvider>(
              builder: (context,pro,child) {
                return Expanded(
                  flex: 1,
                  child: SummerySectionForHeadCashier(
                    title: "Bottle Lost",
                    amount: pro.totalPenalty.toString(),
                    count: pro.totalPenaltyCount.toString(),
                    iconImg: "assets/finantialManager/penalty.png",
                    themeColor: red70000,
                  ),
                );
              }
            )
          ],
        );
      }),
    );
  }

  Widget _getContentForSelectedCategory(String category, BuildContext context) {
    switch (category) {
      case "All":
        return TableDataForPenaltyForHeadCashier();
      case "Ariff Muhammed":
        return TableDataForPenaltyForHeadCashier();
      case "Aminah Zahra":
        return TableDataForPenaltyForHeadCashier();
      case "Khalid Al-Mansoor":
        return TableDataForPenaltyForHeadCashier();
      case "Fatima Noor":
        return TableDataForPenaltyForHeadCashier();
      default:
        return const Center(child: Text("No Data Available"));
    }
  }
}
