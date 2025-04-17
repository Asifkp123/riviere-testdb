import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/SalesManager/views/Routes/homeScreen/statistics_view_screen.dart';
import 'package:riviere/Providers/MainProvider.dart';

import '../../../../../Constants/fontWeights.dart';
import '../../../../../Widgets/searchBar_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Widgets/CustomTabBar_ForRoute.dart';
import 'normal_view_screen.dart';

class RoutesHomeScreen extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  String addedRegion;
   RoutesHomeScreen({super.key,required this.addedById,required this.addedByName,required this.addedByPhone,required this.addedRegion});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteF4F4,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: Consumer<MainProvider>(builder: (context, value, child) {
          String selectedCategory = value.selectedRouteCategory;
          return Column(
            children: [
              CustomToggleSwitchForRoute(
                categories: const ['Normal View', 'Statistics View'],
                selectedCategory: selectedCategory,
                onCategorySelected: (category) {
                  value.setRouteCategory(category);
                },
                onToggleIndexChanged: (index) {
                  value.setPageIndex;
                },

              ),
              sizedBoxHT15,
              const SearchBar_Widget(
                label: "Search Route",
                textColor: grey9B9B,
                iconColor: grey5454,
              ),
              sizedBoxHT15,

              // Expanded(
              //   child:
              //       _getContentForSelectedCategory(selectedCategory, context),
              // )
            ],
          );
        }),
      ),
    );
  }

  // Widget _getContentForSelectedCategory(String category, BuildContext context) {
  //   switch (category) {
  //     case "Normal View":
  //       return normalViewScreen(context,addedById,addedByName,addedByPhone,addedRegion);
  //     case "Statistics View":
  //       return statisticsViewScreen(context,addedById,addedByName,addedByPhone,addedRegion);
  //     default:
  //       return const Center(child: Text("No Data Available"));
  //   }
  // }
}
