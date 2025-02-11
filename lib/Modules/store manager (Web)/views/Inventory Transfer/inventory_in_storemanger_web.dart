import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/AlertBoxes/AlertBox_ProcessCompleted.dart';
import '../../../../Widgets/TextFormField_Widget.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Store Manager/views/Inventory/widgets/inventorywidgets.dart';
import '../../Controllers/store_manager_web_controller.dart';

class InventoryInStoreMangerWeb extends StatelessWidget {
  const InventoryInStoreMangerWeb({super.key});
  Widget _buildInventoryDropdown(
      BuildContext context, StoreManagerWebProvider provider) {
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
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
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
  }

  Widget _buildInventoryItems(
      BuildContext context, StoreManagerWebProvider provider) {
    if (provider.selectedUnit == null) {
      return const SizedBox.shrink();
    }

    return Column(
      children: [
        if (provider.selectedUnit != "Purchase" &&
            provider.inventoryItems.containsKey(provider.selectedUnit)) ...[
          ...provider.inventoryItems[provider.selectedUnit]!.map((item) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: BottleInputWidget(
                backgroundColor: item['bgColor'] ?? Colors.white,
                bottleImagePath: item['bottleImgPath'],
                quantityBoxColor: item['insideContainerColor'] ?? Colors.white,
                bottleText: item['bottleText'],
                packageImagePath: item['packageImg'],
                controller: provider.getController(item['controllerId']),
                onChanged: (value) {},
              ),
            );
          }),
        ],
        if (provider.selectedUnit == "Production Unit DXB" ||
            provider.selectedUnit == "Production Unit AUH" ||
            provider.selectedUnit == "Purchase") ...[
          if (provider.selectedUnit == "Purchase") ...[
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
            ),
          ],
          sizedBoxHT10,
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
          ListView.builder(
            itemCount: provider.selectedUnit == "Purchase" ? 4 : 4,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              List<String> productNames = provider.selectedUnit == "Purchase"
                  ? [
                      'Hot & Cool Dispenser',
                      'Bottle Rak',
                      'Mini Water Dispenser',
                      'Manual Pump',
                      'Tissue 1*5 150 double ply'
                    ]
                  : [
                      '220 ml x 1 Carton',
                      '330 ml x 24 Pcs',
                      '500 ml x 24 Pcs',
                      '1.5 Ltr x 12 Pcs'
                    ];
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: ProductsWidget(
                  iconData: Icons.arrow_downward_sharp,
                  productColor: greenFFBA,
                  backgroundColor: Colors.white,
                  quantityBoxColor: whiteF7F7,
                  bottleText: productNames[index],
                  packageImagePath: 'assets/icons/package-received.png',
                ),
              );
            },
          ),
        ],
        sizedBoxHT10,
        TextFormField_Widget(
          title: "Remarks",
          titleColor: grey9B9B,
          borderColor: greyEBEB,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter Remarks';
            }
            return null;
          },
        ),
        sizedBoxHT20,
        SizedBox(
          height: 50,
          width: double.infinity,
          child: PrimaryButton_Widget(
            text: 'Submit',
            fontSize: font14,
            onPressed: () {
              showDialog(
                context: context,
                builder: (BuildContext context) {
                  return AlertBox_ProcessCompleted(
                    fromStoreManagerInventory: false,
                    fromStoreManagerStockTransfer: false,
                    stockTransferScreenForDriver: false,
                    stockTransfer3ForStoreOperator: false,
                    stockTransferScreenForSalesExecutive: false,
                    stockTransferScreenForStoreManagerWeb: false,
                    stockInventoryTransferScreenForStoreManagerWeb: true,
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
