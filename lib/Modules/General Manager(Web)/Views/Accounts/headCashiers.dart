import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/Controllers/finance_manager_controllers.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Accounts/widget/headcashierPage.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Constants/myColors.dart';
import '../../../Branch Manager (web)/views/Accounts/head_cashiers/head_cashiers_tabsubpage.dart';
import '../../../Finance Manager(Web)/views/Corporate Customers/widgets/custom_tabs_for_FM.dart';

class HeadCashiersHomeGM extends StatelessWidget {
  HeadCashiersHomeGM({super.key});
  List<String> locationNames = [
    "All",
    "Abu Dhabi",
    "Dubai",
    "Sharjah",
    "Umm Al Qaiwain",
    "Fujairah",
    "Ajman",
    "Ras Al Khaimah"
  ];

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
        child: SingleChildScrollView(
          child: Consumer<FinanceManagerController>(
              builder: (context, value, child) {
                String selectedCategory = value.selectedTab;
                return Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    sizedBoxHT20,
                    Container(
                      margin: EdgeInsets.symmetric(horizontal: 10),
                      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 15),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(18),
                        color:whiteFFFF,
                        border: Border.all(color: grey9B9B,width: .225),
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              CustomTabBarForFM(
                                tabs: locationNames,
                                onTabChanged: (String) {},
                              ),
                            ],
                          ),
                          _getContentForSelectedCategory(selectedCategory, context),
                        ],
                      ),
                    )

                  ],
                );
              }),
        ),
      ),
    );
  }
}

Widget _getContentForSelectedCategory(String category, BuildContext context) {
  switch (category) {
    case "All":
      return const HeadCashiersPage();
    case "Abu Dhabi":
      return HeadCashiersPage();
    case "Dubai":
      return Center(child: Text('Dubai'));
    case "Sharjah":
      return HeadCashiersPage();
    case "Umm Al Qaiwain":
      return Text('Umm Al Qaiwain');
    case "Fujairah":
      return Text('Fujairah');
    case "Ajman":
      return Text('Ajman');
    case "Ras Al Khaimah":
      return Text('Ras Al Khaimah');
    default:
      return const Center(child: Text("No Data Available"));
  }
}
