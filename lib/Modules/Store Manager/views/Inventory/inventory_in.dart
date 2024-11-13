
import 'package:flutter/material.dart';
import 'package:riviere/Modules/Store%20Manager/views/Inventory/widgets/inventorywidgets.dart';
import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/TextFormField_Widget.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';


class InventoryIn extends StatefulWidget {
  const InventoryIn({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _InventoryInState createState() => _InventoryInState();
}

class _InventoryInState extends State<InventoryIn> {
  String? selectedUnit;
  final Map<String, TextEditingController> controllers = {};


  final List<String> productionUnits = [
    "Production Unit DXB",
    "Production Unit AUH",
    "Bottle Manufacturing Unit",
    "Purchase",
  ];

  final Map<String, List<Map<String, dynamic>>> inventoryItems = {
    'Production Unit DXB': [
      {
        'bgColor': greenFFBA,
        'bottleImgPath': 'assets/icons/filledGallonBottle.png',
        'insideContainerColor': greenFFD9,
        'bottleText': 'Filled Five Gallon Bottle',
        'packageImg': 'assets/icons/package-received.png',
        'controllerId': 'dxb_five_gallon',
      },
      {
        'bgColor': greenFFBA,
        'bottleImgPath': 'assets/icons/emptyGallonBottle.png',
        'insideContainerColor': greenFFD9,
        'bottleText': 'Empty Two Gallon Bottle',
        'packageImg': 'assets/icons/package-received.png',
        'controllerId': 'dxb_two_gallon',
      },
    ],
    'Production Unit AUH': [
      {
        'bgColor': greenFFBA,
        'bottleImgPath': 'assets/icons/filledGallonBottle.png',
        'insideContainerColor': greenFFD9,
        'bottleText': 'Filled Five Gallon Bottle',
        'packageImg': 'assets/icons/package-received.png',
        'controllerId': 'auh_five_gallon',
      },
      {
        'bgColor': greenFFBA,
        'bottleImgPath': 'assets/icons/emptyGallonBottle.png',
        'insideContainerColor': greenFFD9,
        'bottleText': 'Empty Two Gallon Bottle',
        'packageImg': 'assets/icons/package-received.png',
        'controllerId': 'auh_two_gallon',
      },
    ],
    'Bottle Manufacturing Unit': [

      {
        'bgColor': greenFFBA,
        'bottleImgPath': 'assets/icons/emptyGallonBottle.png',
        'insideContainerColor': greenFFD9,
        'bottleText': 'Empty Two Gallon Bottle',
        'packageImg': 'assets/icons/package-received.png',
        'controllerId': 'auh_two_gallon',
      },
    ],
    'Purchase': [],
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

        if (selectedUnit != "Purchase" && inventoryItems.containsKey(selectedUnit)) ...[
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
            selectedUnit == "Purchase") ...[
            if (selectedUnit == "Purchase") ...[
              const Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.only(left: 15),
                  child: Text(
                    'Purchased From',
                    style: TextStyle(
                      fontSize: 14,
                      color: grey5454,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ],
            ),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.black,
                    backgroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: () {
                    // Your onPressed functionality here
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start, // Align content to the left
                    children: [
                      Text(
                        'Non Electronics',
                        style: TextStyle(
                          fontSize: font14,
                          fontWeight: FontWeight.w400,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),
              ),],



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
                   iconData: Icons.arrow_downward_sharp,
                   productColor: greenFFBA,
                  backgroundColor: Colors.white,
                  quantityBoxColor: whiteF7F7,
                  bottleText: 'Dispenser',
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
              'Inventory From',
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

