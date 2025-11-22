import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/HeadCashierMainProvider.dart';
import 'package:riviere/Modules/Head%20Cashier/views/Corporate%20Customers/widgets/custom_tabs_for_FM.dart';
import 'package:riviere/Modules/Head%20Cashier/views/DashboardScreen/widgets/summerySection.dart';
import 'package:riviere/Modules/Head%20Cashier/views/DashboardScreen/widgets/tableDataForSalesByCash.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Controllers/headCashierDashboardScreenController.dart';
import '../../../Controllers/head_cashier_controllers.dart';

class SalesByCashDetailScreenForHeadCashier extends StatelessWidget {
  SalesByCashDetailScreenForHeadCashier({super.key});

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
        return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              flex: 4,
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
                          text: 'Sales By Cash',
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
              builder: (context,cashierPro,child) {
                return Expanded(
                  flex: 1,
                  child: SummerySectionForHeadCashier(
                    title: "Sales By Cash",
                    amount: cashierPro.totalSalesByCashAmount.toString(),
                    count: cashierPro.totalSalesByCashAmountCount.toString(),
                    iconImg: "assets/finantialManager/salesbycash.png",
                    themeColor: orange770A,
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
        return TableDataForSalesByCashForHeadCashier();
      case "Ariff Muhammed":
        return TableDataForSalesByCashForHeadCashier();
      case "Aminah Zahra":
        return TableDataForSalesByCashForHeadCashier();
      case "Khalid Al-Mansoor":
        return TableDataForSalesByCashForHeadCashier();
      case "Fatima Noor":
        return TableDataForSalesByCashForHeadCashier();
      default:
        return const Center(child: Text("No Data Available"));
    }
  }
}
