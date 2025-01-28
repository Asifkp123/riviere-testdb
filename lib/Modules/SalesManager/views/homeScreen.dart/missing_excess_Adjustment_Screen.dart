import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/salesManager_Widget_Screen.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/widgets/approvedFOCRequestsScreen.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/searchBar_Widget.dart';
import '../../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../Widgets/CustomTabBar_ForRoute.dart';

class MissingExcessAdjustmentScreen extends StatelessWidget {
   MissingExcessAdjustmentScreen({super.key});

  List<String> routeHeads=[
    "Route 105",
    "Route 106",
    "Route 107",
    "Route 108",
    "Route 109",
  ];

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    MainProvider mainPro = MainProvider();
    return Scaffold(
        backgroundColor: whiteF7F7,
        appBar: Appbar_Widget(
          title: "Missing / Excess Adjustments",
          fontSize: 16,
          fontWeight: wt500,
          onBackPressed: () {
            Navigator.pop(context);
          },
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Consumer<MainProvider>(
              builder: (context,value,child) {
                String selectedCategory = value.selectedRouteCategoryForMissingOrExcessAdjust;

                return Column(
                children: [
                  CustomToggleSwitchForRoute(
                    categories: const ['Missing','Excess'],
                    selectedCategory: selectedCategory,
                    onCategorySelected: (category) {
                      value.setRouteCategoryForMissingOrExcessAdjust(category);
                    },
                    onToggleIndexChanged: (index) {
                      value.setPageIndex;
                    },
                  ),

                  sizedBoxHT15,
                  const DropDownButton_Widget(
                    items: ["Route 109",'Route 110','Route 112'],
                    label: 'Route 109',
                    textColor: black1111,
                  ),
                  SizedBox(height: 5,),
                  _getContentForSelectedCategoryForMissingOrExcess(value.selectedRouteCategoryForMissingOrExcessAdjust,context)

                ],
              );
            }
          ),
        ));
  }
}

Widget _getContentForSelectedCategoryForMissingOrExcess(String category,BuildContext context) {
  switch (category) {
    case "Missing":
      return MissingViewScreen(context);
    case "Excess":
      return ExcessViewScreen(context);
    default:
      return const Center(child: Text("No Data Available"));
  }
}
