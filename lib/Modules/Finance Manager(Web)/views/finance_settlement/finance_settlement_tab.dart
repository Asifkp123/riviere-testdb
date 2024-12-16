import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Providers/MainProvider.dart';

import '../../Controllers/finance_manager_controllers.dart';
import '../Corporate Customers/widgets/custom_tabs_for_FM.dart';
import '../finance_settlement_report.dart';

class FinanceSettlementTab extends StatelessWidget {
   FinanceSettlementTab({super.key});

  final List<String> _locations = [
    'All',
    'Abu Dhabi',
    'Dubai',
    'Sharjah',
    'Umm Al Qaiwain',
    'Fujairah',
    'Ajman',
    'Ras Al Khaimah'
  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(
        body: Consumer<FinanceManagerController>(
          builder: (context,value,child) {
            String selectedCategory = value.selectedTab;
            return Column(
                  children: [
            CustomTabBarForFM(
              tabs: _locations,
              onTabChanged: (selectedTab) {

              },
            ),
            _getContentForSelectedCategory(selectedCategory, context),
                  ],
                );
          }
        ));
  }
   Widget _getContentForSelectedCategory(String category, BuildContext context) {
     switch (category) {
       case "All":
         return Text('All');
       case "Abu Dhabi":
         return FinanceSettlementReport();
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

}
