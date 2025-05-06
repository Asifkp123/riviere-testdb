import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/head_cashier_controllers.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../Controllers/HeadCashierMainProvider.dart';
import 'cashiers_tabsubpage.dart';

class CashiersHome extends StatelessWidget {
  CashiersHome({super.key});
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
    int itemCount = 6;
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      child: SingleChildScrollView(
        child: Consumer<HeadCashierMainProvider>(builder: (context, value, child) {
          // String selectedCategory = value.selectedTab;
          return Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Text_Widget(
                    text: "Cashiers",
                    fontSize: 24,
                    fontweight: FontWeight.w500,
                  ),
                  sizedBoxWT15,
                  Container(
                    height: 40,
                    width: 40,
                    decoration: BoxDecoration(
                        color: blueF3FF,
                        borderRadius: BorderRadius.circular(10)),
                    child: Center(
                      child: Text_Widget(
                        text:value.headCashierList.length.toString(),
                        fontSize: 24,
                        fontweight: wt600,
                        color: blue3F9D,
                      ),
                    ),
                  )
                ],
              ),

              // CustomTabBarForFM(
              //   tabs: locationNames,
              //   onTabChanged: (String) {},
              // ),
              CashiersTabsubpage(

                // itemCount: itemCount,,,
              )
              // _getContentForSelectedCategory(selectedCategory, context),
            ],
          );
        }),
      ),
    );
  }
}

// Widget _getContentForSelectedCategory(String category, BuildContext context) {
//   switch (category) {
//     case "All":
//       return const CashiersTabsubpage();
//     case "Abu Dhabi":
//       return CashiersTabsubpage();
//     case "Dubai":
//       return Center(child: Text('Dubai'));
//     case "Sharjah":
//       return CashiersTabsubpage();
//     case "Umm Al Qaiwain":
//       return Text('Umm Al Qaiwain');
//     case "Fujairah":
//       return Text('Fujairah');
//     case "Ajman":
//       return Text('Ajman');
//     case "Ras Al Khaimah":
//       return Text('Ras Al Khaimah');
//     default:
//       return const Center(child: Text("No Data Available"));
//   }
// }
