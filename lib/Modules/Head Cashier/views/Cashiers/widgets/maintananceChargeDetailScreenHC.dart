import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';

import 'package:riviere/Modules/Head%20Cashier/Controllers/headCashierDashboardScreenController.dart';
import 'package:riviere/Modules/Head%20Cashier/views/Cashiers/widgets/tableDataForMaintenanceChargeCashierForHeadCashier.dart';
import 'package:riviere/Modules/Head%20Cashier/views/Corporate%20Customers/widgets/custom_tabs_for_FM.dart';
import 'package:riviere/Modules/Head%20Cashier/views/DashboardScreen/views/tableData.dart';
import 'package:riviere/Modules/Head%20Cashier/views/DashboardScreen/widgets/summerySection.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Controllers/head_cashier_controllers.dart';

class MaintenanceChargeDetailScreenCashierForHeadCashier
    extends StatelessWidget {
  MaintenanceChargeDetailScreenCashierForHeadCashier({super.key});

  final List<String> _names = [
    'All',
    '101',
    '102',
    '103',
    '104',
  ];

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<HeadCashierDashboardScreenController>(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child: Consumer<HeadCashierController>(builder: (context, value, child) {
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
              child: SummerySectionForHeadCashier(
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
        return TableDataForMaintenanceChargeCashierForHeadCashier();
      case "101":
        return TableDataForMaintenanceChargeCashierForHeadCashier();
      case "102":
        return TableDataForMaintenanceChargeCashierForHeadCashier();
      case "103":
        return TableDataForMaintenanceChargeCashierForHeadCashier();
      case "104":
        return TableDataForMaintenanceChargeCashierForHeadCashier();
      default:
        return const Center(child: Text("No Data Available"));
    }
  }
}
