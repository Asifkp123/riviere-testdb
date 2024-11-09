import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Modules/Store%20Manager/views/Inventory/widgets/inventorywidgets.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/TextFormField_Widget.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';

class InventoryOut extends StatefulWidget {
  const InventoryOut({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _InventoryInState createState() => _InventoryInState();
}

class _InventoryInState extends State<InventoryOut> {
  String? selectedUnit;
  final Map<String, TextEditingController> controllers = {};


  final List<String> productionUnits = [
    "Production Unit DXB",
    "Production Unit AUH",
    "Bottle Manufacturing Unit",
    "Scrap",
  ];

  final Map<String, List<Map<String, dynamic>>> inventoryItems = {
    'Production Unit DXB': [
      {
        'bgColor': redD0CA,
        'bottleImgPath': 'assets/icons/filledGallonBottle.png',
        'insideContainerColor': redDFDB,
        'bottleText': 'Filled Five Gallon Bottle',
        'packageImg': 'assets/icons/package-received.png',
        'controllerId': 'dxb_five_gallon',
      },
      {
        'bgColor': redD0CA,
        'bottleImgPath': 'assets/icons/emptyGallonBottle.png',
        'insideContainerColor': redDFDB,
        'bottleText': 'Empty Five Gallon Bottle',
        'packageImg': 'assets/icons/package-received.png',
        'controllerId': 'dxb_two_gallon',
      },
    ],
    'Production Unit AUH': [
      {
        'bgColor': redD0CA,
        'bottleImgPath': 'assets/icons/filledGallonBottle.png',
        'insideContainerColor': redDFDB,
        'bottleText': 'Filled Five Gallon Bottle',
        'packageImg': 'assets/icons/package-received.png',
        'controllerId': 'auh_five_gallon',
      },
      {
        'bgColor': redD0CA,
        'bottleImgPath': 'assets/icons/emptyGallonBottle.png',
        'insideContainerColor': redDFDB,
        'bottleText': 'Empty Five Gallon Bottle',
        'packageImg': 'assets/icons/package-received.png',
        'controllerId': 'auh_two_gallon',
      },
    ],
    'Bottle Manufacturing Unit': [

      {
        'bgColor': redD0CA,
        'bottleImgPath': 'assets/icons/emptyGallonBottle.png',
        'insideContainerColor': redDFDB,
        'bottleText': 'Empty Five Gallon Bottle',
        'packageImg': 'assets/icons/package-received.png',
        'controllerId': 'auh_two_gallon',
      },
    ],
    'Scrap': [],
  };

  @override
  void initState() {
    super.initState();
    inventoryItems.forEach((unit, items) {
      for (var item in items) {
        if (item['controllerId'] != null) {
          controllers[item['controllerId']] = TextEditingController();
        }
      }
    });
  }

  @override
  void dispose() {
    for (var controller in controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  Widget _buildInventoryDropdown() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade300),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: selectedUnit,
          isExpanded: true,
          hint: Text(
            "Select",
            style: TextStyle(
              color: Colors.grey.shade600,
              fontSize: 14,
              fontWeight: FontWeight.w400,
            ),
          ),
          items: productionUnits.map((String value) {
            return DropdownMenuItem<String>(
              value: value,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Text(value),
              ),
            );
          }).toList(),
          onChanged: (newValue) {
            setState(() {
              selectedUnit = newValue;
              controllers.forEach((_, controller) => controller.clear());
            });
          },
        ),
      ),
    );
  }

  Widget _buildInventoryItems() {
    if (selectedUnit == null) {
      return const SizedBox.shrink();
    }

    return Column(
      children: [

        if (selectedUnit != "Scrap" && inventoryItems.containsKey(selectedUnit)) ...[
          ...inventoryItems[selectedUnit]!.map((item) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: BottleInputWidget(
                backgroundColor: item['bgColor'] ?? Colors.white,
                bottleImagePath: item['bottleImgPath'],
                quantityBoxColor: item['insideContainerColor'] ?? Colors.white,
                bottleText: item['bottleText'],
                packageImagePath: item['packageImg'],
                controller: controllers[item['controllerId']],
                onChanged: (value) {},
              ),
            );
          }),
        ],

        if (selectedUnit == "Production Unit DXB" ||
            selectedUnit == "Production Unit AUH" ||
            selectedUnit == "Scrap") ...[



          sizedBoxHT10,
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text_Widget(text: 'Products', fontSize: font14, fontweight: FontWeight.w400),
            ],
          ),
          sizedBoxHT10,
          ListView.builder(
            itemCount: 4,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              return const Padding(
                padding: EdgeInsets.only(bottom: 10),
                child: ProductsWidget(
                  iconData: Icons.arrow_upward_sharp,
                    productColor: redD0CA,
                  backgroundColor: Colors.white,
                  quantityBoxColor: whiteF7F7,
                  bottleText: 'Riviere Cup 200 ml',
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
              // Handle submit action
            },
          ),
        ),
        sizedBoxHT10,
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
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
          _buildInventoryDropdown(),
          sizedBoxHT10,
          _buildInventoryItems(),
        ],
      ),
    );
  }
}