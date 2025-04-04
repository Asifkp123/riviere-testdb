import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Widgets/AlertBoxes/AlertBox_ProcessCompleted.dart';
import '../../../../Widgets/TextFormField_Widget.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Store Manager/views/Inventory/widgets/inventorywidgets.dart';
import '../../../Store Operator/views/navBar_StoreOperator/navBar_storeOperator.dart';
import '../../Controllers/store_manager_web_controller.dart';
import '../homeScreen/home_screen.dart';

class InventoryInStoreMangerWeb extends StatelessWidget {
  const InventoryInStoreMangerWeb({super.key});

  Widget _buildInventoryDropdown(
      BuildContext context, StoreManagerWebProvider provider) {
    return Consumer<StoreManagerWebProvider>(builder: (context1, value, child) {
      return Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          color: whiteF5F5,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: DropdownButtonHideUnderline(
          child: Builder(
            builder: (context) => DropdownButton<String>(
              value: provider.selectedUnit,
              isExpanded: true,
              hint: Text(
                "Select",
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),
              items: provider.productionUnits.map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 10),
                    child: Text(
                      value,
                      style: TextStyle(
                        color: black1111,
                        fontSize: font14,
                        fontWeight: wt400,
                      ),
                    ),
                  ),
                );
              }).toList(),
              onChanged: (newValue) => provider.setSelectedUnit(newValue),
              dropdownColor: Colors.white,
            ),
          ),
        ),
      );
    });
  }

  Widget _buildInventoryItems(
      BuildContext context, StoreManagerWebProvider provider) {
    if (provider.selectedUnit == null) {
      return const SizedBox.shrink();
    }

    return Consumer<StoreManagerWebProvider>(
      builder: (context6, value6, child) {
        return Column(
          children: [
            // Show Bottles based on selectedUnit
            if (value6.selectedUnit == "Production Unit DXB" ||
                value6.selectedUnit == "Production Unit AUH") ...[
              BottleInputWidget(
                controller: value6.filledFiveGallonBottle,
                backgroundColor: greenFFBA,
                bottleImagePath: 'assets/bottleFilled_Img.png',
                quantityBoxColor: greenFFD9,
                bottleText: value6.fiveGallonList.isNotEmpty
                    ? value6.fiveGallonList.first.productName
                    : 'loading.....',
                packageImagePath: 'assets/icons/package-received.png',
                // productId:value6.fiveGallonList.first.productId  ,
              ),
              sizedBoxHT10,
              BottleInputWidget(
                controller: value6.emptyFiveGallonBottle,
                backgroundColor: greenFFBA,
                bottleImagePath: 'assets/bottleEmpty_Img.png',
                quantityBoxColor: greenFFD9,
                bottleText: 'Empty Five Gallon Bottle',
                packageImagePath: 'assets/icons/package-received.png',
                // productId: '',
              ),
            ] else if (value6.selectedUnit == "Bottle Manufacturing Unit") ...[
              BottleInputWidget(
                controller: value6.emptyFiveGallonBottle,
                backgroundColor: greenFFBA,
                bottleImagePath: 'assets/bottleEmpty_Img.png',
                quantityBoxColor: greenFFD9,
                bottleText: 'Empty Five Gallon Bottle',
                packageImagePath: 'assets/icons/package-received.png',
                // productId: '',
              ),
            ],

            sizedBoxHT10,

            // Show "Purchased From" only when selectedUnit is "Purchase"
            if (value6.selectedUnit == "Purchase") ...[
              TextFormField_Widget(
                title: "Purchased From",
                titleColor: grey5454,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return '';
                  }
                  return null;
                },
                decoration: const InputDecoration(
                  border: OutlineInputBorder(borderSide: BorderSide.none),
                  hintText: 'Non Electronics',
                  hintStyle: TextStyle(
                    color: grey5454,
                    fontSize: 15,
                    fontWeight: FontWeight.w400,
                  ),
                  floatingLabelBehavior: FloatingLabelBehavior.always,
                  contentPadding: EdgeInsets.only(left: 10, top: 0, bottom: 0),
                  alignLabelWithHint: true,
                ),
                controller: value6.noonElectronics,
              ),
            ],

            sizedBoxHT10,

            // Show Products list if selectedUnit is NOT "Purchase"
            if (value6.selectedUnit != "Purchase") ...[
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text_Widget(
                      text: 'Products',
                      fontSize: font14,
                      fontweight: FontWeight.w400),
                ],
              ),
              sizedBoxHT10,
              Consumer<StoreManagerWebProvider>(builder: (context2, value2, child) {
                return ListView.builder(
                  itemCount: value2.inventoryProducts.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    final item = value2.inventoryProducts[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: ProductsWidget(
                        iconData: Icons.arrow_downward_sharp,
                        productColor: greenFFBA,
                        backgroundColor: Colors.white,
                        quantityBoxColor: whiteF7F7,
                        bottleText: item.productName,
                        packageImagePath: 'assets/icons/package-received.png',
                        controller: value2.quantityControllers[item.productId],
                      ),
                    );
                  },
                );
              }),
            ],

            sizedBoxHT10,

            // Remarks Field
            Consumer<StoreManagerWebProvider>(
              builder: (context5, value5, child) {
                return TextFormField_Widget(
                  controller: value5.remarckController,
                  title: "Remarks",
                  titleColor: grey9B9B,
                  borderColor: greyEBEB,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter Remarks';
                    }
                    return null;
                  },
                );
              },
            ),

            sizedBoxHT20,

            // Submit Button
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
      },
    );

  }

  @override
  Widget build(BuildContext context) {
    return Consumer<StoreManagerWebProvider>(
      builder: (context, provider, child) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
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
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.only(left: 15),
                child: Text(
                  'Inventory From',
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
        );
      },
    );
  }
}
