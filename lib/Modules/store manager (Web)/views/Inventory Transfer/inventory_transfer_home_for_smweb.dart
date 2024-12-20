import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/store_manager_web_controller.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../Store Manager/views/Inventory Transfer/inventoryTransfer_warehouse.dart';
import '../../../Store Manager/views/Inventory/inventory_in.dart';
import '../../../Store Manager/views/Inventory/inventory_out.dart';
import '../../../Store Manager/widgets/customTabBarForStoreManager.dart';
import '../widgets/custom_tabbar_for_sm_web.dart';
import 'inventory_in_storemanger_web.dart';
class InventoryTransferHomeForSMWeb extends StatelessWidget {
  const InventoryTransferHomeForSMWeb({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: whiteF4F4,

      body: Consumer<StoreManagerWebController>(
          builder: (context,val,child) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
              child: Container(
                height: height,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  border: Border.all(color: whiteEBEB),
                  borderRadius: const BorderRadius.only(topLeft: Radius.circular(12),topRight: Radius.circular(12))
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [

                    sizedBoxHT10,
                    CustomTabBarForSmWeb(onCategorySelected: (String ) {  },),
                    sizedBoxHT10,
                    Expanded(
                      child: SingleChildScrollView(
                        child: Center(
                          child: getContentForSelectedCategory(context,val.selectedCategory),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }
      ),
    );
  }
  Widget getContentForSelectedCategory(BuildContext context,String category) {

    switch (category) {
      case "Inventory In":
        return  const InventoryInStoreMangerWeb();
      case "Inventory Out":
        return const InventoryOut();
      case "Warehouse":
        return SizedBox(
          height: MediaQuery.of(context).size.height - 200,
          child: InventoryTransferWarehouse(),
        );
    // return   containerBox();
      default:
        return const Center(child: Text("No Orders Available"));
    }
  }
}
