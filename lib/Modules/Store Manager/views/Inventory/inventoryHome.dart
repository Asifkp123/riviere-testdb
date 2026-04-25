import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Store%20Manager/views/Inventory%20ReportHome/inventory_reporthome.dart';
import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Providers/storeManagerProvider.dart';
import '../../../../Widgets/appbarWidgets/driverAppbar_Widget.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../widgets/customTabBarForStoreManager.dart';
import '../Inventory Transfer/inventory_transfer.dart';
import 'inventory_in.dart';
import 'inventory_out.dart';
import 'inventory_warehouse.dart';



class InventoryHome extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
   InventoryHome({super.key,required this.addedById,required this.addedByName,required this.addedByPhone});

  @override
  Widget build(BuildContext context) {
    final storeManagerProvider = Provider.of<StoreManagerProvider>(context);
    final selectedCategory = storeManagerProvider.selectedCategory;

    return Scaffold(
      backgroundColor: whiteF4F4,
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                child: Column(
                  children: [
                    sizedBoxHT5,
                    InkWell(
                      onTap: () {
                        callNext(InventoryReport(), context);
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: blue8ED0,
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 10),
                              decoration: const BoxDecoration(
                                image: DecorationImage(
                                  image: AssetImage('assets/icons/inventory_Icon.png'),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            sizedBoxWT10,
                            Text_Widget(
                              text: 'Inventory Report',
                              fontSize: font14,
                              fontweight: wt500,
                              color: whiteFFFF,
                            ),
                            const Spacer(),
                            IconButton(
                              onPressed: () {
                                callNext(InventoryReport(), context);
                              },
                              icon: const Icon(Icons.navigate_next_outlined,
                                  color: whiteFFFF, size: 15),
                            ),
                          ],
                        ),
                      ),
                    ),
                    sizedBoxHT10,
                    CustomStoreManagerTabBar(
                      onCategorySelected: (category) =>
                          storeManagerProvider.setSelectedCategory(category),
                    ),
                    sizedBoxHT10,
                    _getContentForSelectedCategory(selectedCategory),
                  ],
                ),
              ),
            ),
          ),
          if (selectedCategory == "Warehouse")
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: whiteFFFF,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    spreadRadius: 1,
                    blurRadius: 4,
                    offset: const Offset(0, -1),
                  ),
                ],
              ),
              child: PrimaryButton_Widget(
                text: "Transfer",
                onPressed: () {
                  callNext( InventoryTransfer(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,), context);
                },
              ),
            ),
        ],
      ),
    );
  }

  Widget _getContentForSelectedCategory(String category) {
    switch (category) {
      case "Inventory In":
        return  InventoryIn(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,);
      case "Inventory Out":
        return  InventoryOut(addedByName: addedByName,addedById: addedById,addedByPhone: addedByPhone,);
      case "Warehouse":
        return const InventoryWarehouse();
      default:
        return const Center(child: Text("No Orders Available"));
    }
  }
}
