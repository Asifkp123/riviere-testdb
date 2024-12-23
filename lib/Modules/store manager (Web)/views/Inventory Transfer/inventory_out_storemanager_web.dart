import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Modules/Store%20Manager/views/Inventory/widgets/inventorywidgets.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Providers/storeManagerProvider.dart';
import '../../../../Widgets/AlertBoxes/AlertBox_ProcessCompleted.dart';
import '../../../../Widgets/TextFormField_Widget.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';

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

    return Column(
      children: [
        if (provider.outInventoryItems
            .containsKey(provider.selectedOutUnit)) ...[
          ...(provider.outInventoryItems[provider.selectedOutUnit] ?? [])
              .map((item) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: BottleInputWidget(
                backgroundColor: item['bgColor'] ?? Colors.white,
                bottleImagePath: item['bottleImgPath'] ?? 'default_bottle.png',
                quantityBoxColor: item['insideContainerColor'] ?? Colors.white,
                bottleText: item['bottleText'] ?? 'Default Bottle',
                packageImagePath: item['packageImg'] ?? 'default_package.png',
                controller: provider.getOutController(item['controllerId']),
                onChanged: (value) {
                  // Handle value change
                },
              ),
            );
          }).toList(),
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
          ListView.builder(
            itemCount: provider.selectedOutUnit == "Scrap" ? 8 : 4,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              List<String> productNames = provider.selectedOutUnit == "Scrap"
                  ? ['Hot & Cool Dispenser', 'Bottle Rak', 'Mini Water Dispenser','Manual Pump','Tissue 1*5 150 double ply','220 ml x 1 Carton', '330 ml x 24 Pcs', '500 ml x 24 Pcs','1.5 Ltr x 12 Pcs']
                  : ['220 ml x 1 Carton', '330 ml x 24 Pcs', '500 ml x 24 Pcs','1.5 Ltr x 12 Pcs'];
              return Padding(
                padding: EdgeInsets.only(bottom: 10),
                child: ProductsWidget(
                  iconData: Icons.arrow_upward_sharp,
                  productColor: redD0CA,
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
                    stockTransferScreenForDriver: false,
                    fromStoreManagerInventory: false,
                    fromStoreManagerStockTransfer: false,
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
