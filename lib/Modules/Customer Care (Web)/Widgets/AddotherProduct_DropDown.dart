import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class AddOtherProduct_DropDown extends StatefulWidget {
  const AddOtherProduct_DropDown({super.key});

  @override
  State<AddOtherProduct_DropDown> createState() =>
      _AddOtherProduct_DropDownState();
}

class _AddOtherProduct_DropDownState extends State<AddOtherProduct_DropDown> {
  bool _isDropdownVisible = false; // State to control visibility of dropdown

  void _toggleDropdown() {
    setState(() {
      _isDropdownVisible = !_isDropdownVisible; // Toggle dropdown visibility
    });
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Column(
      children: [
        _isDropdownVisible
            ? Container(
                // width: width / 1.92,
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 4,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.only(left: 18, bottom: 18),
                  child: Column(
                    children: [
                      // Header Row with Close Button
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          IconButton(
                            icon: Icon(
                              Icons.close,
                              color: Colors.black,
                              size: 16,
                            ),
                            onPressed: _toggleDropdown, // Close dropdown
                          ),
                        ],
                      ),
                      // Dropdown Content
                      // Divider(color: Colors.grey[300], thickness: 1),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        // mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text_Widget(
                            text: "Select Product",
                            fontSize: font11,
                            color: blue3F9D,
                            fontweight: wt600,
                          ),
                          sizedBoxHT10,
                          Text_Widget(
                            text: "Coupons",
                            fontSize: font10,
                            color: black1111,
                            fontweight: wt400,
                          ),
                          sizedBoxHT3,
                          Row(
                            children: [
                              Container(
                                width: width / 8,
                                height: height / 23,
                                decoration: BoxDecoration(
                                    color: blueF3FF,
                                    borderRadius: BorderRadius.circular(8)),
                                child: Center(
                                  child: Text_Widget(
                                    text: "Buy 28 Bottle + Cooler +",
                                    fontSize: font11,
                                    fontweight: wt400,
                                    color: blue3F9D,
                                  ),
                                ),
                              ),
                              sizedBoxWT5,
                              Container(
                                width: width / 11,
                                height: height / 23,
                                decoration: BoxDecoration(
                                    color: blueF3FF,
                                    borderRadius: BorderRadius.circular(8)),
                                child: Center(
                                  child: Text_Widget(
                                    text: "Buy 58 Bottle +",
                                    fontSize: font11,
                                    fontweight: wt400,
                                    color: blue3F9D,
                                  ),
                                ),
                              ),
                              sizedBoxWT5,
                              Container(
                                width: width / 11,
                                height: height / 23,
                                decoration: BoxDecoration(
                                    color: blueF3FF,
                                    borderRadius: BorderRadius.circular(8)),
                                child: Center(
                                  child: Text_Widget(
                                    text: "Buy 28 Bottle +",
                                    fontSize: font11,
                                    fontweight: wt400,
                                    color: blue3F9D,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          sizedBoxHT10,
                          Text_Widget(
                            text: "Accessories",
                            fontSize: font10,
                            color: black1111,
                            fontweight: wt400,
                          ),
                          sizedBoxHT3,
                          Row(
                            children: [
                              Container(
                                width: width / 18,
                                height: height / 23,
                                decoration: BoxDecoration(
                                    color: blueF3FF,
                                    borderRadius: BorderRadius.circular(8)),
                                child: Center(
                                  child: Text_Widget(
                                    text: "Tissue +",
                                    fontSize: font11,
                                    fontweight: wt400,
                                    color: blue3F9D,
                                  ),
                                ),
                              ),
                              sizedBoxWT5,
                              Container(
                                width: width / 11,
                                height: height / 23,
                                decoration: BoxDecoration(
                                    color: blueF3FF,
                                    borderRadius: BorderRadius.circular(8)),
                                child: Center(
                                  child: Text_Widget(
                                    text: "Manual Pump+",
                                    fontSize: font11,
                                    fontweight: wt400,
                                    color: blue3F9D,
                                  ),
                                ),
                              ),
                              sizedBoxWT5,
                              Container(
                                width: width / 8,
                                height: height / 23,
                                decoration: BoxDecoration(
                                    color: blueF3FF,
                                    borderRadius: BorderRadius.circular(8)),
                                child: Center(
                                  child: Text_Widget(
                                    text: "Mini Water Dispenser +",
                                    fontSize: font11,
                                    fontweight: wt400,
                                    color: blue3F9D,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          sizedBoxHT5,
                          Row(
                            children: [
                              Container(
                                width: width / 8,
                                height: height / 23,
                                decoration: BoxDecoration(
                                    color: blueF3FF,
                                    borderRadius: BorderRadius.circular(8)),
                                child: Center(
                                  child: Text_Widget(
                                    text: "Hot & Cool Dispenser +",
                                    fontSize: font11,
                                    fontweight: wt400,
                                    color: blue3F9D,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          sizedBoxHT10,
                          Text_Widget(
                            text: "Pet Bottles",
                            fontSize: font10,
                            color: black1111,
                            fontweight: wt400,
                          ),
                          sizedBoxWT3,
                          Row(
                            children: [
                              Container(
                                width: width / 11,
                                height: height / 23,
                                decoration: BoxDecoration(
                                    color: blueF3FF,
                                    borderRadius: BorderRadius.circular(8)),
                                child: Center(
                                  child: Text_Widget(
                                    text: "Riviere 220 ML +",
                                    fontSize: font11,
                                    fontweight: wt400,
                                    color: blue3F9D,
                                  ),
                                ),
                              ),
                              sizedBoxWT5,
                              Container(
                                width: width / 11,
                                height: height / 23,
                                decoration: BoxDecoration(
                                    color: blueF3FF,
                                    borderRadius: BorderRadius.circular(8)),
                                child: Center(
                                  child: Text_Widget(
                                    text: "Riviere 330 ML +",
                                    fontSize: font11,
                                    fontweight: wt400,
                                    color: blue3F9D,
                                  ),
                                ),
                              ),
                              sizedBoxWT5,
                              Container(
                                width: width / 11,
                                height: height / 23,
                                decoration: BoxDecoration(
                                    color: blueF3FF,
                                    borderRadius: BorderRadius.circular(8)),
                                child: Center(
                                  child: Text_Widget(
                                    text: "Riviere 500 ML +",
                                    fontSize: font11,
                                    fontweight: wt400,
                                    color: blue3F9D,
                                  ),
                                ),
                              ),
                              sizedBoxWT5,
                              Container(
                                width: width / 11,
                                height: height / 23,
                                decoration: BoxDecoration(
                                    color: blueF3FF,
                                    borderRadius: BorderRadius.circular(8)),
                                child: Center(
                                  child: Text_Widget(
                                    text: "Riviere 1.5 L +",
                                    fontSize: font11,
                                    fontweight: wt400,
                                    color: blue3F9D,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              )
            : InkWell(
                onTap: _toggleDropdown, // Open dropdown
                child: Container(
                  height: height / 28,
                  width: width / 1.92,
                  decoration: BoxDecoration(
                    color: blueF3FF,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text_Widget(
                        text: "Add other product",
                        fontSize: font11,
                        fontweight: wt400,
                        color: blue3F9D,
                      ),
                      sizedBoxWT5,
                      Icon(
                        Icons.add,
                        color: blue3F9D,
                        size: 14,
                      ),
                      sizedBoxWT10,
                    ],
                  ),
                ),
              ),
      ],
    );
  }
}
