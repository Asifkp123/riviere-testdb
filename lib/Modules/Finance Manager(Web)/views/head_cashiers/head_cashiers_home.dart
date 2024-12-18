import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/Controllers/finance_manager_controllers.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../Corporate Customers/views/abuDhabi_details_screen.dart';
import '../Corporate Customers/widgets/custom_tabs_for_FM.dart';
import 'head_cashiers_tabsubpage.dart';

class HeadCashiersHome extends StatelessWidget {
   HeadCashiersHome({super.key});
  List<String> locationNames=[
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
    var height =MediaQuery.of(context).size.height;
    var width =MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 10),
        child: SingleChildScrollView(
          child: Consumer<FinanceManagerController>(
              builder: (context,value,child) {
                String selectedCategory = value.selectedTab;
              return Column(crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text_Widget(text:"Head Cashiers", fontSize: 24,fontweight: FontWeight.w500,),
                  sizedBoxHT20,
                  CustomTabBarForFM(tabs: locationNames, onTabChanged: (String ) {},),
                  _getContentForSelectedCategory(selectedCategory, context),
                ],
              );
            }
          ),
        ),
      ),
    );
  }
}
Widget _getContentForSelectedCategory(String category, BuildContext context) {
  switch (category) {
    case "All":
      return const HeadCashiersTabsubpage();
    case "Abu Dhabi":
      return Text('Abu dhabi');
    case "Dubai":
      return Text('Dubai');
    case "Sharjah":
      return Text('Sharjah');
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

