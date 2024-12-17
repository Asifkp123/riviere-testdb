import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import '../../../Controllers/finance_manager_controllers.dart';
import '../widgets/custom_tabs_for_FM.dart';
import 'abuDhabi_details_screen.dart';

class CorporateCustomersScreen extends StatelessWidget {
   CorporateCustomersScreen({super.key});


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
      backgroundColor: whiteFFFF,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
        child: Consumer<FinanceManagerController>(
          builder: (context,value,child) {
            String selectedCategory = value.selectedTab;
            return Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: whiteFFFF,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    offset: const Offset(0, 4),
                    blurRadius: 4,
                    spreadRadius: -1,
                  ),
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    offset: const Offset(0, 16),
                    blurRadius: 16,
                    spreadRadius: -2,
                  ),
                ],
              ),
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: CustomTabBarForFM(
                      tabs: _locations,
                      onTabChanged: (selectedTab) {
                        value.selectTab(selectedTab);
                      },
                    ),
                  ),

                  Expanded(child: _getContentForSelectedCategory(selectedCategory, context)),
                ],
              ),
            );
          }
        ),
      ),
    );
  }
   Widget _getContentForSelectedCategory(String category, BuildContext context) {
     switch (category) {
       case "All":
         return Text('All');
       case "Abu Dhabi":
         return buildAbuDhabi(context);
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
