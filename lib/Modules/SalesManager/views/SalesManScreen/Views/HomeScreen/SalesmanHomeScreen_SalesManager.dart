import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/SalesManager/Widgets/CustomTabBar_ForRoute.dart';
import 'package:riviere/Modules/SalesManager/views/SalesManScreen/Widgets/ActiveSalesman.dart';
import 'package:riviere/Modules/SalesManager/views/drivers/views/ActiveDrivers.dart';
import 'package:riviere/Modules/SalesManager/views/drivers/widgets/driversTabbar.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/searchBar_Widget.dart';

class SalesmanHomeScreen_SalesManager extends StatelessWidget {
  const SalesmanHomeScreen_SalesManager({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: whiteF4F4,
      body: Consumer<MainProvider>(builder: (context, value, child) {
        String selected = value.selectedSalesMenCategory;
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          child: SingleChildScrollView(
            child: Column(
              children: [
                // CustomToggleSwitchForRoute(
                //   categories: const ['Normal View', 'Statistics View'],
                //   selectedCategory: selected,
                //   onCategorySelected: (category) {
                //     value.setRouteCategory(category);
                //   },
                //   onToggleIndexChanged: (index) {
                //     value.setPageIndex;
                //   },
                // ),
                DriverTabBar(
                  categories: const ["Active", "Vacation"],
                  selectedCategory: selected,
                  onCategorySelected: (category) {
                    value.setSalesMenCategory(category);
                  },
                  onTabIndexChanged: (index) {
                    value.setPageIndex;
                  },
                ),
                sizedBoxHT10,
                const SearchBar_Widget(
                  label: "Search Name, EMP ID,",
                  textColor: grey9B9B,
                ),
                sizedBoxHT10,
                _getContentForSelectedCategory(selected, context)
              ],
            ),
          ),
        );
      }),
    );
  }

  Widget _getContentForSelectedCategory(String category, BuildContext context) {
    switch (category) {
      case "Active ":
        return ActiveSalesman(context);
      case "Vacation":
        return ActiveSalesman(context);
      default:
        return ActiveSalesman(context);
      // const Center(child: Text("No Data Available"));
    }
  }
}
