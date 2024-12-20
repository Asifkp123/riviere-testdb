import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/headCashierDashboardScreenController.dart';
import 'package:riviere/Modules/Head%20Cashier/views/Corporate%20Customers/views/abuDhabi_details_screen.dart';
import 'package:riviere/Modules/Head%20Cashier/views/Corporate%20Customers/views/requestsList.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../Controllers/head_cashier_controllers.dart';
import '../widgets/custom_tabs_for_FM.dart';

class CorporateCustomersRequestListScreen extends StatelessWidget {
  CorporateCustomersRequestListScreen({super.key});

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
    final provider = Provider.of<HeadCashierDashboardScreenController>(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child: Consumer<HeadCashierController>(builder: (context, value, child) {
        String selectedCategory = value.selectedTab;
        return Container(
          height: double.infinity,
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
              InkWell(
                onTap: () {
                  provider.backToPreviousCustomerScreen();
                },
                child: Row(
                  children: [
                    Icon(
                      Icons.keyboard_arrow_left,
                      size: 24,
                      weight: 20,
                      color: black0000,
                    ),
                    sizedBoxWT10,
                    Text_Widget(
                      text: 'Corporate Customers Requests',
                      fontSize: 16,
                      fontweight: wt500,
                      color: black0000,
                    ),
                  ],
                ),
              ),
              Expanded(
                  child: _getContentForSelectedCategory(
                      selectedCategory, context)),
            ],
          ),
        );
      }),
    );
  }

  Widget _getContentForSelectedCategory(String category, BuildContext context) {
    switch (category) {
      case "All":
        return RequestsList(context);
      case "Abu Dhabi":
        return RequestsList(context);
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
