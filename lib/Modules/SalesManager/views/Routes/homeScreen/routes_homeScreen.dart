import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Providers/MainProvider.dart';

import '../../../../../Constants/fontWeights.dart';
import '../../../../../Widgets/appbarWidgets/driverAppbar_Widget.dart';
import '../../../../../Widgets/searchBar_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../Customers/widgets/CustomCustomersTabBar.dart';
import 'normalViewScreen.dart';


class RoutesHomeScreen extends StatelessWidget {
  const RoutesHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: const DriverAppBarWidget(title: 'Muhammed Noushad Para...', subtitle: 'Sales Manager', height: 66,),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
        child: Consumer<MainProvider>(
          builder: (context,value,child) {
            String selectedCategory = value.selectedRouteCategory;
            return Column(
              children: [
                   CustomCustomerTabBar(
                      categories: const ["Normal View", "Statistics View"],
                      selectedCategory: selectedCategory,
                      onCategorySelected: (category) {
                        value.setRouteCategory(category);
                      },
                      onTabIndexChanged: (index) {
                        value.setPageIndex;
                      },),

                sizedBoxHT15,
                const SearchBar_Widget(label: "Search Route",textColor: grey9B9B,),
                sizedBoxHT15,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text_Widget(text: "Routes", fontSize: 14,fontweight: wt500,),
                    GestureDetector(
                      onTap: (){
                        // callNext(AddCustomer(from: '',), context);
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 5),
                        decoration: BoxDecoration(
                            color: blue3F9D,
                            borderRadius: BorderRadius.circular(30)

                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.add_circle_outline_outlined,color: whiteFFFF,size: 16,),
                            sizedBoxWT5,
                            Text_Widget(text: 'Create Route', fontSize: 14,fontweight: wt500,color: whiteFFFF,)
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                sizedBoxHT15,
                _getContentForSelectedCategory(selectedCategory,context),
              ],
            );
          }
        ),
      ),
    );
  }
  Widget _getContentForSelectedCategory(String category,BuildContext context) {
    switch (category) {
      case "Normal View":
        return normalViewScreen();
      case "Statistics View":
        return Text("nmklok");
      default:
        return const Center(child: Text("No Data Available"));
    }
  }
}
