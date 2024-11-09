import 'package:flutter/material.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/appbarWidgets/driverAppbar_Widget.dart';
import '../../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Sales Executive/Inventory_Screen.dart';
import '../../../Salesman/views/homeScreen/widgets/cancelledOrdersList.dart';
import '../../../Salesman/views/homeScreen/widgets/completedOrderList.dart';
import '../../../Salesman/views/homeScreen/widgets/customTabBar.dart';
import '../../../Salesman/views/homeScreen/widgets/pendingOrdersList.dart';
import '../../widgets/customtappbar_storeoperator.dart';
import 'inventory_in.dart';

class InventoryHome extends StatefulWidget {
  const InventoryHome({super.key});

  @override
  State<InventoryHome> createState() => _InventoryHomeState();
}

class _InventoryHomeState extends State<InventoryHome> {
  String selectedCategory = "Inventory In";

  void onCategorySelected(String category) {
    setState(() {
      selectedCategory = category;
    });
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: DriverAppBarWidget(title: 'Store Operator', subtitle: 'Abu Dhabi', height: height/13,),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 20),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
               padding: const EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: blue8ED0,
                ),
          
                child:
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                      decoration: const BoxDecoration(
                          image: DecorationImage(
                            image:  AssetImage('assets/icons/inventory_Icon.png'),
                            fit:BoxFit.cover,
                          )
                      ),
                    ),
                    sizedBoxWT10,
          
                    Text_Widget(text: 'Inventory Report',
                      fontSize: font14,
                      fontweight: wt500,
                      color: whiteFFFF,),
                    const Spacer(),
                    IconButton(
                      onPressed: () {
                        // Navigator.push(
                        //   context,
                        //   MaterialPageRoute(builder: (context) =>InventoryScreen()),
                        // );
                      },
                      icon: const Icon(Icons.navigate_next_outlined, color: whiteFFFF,size: 15),
                    ),
          
                  ],
                ),
              ),
              sizedBoxHT10,
              CustomStoreOperatorTabBar(onCategorySelected: onCategorySelected),
              sizedBoxHT10,
              Center(
                child: getContentForSelectedCategory(selectedCategory),
              ),
            ],
          ),
        ),
      ),
    );
  }
  Widget getContentForSelectedCategory(String category) {
    switch (category) {
      case "Inventory In":
        return InventoryIn();
      case "Inventory Out":
        return CompletedOrdersList();
      case "Warehouse":
        return CancelledOrdersList();
      default:
        return const Center(child: Text("No Orders Available"));
    }
  }
}
