import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/dashboardScreenControllerForStoreManager.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/store_manager_web_controller.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/myColors.dart';
import '../widgets/custom_tabbar_for_sm_web.dart';
import 'barcode_scanner_test_page.dart';
import 'inventory_in_storemanger_web.dart';
import 'inventory_out_storemanager_web.dart';
import 'inventory_warehouse_storemanager_web.dart';

class InventoryTransferHomeForSMWeb extends StatelessWidget {
  const InventoryTransferHomeForSMWeb({super.key});

  @override
  Widget build(BuildContext context) {
    final provider =
        Provider.of<DashboardScreenProviderForStoreManager>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Consumer<StoreManagerWebProvider>(
      builder: (context, val, child) {
        return Scaffold(
          backgroundColor: whiteF4F4,
          floatingActionButtonLocation:
              FloatingActionButtonLocation.centerFloat,
          floatingActionButton: val.selectedCategory == 'Inventory In' &&
                  val.selectedUnit != null
              ? Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 26),
                  child: SizedBox(
                    height: 48,
                    width: double.infinity,
                    child: FloatingActionButton.extended(
                      backgroundColor: blue3F9D,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      label: const Text(
                        'Submit',
                        style: TextStyle(fontSize: 16, color: Colors.white),
                      ),
                      onPressed: () =>
                          InventoryInStoreMangerWeb.handleSubmit(context, val),
                    ),
                  ),
                )
              : val.selectedCategory == 'Inventory Out' &&
                      val.selectedUnit != null
                  ? Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 26),
                      child: SizedBox(
                        height: 48,
                        width: double.infinity,
                        child: FloatingActionButton.extended(
                          backgroundColor: blue3F9D,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          label: const Text(
                            'Submit',
                            style: TextStyle(fontSize: 16, color: Colors.white),
                          ),
                          onPressed: () =>
                              InventoryOutStoremanagerWeb.handleSubmit(
                                  context, val),
                        ),
                      ),
                    )
                  : null,
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            child: Container(
              height: height,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: whiteFFFF,
                border: Border.all(color: whiteEBEB),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(12),
                  topRight: Radius.circular(12),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  sizedBoxHT10,
                  Row(
                    children: [
                      Expanded(
                        child: CustomTabBarForSmWeb(
                          onCategorySelected: (String category) {
                            final smProvider = Provider.of<StoreManagerWebProvider>(
                                context,
                                listen: false);
                            smProvider.clearSelectedUnit();
                            smProvider.clearFormFields();
                            getContentForSelectedCategory(
                                context, val.selectedCategory, width);
                          },
                        ),
                      ),
                      val.selectedCategory == 'Warehouse'
                          ? Expanded(
                              child: InkWell(
                                onTap: () {
                                  provider.showInventoryTransferScreen();
                                },
                                child: Container(
                                  margin: EdgeInsets.only(left: 10),
                                  height: 45,
                                  decoration: BoxDecoration(
                                      color: blue3F9D,
                                      borderRadius:
                                          BorderRadius.circular(12)),
                                  child: Center(
                                      child: Text_Widget(
                                    text: "Transfer",
                                    fontSize: 14,
                                    fontweight: FontWeight.w600,
                                    color: Colors.white,
                                  )),
                                ),
                              ),
                            )
                          : SizedBox(),
                      // InkWell(
                      //   onTap: () {
                      //     Navigator.push(
                      //       context,
                      //       MaterialPageRoute(
                      //         builder: (_) => const BarcodeScannerTestPage(),
                      //       ),
                      //     );
                      //   },
                      //   child: Container(
                      //     margin: const EdgeInsets.only(left: 10),
                      //     padding: const EdgeInsets.symmetric(horizontal: 14),
                      //     height: 45,
                      //     decoration: BoxDecoration(
                      //       color: Colors.purple.shade700,
                      //       borderRadius: BorderRadius.circular(12),
                      //     ),
                      //     child: const Center(
                      //       child: Row(
                      //         mainAxisSize: MainAxisSize.min,
                      //         children: [
                      //           Icon(Icons.qr_code_scanner, color: Colors.white, size: 18),
                      //           SizedBox(width: 8),
                      //           Text(
                      //             "Test USB Scanner",
                      //             style: TextStyle(
                      //               fontSize: 13,
                      //               fontWeight: FontWeight.w600,
                      //               color: Colors.white,
                      //             ),
                      //           ),
                      //         ],
                      //       ),
                      //     ),
                      //   ),
                      // ),
                    ],
                  ),
                  sizedBoxHT10,
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.only(bottom: 80),
                      child: Center(
                        child: getContentForSelectedCategory(
                            context, val.selectedCategory, width),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget getContentForSelectedCategory(
      BuildContext context, String category, double width) {
    switch (category) {
      case "Inventory In":
        return const InventoryInStoreMangerWeb();
      case "Inventory Out":
        return InventoryOutStoremanagerWeb();
      case "Warehouse":
        return InventoryWarehouseStoremanagerWeb();
      default:
        return const Center(child: Text("No Orders Available"));
    }
  }
}
