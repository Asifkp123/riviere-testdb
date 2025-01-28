import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../../Widgets/TextFormField_Widget.dart';
import '../../../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';

class CancelAgreementScreen extends StatefulWidget {
  const CancelAgreementScreen({super.key});

  @override
  State<CancelAgreementScreen> createState() => _CancelAgreementScreenState();
}

class _CancelAgreementScreenState extends State<CancelAgreementScreen> {
  bool _isExpanded = false;

  void _toggleContainerVisibility() {
    setState(() {
      _isExpanded = !_isExpanded;
    });
  }

  int saleCount = 0;
  void incrementSale() {
    setState(() {
      saleCount++;
    });
  }

  void decrementSale() {
    if (saleCount > 0) {
      setState(() {
        saleCount--;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: const Appbar_Widget(title: "Cancel Agreement", height: 66),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
          child: Column(
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 4),
                              decoration: BoxDecoration(
                                color: blueF3FF,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Row(
                                children: [
                                  const Padding(
                                    padding: EdgeInsets.symmetric(vertical: 3),
                                    child: Icon(
                                      CupertinoIcons.person,
                                      color: blue3F9D,
                                      size: 12,
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(
                                        top: 3, bottom: 3, left: 5),
                                    child: Text_Widget(
                                      text: 'Residence Customer',
                                      fontSize: font10,
                                      color: blue3F9D,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 6),
                              decoration: BoxDecoration(
                                color: greyF4F5,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Text_Widget(
                                text: 'Deposit 3',
                                fontSize: font12,
                                color: Colors.black,
                              ),
                            ),
                            sizedBoxWT8,
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 6),
                              decoration: BoxDecoration(
                                color: greyF4F5,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Text_Widget(
                                text: 'Facility 2',
                                fontSize: font12,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    sizedBoxHT10,
                    Row(
                      children: [
                        Text_Widget(
                          text: 'Cancel Agreement',
                          fontSize: font15,
                          fontweight: wt500,
                          color: blue3F9D,
                        )
                      ],
                    ),
                    sizedBoxHT20,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                          text: 'Deposit Amount',
                          fontSize: font12,
                          fontweight: wt400,
                          color: Colors.black,
                        ),
                        Text_Widget(
                          text: '60 AED',
                          fontSize: font12,
                          fontweight: wt400,
                          color: Colors.black,
                        ),
                      ],
                    ),
                    sizedBoxHT10,
                    const Divider(
                      color: grey9B9B,
                      thickness: 1,
                    ),
                    sizedBoxHT10,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                          text: 'Return Amount',
                          fontSize: font14,
                          fontweight: wt600,
                        ),
                        Text_Widget(
                            text: '60 AED',
                            fontSize: font14,
                            fontweight: wt600,
                            color: blue3F9D),
                      ],
                    ),
                    sizedBoxHT10
                  ],
                ),
              ),
              sizedBoxHT10,
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  children: [
                    sizedBoxHT10,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text_Widget(
                              text: 'Water Dispenser',
                              fontSize: font16,
                              fontweight: wt500,
                              color: blue3F9D,
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 6),
                              decoration: BoxDecoration(
                                color: greyF4F5,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Text_Widget(
                                text: 'Deposit 0',
                                fontSize: font12,
                                color: Colors.black,
                              ),
                            ),
                            sizedBoxWT8,
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 6),
                              decoration: BoxDecoration(
                                color: greyF4F5,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Text_Widget(
                                text: 'Facility 1',
                                fontSize: font12,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    sizedBoxHT20,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          width: width / 3.7,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Image.asset(
                                "assets/images/Frame 15914.png",
                                scale: 4,
                              ),
                              Text_Widget(
                                text: 'Return',
                                fontSize: font14,
                                fontweight: wt600,
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          width: width / 3.4,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              InkWell(
                                onTap: decrementSale,
                                child: const CircleAvatar(
                                  radius: 15,
                                  backgroundColor: blueF3FF,
                                  child: Icon(
                                    CupertinoIcons.minus,
                                    color: blue3F9D,
                                    size: 18,
                                  ),
                                ),
                              ),
                              Text_Widget(
                                text: '$saleCount',
                                fontSize: font22,
                                fontweight: wt500,
                              ),
                              InkWell(
                                onTap: incrementSale,
                                child: const CircleAvatar(
                                  radius: 15,
                                  backgroundColor: blueF3FF,
                                  child: Icon(
                                    CupertinoIcons.plus,
                                    color: blue3F9D,
                                    size: 18,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    sizedBoxHT20,
                    const Divider(
                      color: grey9B9B,
                      thickness: 1,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                          text: 'Return Amount',
                          fontSize: font13,
                          fontweight: wt600,
                        ),
                        Text_Widget(
                          text: '0 AED',
                          fontSize: font13,
                          fontweight: wt600,
                          color: blue3F9D,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              sizedBoxHT10,
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14)
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Lost",
                        style:
                            TextStyle(fontSize: 16, fontWeight: FontWeight.w400)),
                    IconButton(
                      icon: Icon(
                        _isExpanded
                            ? Icons.arrow_drop_up
                            : Icons.arrow_drop_down_circle_outlined,
                      ),
                      onPressed: _toggleContainerVisibility,
                    ),
                  ],
                ),
              ),
              sizedBoxHT10,
              if (_isExpanded)
                Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 13),
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Column(
                        children: [
                          sizedBoxHT10,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text_Widget(
                                    text: 'Lost Agreement',
                                    fontSize: font16,
                                    fontweight: wt500,
                                    color: blue3F9D,
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 6),
                                    decoration: BoxDecoration(
                                      color: greyF4F5,
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    child: Text_Widget(
                                      text: 'Deposit 0',
                                      fontSize: font12,
                                      color: Colors.black,
                                    ),
                                  ),
                                  sizedBoxWT8,
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 6),
                                    decoration: BoxDecoration(
                                      color: greyF4F5,
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    child: Text_Widget(
                                      text: 'Facility 1',
                                      fontSize: font12,
                                      color: Colors.black,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          sizedBoxHT20,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SizedBox(
                                width: width / 3.7,
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Image.asset(
                                      "assets/images/water_bottle.png",
                                      scale: 4,
                                    ),
                                    Text_Widget(
                                      text: 'Lost',
                                      fontSize: font14,
                                      fontweight: wt600,
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(
                                width: width / 3.4,
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    InkWell(
                                      onTap: decrementSale,
                                      child: const CircleAvatar(
                                        radius: 15,
                                        backgroundColor: blueF3FF,
                                        child: Icon(
                                          CupertinoIcons.minus,
                                          color: blue3F9D,
                                          size: 18,
                                        ),
                                      ),
                                    ),
                                    Text_Widget(
                                      text: '$saleCount',
                                      fontSize: font22,
                                      fontweight: wt500,
                                    ),
                                    InkWell(
                                      onTap: incrementSale,
                                      child: const CircleAvatar(
                                        radius: 15,
                                        backgroundColor: blueF3FF,
                                        child: Icon(
                                          CupertinoIcons.plus,
                                          color: blue3F9D,
                                          size: 18,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          sizedBoxHT20,
                          const Divider(
                            color: grey9B9B,
                            thickness: 1,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text_Widget(
                                text: 'Amount',
                                fontSize: font13,
                                fontweight: wt600,
                              ),
                              Text_Widget(
                                text: '-20 AED',
                                fontSize: font13,
                                fontweight: wt600,
                                color: Colors.red,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    sizedBoxHT10,
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 13),
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Column(
                        children: [
                          sizedBoxHT10,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text_Widget(
                                    text: 'Water Dispenser',
                                    fontSize: font16,
                                    fontweight: wt500,
                                    color: blue3F9D,
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 6),
                                    decoration: BoxDecoration(
                                      color: greyF4F5,
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    child: Text_Widget(
                                      text: 'Deposit 0',
                                      fontSize: font12,
                                      color: Colors.black,
                                    ),
                                  ),
                                  sizedBoxWT8,
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 6),
                                    decoration: BoxDecoration(
                                      color: greyF4F5,
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    child: Text_Widget(
                                      text: 'Facility 1',
                                      fontSize: font12,
                                      color: Colors.black,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          sizedBoxHT20,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SizedBox(
                                width: width / 3.7,
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Icon(
                                      CupertinoIcons.tag,
                                      size: 24,
                                    ),
                                    Text_Widget(
                                      text: 'Lost',
                                      fontSize: font14,
                                      fontweight: wt600,
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(
                                width: width / 3.4,
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    InkWell(
                                      onTap: decrementSale,
                                      child: const CircleAvatar(
                                        radius: 15,
                                        backgroundColor: blueF3FF,
                                        child: Icon(
                                          CupertinoIcons.minus,
                                          color: blue3F9D,
                                          size: 18,
                                        ),
                                      ),
                                    ),
                                    Text_Widget(
                                      text: '$saleCount',
                                      fontSize: font22,
                                      fontweight: wt500,
                                    ),
                                    InkWell(
                                      onTap: incrementSale,
                                      child: const CircleAvatar(
                                        radius: 15,
                                        backgroundColor: blueF3FF,
                                        child: Icon(
                                          CupertinoIcons.plus,
                                          color: blue3F9D,
                                          size: 18,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          sizedBoxHT20,
                          const Divider(
                            color: grey9B9B,
                            thickness: 1,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text_Widget(
                                text: 'Amount',
                                fontSize: font13,
                                fontweight: wt600,
                              ),
                              Text_Widget(
                                text: '0 AED',
                                fontSize: font13,
                                fontweight: wt600,
                                color: blue3F9D,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              sizedBoxHT5,
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  children: [
                    sizedBoxHT5,
                    Row(
                      children: [
                        Text_Widget(
                          text: 'Summery',
                          fontSize: font14,
                          fontweight: wt500,
                        ),
                      ],
                    ),
                    sizedBoxHT10,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                          text: 'Deposit Amount',
                          fontSize: font12,
                          fontweight: wt400,
                          color: blue3F9D,
                        ),
                        Text_Widget(
                          text: '60 AED',
                          fontSize: font12,
                          fontweight: wt400,
                          color: blue3F9D,
                        ),
                      ],
                    ),
                    sizedBoxHT10,
                    Divider(
                      color: Colors.grey,
                      height: 1,
                    ),
                    sizedBoxHT10,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                          text: 'Facility Gallon Bottle (2)',
                          fontSize: font14,
                        ),
                        Text_Widget(
                          text: '0 AED',
                          fontSize: font14,
                        ),
                      ],
                    ),
                    sizedBoxHT10,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                          text: 'Deposit Gallon Bottle (2)',
                          fontSize: font14,
                        ),
                        Text_Widget(
                          text: '40 AED',
                          fontSize: font14,
                        ),
                      ],
                    ),
                    sizedBoxHT10,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                          text: 'Facility Water Dispenser (1)',
                          fontSize: font14,
                        ),
                        Text_Widget(
                          text: '0 AED',
                          fontSize: font14,
                        ),
                      ],
                    ),
                    sizedBoxHT10,
                    Row(
                      children: [
                        Container(
                          height: 16,
                          width: width / 5,
                          decoration: BoxDecoration(
                              color: redD0CA,
                              borderRadius: BorderRadius.circular(23)),
                          child: Center(
                              child: Text_Widget(
                            text: "Lost Items",
                            fontSize: 9,
                            color: Colors.red,
                          )),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                          text: 'Gallon Bottle (1)',
                          fontSize: font14,
                        ),
                        Text_Widget(
                          text: '-20 AED',
                          fontSize: font14,
                          color: Colors.red,
                        ),
                      ],
                    ),
                    sizedBoxHT5,
                    const Divider(
                      color: grey9B9B,
                      thickness: 1,
                    ),
                    sizedBoxHT5,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                          text: 'Total Return Amount ',
                          fontSize: font14,
                          fontweight: wt600,
                        ),
                        Text_Widget(
                          text: '40 AED',
                          fontSize: font14,
                          fontweight: wt600,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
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
              Divider(
                color: Colors.grey,
                height: 1,
              ),
              sizedBoxHT16,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: SecondaryButton_Widget(
                      text: 'Cancel',
                      fontSize: font14,
                      onPressed: () {
                        back(context);
                      },
                    ),
                  ),
                  const SizedBox(width: 5),
                  Expanded(
                    child: PrimaryButton_Widget(
                      text: 'Submit',
                      fontSize: font14,
                      onPressed: () {
                        // Validate the form before sending request
                        // if (_formKey.currentState?.validate() ?? false) {
                        //   callNext(StoreOperators(), context);
                        // }
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class UnBoldTextRow extends StatelessWidget {
  const UnBoldTextRow({super.key, required this.text, required this.amount});
  final String text;
  final String amount;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text_Widget(
          text: text,
          fontSize: font13,
          fontweight: wt400,
        ),
        Text_Widget(
          text: '$amount AED',
          fontSize: font15,
          fontweight: wt400,
        ),
      ],
    );
  }
}

class BoldTextRow extends StatelessWidget {
  const BoldTextRow({super.key, required this.text, required this.amount});
  final String text;
  final String amount;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text_Widget(
          text: text,
          fontSize: font13,
          fontweight: wt600,
        ),
        Text_Widget(
          text: '$amount AED',
          fontSize: font15,
          fontweight: wt600,
          color: blue3F9D,
        ),
      ],
    );
  }
}

class DropdownContainer extends StatefulWidget {
  @override
  _DropdownContainerState createState() => _DropdownContainerState();
}

class _DropdownContainerState extends State<DropdownContainer> {
  String? selectedValue;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Dropdown Button Example"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            DropdownButton<String>(
              value: selectedValue,
              hint: Text("Select an option"),
              items: <String>['Option 1', 'Option 2', 'Option 3']
                  .map<DropdownMenuItem<String>>((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
              onChanged: (String? newValue) {
                setState(() {
                  selectedValue = newValue;
                });
              },
            ),
            SizedBox(height: 20),
            if (selectedValue != null)
              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.blueAccent,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  'You selected: $selectedValue',
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
