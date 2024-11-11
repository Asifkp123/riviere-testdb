import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class CancelAgreementScreen extends StatefulWidget {
  const CancelAgreementScreen({super.key});

  @override
  State<CancelAgreementScreen> createState() => _CancelAgreementScreenState();
}

class _CancelAgreementScreenState extends State<CancelAgreementScreen> {
  int saleCount = 0;

  get depositQuantity => null;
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
      appBar: Appbar_Widget(title: "Cancel Agreement", height: 66),
      body: Padding(
        padding: const EdgeInsets.all(14.55),
        child: ListView(
          children: [
            Container(
                padding: const EdgeInsets.symmetric(
                  vertical: 23,
                  horizontal: 12,
                ),
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            //  constraints: BoxConstraints(maxWidth: width/1.8,),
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
                                    size: 13,
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(
                                      top: 3, bottom: 3, left: 5),
                                  child: Text_Widget(
                                    text: 'Residency Customer',
                                    fontSize: font11,
                                    color: blue3F9D,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Spacer(),
                          Container(
                            height: 23,
                            padding: EdgeInsets.symmetric(horizontal: 9),
                            decoration: BoxDecoration(
                                color: greyF4F5,
                                borderRadius: BorderRadius.circular(46)),
                            child: Center(
                              child: Text_Widget(
                                fontweight: FontWeight.w400,
                                fontSize: 12,
                                text: "Deposit 0",
                              ),
                            ),
                          ),
                          SizedBox(
                            width: 8,
                          ),
                          Container(
                            height: 23,
                            padding: EdgeInsets.symmetric(horizontal: 9),
                            decoration: BoxDecoration(
                                color: greyF4F5,
                                borderRadius: BorderRadius.circular(46)),
                            child: Center(
                              child: Text_Widget(
                                fontweight: FontWeight.w400,
                                fontSize: 12,
                                text: "Facility 1",
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 7,
                      ),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text_Widget(
                          text: 'Water Dispenser',
                          fontSize: font16,
                          fontweight: wt500,
                          color: blue3F9D,
                        ),
                      ),
                      SizedBox(
                        height: 23.5,
                      ),
                      UnBoldTextRow(text: 'Deposit Amount', amount: '60'),
                      sizedBoxHT10,
                      const Divider(
                        color: grey9B9B,
                        thickness: 1,
                      ),
                      BoldTextRow(text: "Return Amount", amount: '60'),
                    ])),
            SizedBox(
              height: 14.5,
            ),
            Container(
              padding: const EdgeInsets.symmetric(
                vertical: 23,
                horizontal: 12,
              ),
              decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Text_Widget(
                        text: 'Water Dispenser',
                        fontSize: font16,
                        fontweight: wt500,
                        color: blue3F9D,
                      ),
                      Spacer(),
                      Container(
                        height: 23,
                        padding: EdgeInsets.symmetric(horizontal: 9),
                        decoration: BoxDecoration(
                            color: greyF4F5,
                            borderRadius: BorderRadius.circular(46)),
                        child: Center(
                          child: Text_Widget(
                            fontweight: FontWeight.w400,
                            fontSize: 12,
                            text: "Deposit 0",
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 8,
                      ),
                      Container(
                        height: 23,
                        padding: EdgeInsets.symmetric(horizontal: 9),
                        decoration: BoxDecoration(
                            color: greyF4F5,
                            borderRadius: BorderRadius.circular(46)),
                        child: Center(
                          child: Text_Widget(
                            fontweight: FontWeight.w400,
                            fontSize: 12,
                            text: "Facility 1",
                          ),
                        ),
                      ),
                    ],
                  ),
                  sizedBoxHT20,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Image.asset(
                              "assets/icons/assignment_returned.png",
                              scale: 1.1,
                            ),
                            SizedBox(
                              width: 16,
                            ),
                            Text_Widget(
                              text: 'Return',
                              fontSize: 14,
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
                              fontSize: font20,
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
                  BoldTextRow(text: "Return Amount", amount: '0'),
                ],
              ),
            ),
          ],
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
            if (selectedValue != null) // Show container only if an option is selected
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