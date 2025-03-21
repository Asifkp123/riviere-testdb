import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Providers/MainProvider.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';

import '../../widgets/customTabBarForStoreManager.dart';
import '../Inventory ReportHome/inventory_reporthome.dart';
import '../Inventory/inventory_in.dart';
import '../Inventory/inventory_out.dart';
import 'inventoryTransfer_warehouse.dart';

class InventoryTransfer extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
    InventoryTransfer({super.key,required this.addedById,required this.addedByName,required this.addedByPhone});


  @override
  Widget build(BuildContext context) {
    // var height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: const Appbar_Widget(title: 'Inventory Transfer'),
      body: SingleChildScrollView(
        child: Consumer<MainProvider>(
          builder: (context,val,child) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
              child: Column(
                children: [
                  InkWell(
                    onTap: (){
                      callNext( InventoryReport(), context);
                    },
                    child: Container(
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
                  ),
                  sizedBoxHT10,
                  CustomStoreManagerTabBar(onCategorySelected: (String ) {  },),
                  sizedBoxHT10,
                  Center(
                    child: getContentForSelectedCategory(context,val.selectedCategory),
                  ),
                ],
              ),
            );
          }
        ),
      ),
    );
  }

  Widget getContentForSelectedCategory(BuildContext context,String category) {
    print("Current Category: $category");
    switch (category) {
      case "Inventory In":
        return  InventoryIn(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,);
      case "Inventory Out":
        return  InventoryOut(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,);
      case "Warehouse":
        return SizedBox(
          height: MediaQuery.of(context).size.height - 200,
          child: InventoryTransferWarehouse(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,),
        );
    // return   containerBox();
      default:
        return const Center(child: Text("No Orders Available"));
    }
  }
}
