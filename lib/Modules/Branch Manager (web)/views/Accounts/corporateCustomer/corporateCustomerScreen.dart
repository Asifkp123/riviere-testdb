import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/dashboardScreenControllerForBM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/corporateCustomer/details_screen.dart';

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
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child: Consumer<DashboardScreenControllerForBM>(
          builder: (context, value, child) {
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
              Row(
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(26.0),
                        color: whiteFFFF,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 10,
                            spreadRadius: 2,
                            offset: Offset(0, 1),
                          ),
                        ],
                      ),
                      child: TextField(
                        decoration: InputDecoration(
                          contentPadding: EdgeInsets.symmetric(
                              horizontal: 27, vertical: 12),
                          prefixIcon: const Icon(
                            Icons.search,
                            color: grey9B9B,
                          ),
                          hintText: 'Search',
                          hintStyle: TextStyle(
                              color: grey9B9B,
                              fontSize: 15,
                              fontWeight: FontWeight.w400),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: grey9B9B),
                            borderRadius: BorderRadius.circular(26.0),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: grey9B9B),
                            borderRadius: BorderRadius.circular(26.0),
                          ),
                          border: OutlineInputBorder(
                            borderSide: BorderSide(color: grey9B9B),
                            borderRadius: BorderRadius.circular(26.0),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(child: SizedBox()),
                ],
              ),
              // Align(
              //   alignment: Alignment.centerLeft,
              //   child: CustomTabBarForBM(
              //     tabs: _locations,
              //     onTabChanged: (selectedTab) {
              //       value.selectTab(selectedTab);
              //     },
              //   ),
              // ),
              Expanded(child: detailScreen(context)),
            ],
          ),
        );
      }),
    );
  }

  Widget _getContentForSelectedCategory(String category, BuildContext context) {
    switch (category) {
      case "All":
        return detailScreen(context);
      case "Abu Dhabi":
        return detailScreen(context);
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
