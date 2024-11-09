import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';

class InventoryIn extends StatefulWidget {
  const InventoryIn({super.key});

  @override
  _InventoryInState createState() => _InventoryInState();
}

class _InventoryInState extends State<InventoryIn> {
  String? selectedUnit; // Variable to store the selected item

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child: Column(
        children: [
          Align(
            alignment: const Alignment(-0.88, 0),
            child: Text_Widget(
              text: 'Inventory From',
              fontSize: font14,
              color: grey5454,
              fontweight: FontWeight.w400,
            ),
          ),
          sizedBoxHT5,
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              color: whiteFFFF,
            ),
            child: DropdownButton<String>(
              value: selectedUnit,
              isExpanded: true,
              underline: const SizedBox(),
              hint: Padding(
                padding: const EdgeInsets.all(10),
                child: Text("Select", style: TextStyle(color: grey9B9B,fontSize: font14,fontWeight: FontWeight.w400),textAlign: TextAlign.center,),
              ),
              items: [
                "Production Unit DXB",
                "Production Unit AUH",
                "Bottle Manufacturing Unit",
                "Purchase",
              ].map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Text(value),
                  ),
                );
              }).toList(),
              onChanged: (newValue) {
                setState(() {
                  selectedUnit = newValue;
                });
              },
            ),
          ),
          sizedBoxHT10,

          if (selectedUnit == "Production Unit DXB") ...[
            Container(
              height: 100,
              color: Colors.blue,
              child: Center(child: Text('Blue Container')),
            ),
            sizedBoxHT10,
            Container(
              height: 100,
              color: Colors.red,
              child: Center(child: Text('Red Container')),
            ),
            sizedBoxHT10,
            Container(
              height: 100,
              color: Colors.green,
              child: Center(child: Text('Green Container')),
            ),
          ]
        ],
      ),
    );
  }
}

