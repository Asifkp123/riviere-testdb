import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/dashboardScreenControllerForBM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/DashboardScreen/widgets/custom_tabs_for_BM.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import 'head_cashiers_tabsubpage.dart';

class HeadCashiersHome extends StatelessWidget {
  HeadCashiersHome({super.key});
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
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      child: SingleChildScrollView(
        child: Consumer<DashboardScreenControllerForBM>(
            builder: (context, value, child) {
          String selectedCategory = value.selectedTab;
          return Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text_Widget(
                text: "Head Cashiers",
                fontSize: 24,
                fontweight: FontWeight.w500,
              ),
              sizedBoxHT20,
              CustomTabBarForBM(
                tabs: locationNames,
                onTabChanged: (String) {},
              ),
              _getContentForSelectedCategory(selectedCategory, context),
            ],
          );
        }),
      ),
    );
  }
}

Widget _getContentForSelectedCategory(String category, BuildContext context) {
  switch (category) {
    case "All":
      return const HeadCashiersTabsubpage();
    case "Abu Dhabi":
      return HeadCashiersTabsubpage();
    case "Dubai":
      return Center(child: Text('Dubai'));
    case "Sharjah":
      return HeadCashiersTabsubpage();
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
