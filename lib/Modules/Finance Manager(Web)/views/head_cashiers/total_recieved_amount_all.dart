import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/head_cashiers/total_recieved_amount_screen.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../Controllers/finance_manager_controllers.dart';
import '../Corporate Customers/widgets/custom_tabs_for_FM.dart';

class TotalRecievedAmountAll extends StatelessWidget {
   TotalRecievedAmountAll({super.key});
  final List<String> _names = [
    'All',
    'Ariff Muhammed',
    'Zainul Abidin',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
        child: Consumer<FinanceManagerController>(
            builder: (context,value,child) {
              String selectedCategory = value.selectedTab;
              return Column(
                children: [
                  Row(
                    children: [
                      const Icon(Icons.arrow_back_ios_new,size: 18,color: black1B1F,),
                      sizedBoxWT10,
                      Text_Widget(text: 'Total Received Amount', fontSize: 16,fontweight: wt600,color: black1111,)
                    ],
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
                  Expanded(child: _getContentForSelectedCategory(selectedCategory, context)),
                ],
              );
            }
        ),
      ),
    );
  }
  Widget _getContentForSelectedCategory(String category, BuildContext context) {
    switch (category) {
      case "All":
        return TotalRecievedAmountScreen();
      case "Ariff Muhammed":
        return Text('Ariff Muhammed');
      case "Zainul Abidin":
        return Text('Zainul Abidin');
      default:
        return const Center(child: Text("No Data Available"));
    }
  }
}