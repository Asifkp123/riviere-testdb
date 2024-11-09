import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Modules/Store%20Manager/views/Inventory/widgets/inventorywidgets.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/TextFormField_Widget.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/containerWidgets/fileed_emptyGallonBottlesWithBox_Widget.dart';
import '../../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';

// class InventoryIn extends StatefulWidget {
//   const InventoryIn({super.key});
//
//   @override
//   _InventoryInState createState() => _InventoryInState();
// }
//
// class _InventoryInState extends State<InventoryIn> {
//   String? selectedUnit;
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric( vertical: 10),
//       child: Column(
//         children: [
//           Align(
//             alignment: const Alignment(-0.88, 0),
//             child: Text_Widget(
//               text: 'Inventory From',
//               fontSize: font14,
//               color: grey5454,
//               fontweight: FontWeight.w400,
//             ),
//           ),
//           sizedBoxHT5,
//           Container(
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(14),
//               color: whiteFFFF,
//             ),
//             child: DropdownButton<String>(
//               value: selectedUnit,
//               isExpanded: true,
//               underline: const SizedBox(),
//               hint: Padding(
//                 padding: const EdgeInsets.all(10),
//                 child: Text("Select", style: TextStyle(color: grey9B9B,fontSize: font14,fontWeight: FontWeight.w400),textAlign: TextAlign.center,),
//               ),
//               items: [
//                 "Production Unit DXB",
//                 "Production Unit AUH",
//                 "Bottle Manufacturing Unit",
//                 "Purchase",
//               ].map((String value) {
//                 return DropdownMenuItem<String>(
//                   value: value,
//                   child: Padding(
//                     padding: const EdgeInsets.all(10),
//                     child: Text(value),
//                   ),
//                 );
//               }).toList(),
//               onChanged: (newValue) {
//                 setState(() {
//                   selectedUnit = newValue;
//                 });
//               },
//             ),
//           ),
//           sizedBoxHT10,
//
//           if (selectedUnit == "Production Unit DXB") ...[
//             Column(
//               children: [
//                 filledBottleWithTextField(
//                   bgColor: greenFFBA,
//                   bottleImgPath: 'assets/icons/filledGallonBottle.png',
//                   insideContainerColor: greenFFD9,
//                   bottleText: 'Filled Five Gallon Bottle',
//                   packageImg: 'assets/icons/package-sent.png',
//                   quantity: '',
//                   // controller: , // Pass the controller here
//                 ),
//               ],
//             )
//
//           ]
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
//
// class InventoryIn extends StatefulWidget {
//   const InventoryIn({super.key});
//
//   @override
//   _InventoryInState createState() => _InventoryInState();
// }
//
// class _InventoryInState extends State<InventoryIn> {
//   String? selectedUnit;
//   final Map<String, TextEditingController> controllers = {};
//
//   // Predefined lists and data
//   final List<String> productionUnits = [
//     "Production Unit DXB",
//     "Production Unit AUH",
//     "Bottle Manufacturing Unit",
//     "Purchase",
//   ];
//
//   final List<Map<String, dynamic>> dxbInventoryItems = [
//     {
//       'bgColor': greenFFBA,
//       'bottleImgPath': 'assets/icons/filledGallonBottle.png',
//       'insideContainerColor': greenFFD9,
//       'bottleText': 'Filled Five Gallon Bottle',
//       'packageImg': 'assets/icons/package-received.png',
//       'controllerId': 'dxb_five_gallon',
//     },
//
//   ];
//   final List<Map<String, dynamic>> dxbInventoryItems2 = [
//     {
//       'bgColor': greenFFBA,
//       'bottleImgPath': 'assets/icons/emptyGallonBottle.png',
//       'insideContainerColor': greenFFD9,
//       'bottleText': 'Filled Two Gallon Bottle',
//       'packageImg': 'assets/icons/package-received.png',
//       'controllerId': 'dxb_two_gallon',
//     },
//     // Add more items as needed
//   ];
//
//   @override
//   void initState() {
//     super.initState();
//     for (var item in dxbInventoryItems) {
//       controllers[item['controllerId']] = TextEditingController();
//     }
//   }
//
//   @override
//   void dispose() {
//     controllers.values.forEach((controller) => controller.dispose());
//     super.dispose();
//   }
//
//   Widget _buildInventoryDropdown() {
//     return Container(
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(14),
//         color: Colors.white,
//         border: Border.all(color: Colors.grey.shade300),
//       ),
//       padding: const EdgeInsets.symmetric(horizontal: 10),
//       child: DropdownButtonHideUnderline(
//         child: DropdownButton<String>(
//           value: selectedUnit,
//           isExpanded: true,
//           hint: Text(
//             "Select",
//             style: TextStyle(
//               color: Colors.grey.shade600,
//               fontSize: 14,
//               fontWeight: FontWeight.w400,
//             ),
//           ),
//           items: productionUnits.map((String value) {
//             return DropdownMenuItem<String>(
//               value: value,
//               child: Padding(
//                 padding: const EdgeInsets.symmetric(vertical: 8),
//                 child: Text(value),
//               ),
//             );
//           }).toList(),
//           onChanged: (newValue) {
//             setState(() {
//               selectedUnit = newValue;
//               // Reset controllers when unit changes
//               controllers.forEach((_, controller) => controller.clear());
//             });
//           },
//         ),
//       ),
//     );
//   }
//
//   // Widget _buildInventoryItems() {
//   //   if (selectedUnit == "Production Unit DXB") {
//   //     return Column(
//   //       children: dxbInventoryItems.map((item) {
//   //         return Padding(
//   //           padding: const EdgeInsets.only(bottom: 10),
//   //           child: BottleInputWidget(
//   //             backgroundColor: item['bgColor'],
//   //             bottleImagePath: item['bottleImgPath'],
//   //             quantityBoxColor: item['insideContainerColor'],
//   //             bottleText: item['bottleText'],
//   //             packageImagePath: item['packageImg'],
//   //             controller: controllers[item['controllerId']],
//   //             onChanged: (value) {
//   //               // Handle quantity changes
//   //               print('${item['bottleText']} quantity: $value');
//   //             },
//   //           ),
//   //         );
//   //       }).toList(),
//   //     );
//   //   }
//   //   return const SizedBox.shrink();
//   // }
//
//   Widget _buildInventoryItems() {
//     if (selectedUnit == "Production Unit DXB") {
//       return Column(
//         children: [
//           ...dxbInventoryItems.map((item) {
//             return Padding(
//               padding: const EdgeInsets.only(bottom: 10),
//               child: BottleInputWidget(
//                 backgroundColor: item['bgColor'],
//                 bottleImagePath: item['bottleImgPath'],
//                 quantityBoxColor: item['insideContainerColor'],
//                 bottleText: item['bottleText'],
//                 packageImagePath: item['packageImg'],
//                 controller: controllers[item['controllerId']],
//                 onChanged: (value) {
//                   // Handle quantity changes
//                   print('${item['bottleText']} quantity: $value');
//                 },
//               ),
//             );
//           }).toList(),
//
//
//           ...dxbInventoryItems2.map((item) {
//             return Padding(
//               padding: const EdgeInsets.only(bottom: 10),
//               child: BottleInputWidget(
//                 backgroundColor: item['bgColor'],
//                 bottleImagePath: item['bottleImgPath'],
//                 quantityBoxColor: item['insideContainerColor'],
//                 bottleText: item['bottleText'],
//                 packageImagePath: item['packageImg'],
//                 controller: controllers[item['controllerId']],
//                 onChanged: (value) {
//                   // Handle quantity changes
//                   print('${item['bottleText']} quantity: $value');
//                 },
//               ),
//             );
//           }).toList(),
//         ],
//       );
//     }
//     return const SizedBox.shrink();
//   }
//
//
//
//   @override
//   Widget build(BuildContext context) {
//     return SingleChildScrollView(
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Padding(
//             padding: EdgeInsets.only(left: 15),
//             child: Text(
//               'Inventory From',
//               style: TextStyle(
//                 fontSize: 14,
//                 color: grey5454,
//                 fontWeight: FontWeight.w400,
//               ),
//             ),
//           ),
//             sizedBoxHT10,
//           _buildInventoryDropdown(),
//           sizedBoxHT10,
//           _buildInventoryItems(),
//           Text_Widget(text: 'Products', fontSize: font14,fontweight: FontWeight.w400,),
//           sizedBoxHT10,
//           ListView.builder(
//             itemCount: 4,
//             shrinkWrap: true,
//               physics: NeverScrollableScrollPhysics(),
//               itemBuilder: (context, index) {
//                 return Padding(
//                   padding: const EdgeInsets.only(bottom: 10),
//                   child: ProductsWidget(backgroundColor: Colors.white, quantityBoxColor: whiteF7F7, bottleText: 'Riviere Cup 200 ml', packageImagePath: 'assets/icons/package-received.png',),
//                 );
//               },
//           ),
//           sizedBoxHT10,
//           TextFormField_Widget(
//             title: "Remarks",
//             titleColor: grey9B9B,
//             validator: (value) {
//               if (value == null || value.isEmpty) {
//                 return 'Please enter Sales Executive Name';
//               }
//               return null;
//             },
//           ),
//           sizedBoxHT10,
//           PrimaryButton_Widget(
//             text: 'Submit',
//             fontSize: font14,
//             onPressed: () {
//
//             },
//           ),
//         ],
//       ),
//     );
//   }
// }

class InventoryIn extends StatefulWidget {
  const InventoryIn({super.key});

  @override
  _InventoryInState createState() => _InventoryInState();
}

class _InventoryInState extends State<InventoryIn> {
  String? selectedUnit;
  final Map<String, TextEditingController> controllers = {};

  // Predefined lists and data
  final List<String> productionUnits = [
    "Production Unit DXB",
    "Production Unit AUH",
    "Bottle Manufacturing Unit",
    "Purchase",
  ];

  // Map to hold inventory items for different production units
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
        'bottleText': 'Filled Two Gallon Bottle',
        'packageImg': 'assets/icons/package-received.png',
        'controllerId': 'dxb_two_gallon',
      },
    ],

  };

  @override
  void initState() {
    super.initState();
    // Initialize controllers for all units in the inventory
    inventoryItems.forEach((unit, items) {
      for (var item in items) {
        controllers[item['controllerId']] = TextEditingController();
      }
    });
  }

  @override
  void dispose() {
    controllers.values.forEach((controller) => controller.dispose());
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
    if (selectedUnit == null || !inventoryItems.containsKey(selectedUnit)) {
      return const SizedBox.shrink();
    }

    final items = inventoryItems[selectedUnit]!;

    return Column(
      children: [
        ...items.map((item) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: BottleInputWidget(
              backgroundColor: item['bgColor'],
              bottleImagePath: item['bottleImgPath'],
              quantityBoxColor: item['insideContainerColor'],
              bottleText: item['bottleText'],
              packageImagePath: item['packageImg'],
              controller: controllers[item['controllerId']],
              onChanged: (value) {

              },
            ),
          );
        }).toList(),

        if (selectedUnit == "Production Unit DXB") ...[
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
                  backgroundColor: Colors.white,
                  quantityBoxColor: whiteF7F7,
                  bottleText: 'Riviere Cup 200 ml',
                  packageImagePath: 'assets/icons/package-received.png',
                ),
              );
            },
          ),
          sizedBoxHT10,
          TextFormField_Widget(
            title: "Remarks",
            titleColor: grey9B9B,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter Sales Executive Name';
              }
              return null;
            },
          ),
          sizedBoxHT10,
          Container(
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
