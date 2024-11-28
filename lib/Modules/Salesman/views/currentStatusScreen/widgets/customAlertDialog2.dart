import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/dropDownButton_Widget.dart';

class CustomAlertDialog2 extends StatefulWidget {
  final VoidCallback onSubmit;
  const CustomAlertDialog2({required this.onSubmit});
  @override
  _CustomAlertDialog2State createState() => _CustomAlertDialog2State();
}

class _CustomAlertDialog2State extends State<CustomAlertDialog2> {
  String _selectedOption = 'Shortage';
  final TextEditingController _fiveGallonController = TextEditingController();
  final TextEditingController _accessoryController = TextEditingController();
  final TextEditingController _petBottleController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 10.0),
          child: Text("Shortage/Excess"),
        ),
        // DropdownButton<String>(
        //   value: _selectedOption,
        //   items: ['Shortage', 'Excess'].map((String value) {
        //     return DropdownMenuItem<String>(
        //       value: value,
        //       child: Text(value),
        //     );
        //   }).toList(),
        //   onChanged: (newValue) {
        //     setState(() {
        //       _selectedOption = newValue!;
        //     });
        //   },
        // ),
        Container(
          height: 44,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            color: whiteFFFF,
          ),
          child: const DropDownButton_Widget(
            items: ['Excess', 'Shortage'],
            // hint:'Rainbow Water LLC' ,
          ),
        ),
        SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.only(left: 10.0),
          child: Text("Five Gallon Bottle"),
        ),
        Container(
          height: 45,
          decoration: BoxDecoration(
              color: whiteFFFF, borderRadius: BorderRadius.circular(13)),
          child: Align(
            alignment: Alignment.center,
            child: TextField(
              controller: _fiveGallonController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                border: OutlineInputBorder(borderSide: BorderSide.none),
                hintText: 'Enter quantity',
              ),
            ),
          ),
        ),
        SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.only(left: 10.0),
          child: Text("Accessories"),
        ),
        Container(
          height: 45,
          decoration: BoxDecoration(
              color: whiteFFFF, borderRadius: BorderRadius.circular(13)),
          child: Align(
            alignment: Alignment.center,
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _accessoryController,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(borderSide: BorderSide.none),
                      hintText: 'Dispenser : 1',
                    ),
                  ),
                ),
                Container(
                  height: 23,
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                      color: blueF3FF, borderRadius: BorderRadius.circular(10)),
                  child: Center(
                    child: Row(
                      children: [
                        Text(
                          "Add Other",
                          style: TextStyle(
                              color: blue3F9D,
                              fontSize: 9,
                              fontWeight: FontWeight.w500),
                        ),
                        Icon(
                          Icons.add,
                          size: 13,
                          color: blue3F9D,
                        )
                      ],
                    ),
                  ),
                ),
                sizedBoxWT10
              ],
            ),
          ),
        ),
        SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.only(left: 10.0),
          child: Text("Pet Bottles"),
        ),
        Container(
          height: 45,
          decoration: BoxDecoration(
              color: whiteFFFF, borderRadius: BorderRadius.circular(13)),
          child: Align(
            alignment: Alignment.center,
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _petBottleController,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(borderSide: BorderSide.none),
                      hintText: '330 ml : 1',
                    ),
                  ),
                ),
                Container(
                  height: 23,
                  padding: EdgeInsets.symmetric(
                    horizontal: 10,
                  ),
                  decoration: BoxDecoration(
                      color: blueF3FF, borderRadius: BorderRadius.circular(10)),
                  child: Center(
                    child: Row(
                      children: [
                        Text(
                          "Add Other",
                          style: TextStyle(
                              color: blue3F9D,
                              fontSize: 9,
                              fontWeight: FontWeight.w500),
                        ),
                        Icon(
                          Icons.add,
                          size: 13,
                          color: blue3F9D,
                        )
                      ],
                    ),
                  ),
                ),
                sizedBoxWT10
              ],
            ),
          ),
        ),
        SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: SecondaryButton_Widget(
                text: "Cancel",
                onPressed: () {
                  Navigator.pop(context);
                },
                backgroundColor: blue3F9D,
              ),
            ),
            sizedBoxWT10,
            Expanded(
              child: PrimaryButton_Widget(
                text: "Submit",
                onPressed: () {
                  widget.onSubmit();
                  Navigator.of(context).pop();
                },
                textColor: whiteFFFF,
                backgroundColor: blue3F9D,
                fontSize: 13,
                fontweight: FontWeight.w600,
              ),
            )
          ],
        ),
      ],
    );
  }
}
