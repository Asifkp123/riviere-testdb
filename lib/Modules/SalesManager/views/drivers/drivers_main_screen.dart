import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/SalesManager/views/Customers/views/Customer%20HomeScreen/inactive_Customers.dart';
import 'package:riviere/Modules/SalesManager/views/drivers/views/ActiveDrivers.dart';
import 'package:riviere/Modules/SalesManager/views/drivers/widgets/driversTabbar.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';

import '../../../../Widgets/searchBar_Widget.dart';

class DriversMainScreen extends StatelessWidget {
  const DriversMainScreen({super.key});

  @override

  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: whiteF4F4,
        appBar: Appbar_Widget(title: "Drivers"),
      body: Consumer<MainProvider>(
        builder: (context,value,child) {


          String selected = value.selectedDriverCategory;
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  DriverTabBar(
                    categories: const ["Active", "Vacation"],
                    selectedCategory: selected,
                    onCategorySelected: (category) {
                      value.setDriverCategory(category);
                    },
                    onTabIndexChanged: (index) {
                      value.setPageIndex;
                    },),
                  sizedBoxHT10,
                  const SearchBar_Widget(label: "Search Name, EMP ID,",textColor: grey9B9B,),
                  sizedBoxHT10,
                  _getContentForSelectedCategory(selected,context)
              
              
              
              
              
              
                ],
              ),
            ),
          );
        }
      ),

    );
  }
  Widget _getContentForSelectedCategory(String category,BuildContext context) {
    switch (category) {
      case "Active ":
        return activeDrivers(context);
      case "Vacation":
        return activeDrivers(context);
      default:
        return activeDrivers(context);
          // const Center(child: Text("No Data Available"));
    }
  }
}
