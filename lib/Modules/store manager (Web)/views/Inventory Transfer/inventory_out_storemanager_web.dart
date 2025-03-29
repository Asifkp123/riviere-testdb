import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Modules/Store%20Manager/views/Inventory/widgets/inventorywidgets.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Providers/storeManagerProvider.dart';
import '../../../../Widgets/AlertBoxes/AlertBox_ProcessCompleted.dart';
import '../../../../Widgets/TextFormField_Widget.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../Controllers/store_manager_web_controller.dart';
import '../homeScreen/home_screen.dart';

class InventoryOutStoremanagerWeb extends StatelessWidget {
  const InventoryOutStoremanagerWeb({super.key});

  Widget _buildInventoryDropdown(
      BuildContext context, StoreManagerProvider provider) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: whiteF5F5,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: provider.selectedOutUnit,
          isExpanded: true,
          hint: Text(
            "Select",
            style: TextStyle(
              color: Colors.grey.shade600,
              fontSize: 14,
              fontWeight: FontWeight.w400,
            ),
          ),
          dropdownColor: Colors.white,
          itemHeight: 50,
          items: provider.outProductionUnits.map((String value) {
            return DropdownMenuItem<String>(
              value: value,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Text(value,style: TextStyle(fontSize: font14,fontWeight: wt400,color: black1111),),
              ),
            );
          }).toList(),
          onChanged: (newValue) => provider.setSelectedOutUnit(newValue),
        ),
      ),
    );
  }

  Widget _buildInventoryItems(
      BuildContext context, StoreManagerProvider provider) {
    if (provider.selectedOutUnit == null) {
      return const SizedBox.shrink();
    }

    return Consumer<StoreManagerWebProvider>(
      builder: (context3,value5,child) {
        return Column(
          children: [
            // Check if the selected unit is DXB or AUH
            if (provider.selectedOutUnit == "Production Unit DXB" ||
                provider.selectedOutUnit == "Production Unit AUH") ...[
              BottleInputWidget(
                controller: value5.filledFiveGallonBottle,
                backgroundColor: greenFFBA,
                bottleImagePath: 'assets/bottleFilled_Img.png',
                quantityBoxColor: greenFFD9,
                bottleText: value5.fiveGallonList.isNotEmpty
                    ? value5.fiveGallonList.first.productName
                    : 'Loading...',
                packageImagePath: 'assets/icons/package-received.png',
              ),
              sizedBoxHT10,
              BottleInputWidget(
                controller: value5.emptyFiveGallonBottle,
                backgroundColor: greenFFBA,
                bottleImagePath: 'assets/bottleEmpty_Img.png',
                quantityBoxColor: greenFFD9,
                bottleText: 'Empty Five Gallon Bottle',
                packageImagePath: 'assets/icons/package-received.png',
              ),
            ]
            // If the selected unit is Bottle Manufacturing Unit or Scrap, show only empty container
            else if (provider.selectedOutUnit == "Bottle Manufacturing Unit" ||
                provider.selectedOutUnit == "Scrap") ...[
              BottleInputWidget(
                controller: value5.emptyFiveGallonBottle,
                backgroundColor: greenFFBA,
                bottleImagePath: 'assets/bottleEmpty_Img.png',
                quantityBoxColor: greenFFD9,
                bottleText: 'Empty Five Gallon Bottle',
                packageImagePath: 'assets/icons/package-received.png',
              ),
            ],

            if (provider.selectedOutUnit == "Production Unit DXB" ||
                provider.selectedOutUnit == "Production Unit AUH" ||
                provider.selectedOutUnit == "Bottle Manufacturing Unit" ||
                provider.selectedOutUnit == "Scrap") ...[
              sizedBoxHT10,
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text_Widget(
                    text: 'Products',
                    fontSize: font14,
                    fontweight: FontWeight.w400,
                  ),
                ],
              ),
              sizedBoxHT10,
              Consumer<StoreManagerWebProvider>(
                builder: (context1,value7,child) {
                  return ListView.builder(
                    itemCount: value7.inventoryProducts.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      final item = value7.inventoryProducts[index];
                      return Padding(
                        padding: EdgeInsets.only(bottom: 10),
                        child: ProductsWidget(
                          iconData: Icons.arrow_upward_sharp,
                          productColor: redD0CA,
                          backgroundColor: Colors.white,
                          quantityBoxColor: whiteF7F7,
                          bottleText: item.productName,
                          packageImagePath: 'assets/icons/package-received.png',
                          controller: value7.quantityControllers[item.productId],
                        ),
                      );
                    },
                  );
                }
              ),
            ],
            sizedBoxHT10,
            Consumer<StoreManagerWebProvider>(
              builder: (context2,man,child) {
                return TextFormField_Widget(
                  title: "Remarks",
                  titleColor: grey9B9B,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter Remarks';
                    }
                    return null;
                  },
                  controller: man.remarckController,
                );
              }
            ),
            sizedBoxHT20,
            SizedBox(
              height: 50,
              width: double.infinity,
              child: PrimaryButton_Widget(
                text: 'Submit',
                fontSize: font14,
                onPressed: () async {
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return AlertBox_ProcessCompletedStoreMnager(
                        fromStoreManagerInventory: false,
                        fromStoreManagerStockTransfer: false,
                        stockTransferScreenForDriver: false,
                        stockTransfer3ForStoreOperator: false,
                        stockTransferScreenForSalesExecutive: false,
                        stockTransferScreenForStoreManagerWeb: false,
                        stockInventoryTransferScreenForStoreManagerWeb: true,
                        onConfirm: () {
                          Provider.of<StoreManagerWebProvider>(context, listen: false)
                              .addInventory(context);
                          callNextReplacement(HomeScreenHorStoreManagerWeb(), context);
                        },
                        onCancel: () {
                          Navigator.pop(context);
                        },
                      );
                    },
                  );
                },
              ),
            ),
            sizedBoxHT10,
          ],
        );
      }
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<StoreManagerProvider>(
      builder: (context, provider, child) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: whiteFFFF,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 6,
                spreadRadius: -0.25,
                offset: const Offset(0, 4),
              ),
            ],),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.only(left: 15),
                  child: Text(
                    'Inventory To',
                    style: TextStyle(
                      fontSize: 14,
                      color: grey5454,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
                sizedBoxHT10,
                _buildInventoryDropdown(context, provider),
                sizedBoxHT10,
                _buildInventoryItems(context, provider),
              ],
            ),
          ),
        );
      },
    );
  }
}
