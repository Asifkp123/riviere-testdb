import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Store/storeOperator/showAddStoreOperatorDialog.dart';
import 'package:riviere/Modules/Salesman/views/currentStatusScreen/widgets/customAlertDialog1.dart';
import 'package:riviere/Widgets/AlertBoxes/AlertBox_ProcessCompleted.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class specialOrderRequest extends StatelessWidget {
  const specialOrderRequest({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Special Order Request',
        onBackPressed: () {
          Navigator.pop(context);
        },
        height: height / 12.7,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
          child: CustomAlertDialog1(
            onSubmit: () {},
          ),
        ),
      ),
    );
  }
}

class CustomAlertDialog extends StatelessWidget {
  final VoidCallback onSubmit;

  CustomAlertDialog({required this.onSubmit});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SpecialOrderStatusCard(
              text: "5 Gallon Bottle",
              iconName: 'assets/bottleFilled_Img.png',
              count: 0),
          SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.only(left: 10.0),
            child: Text("Pet Bottles"),
          ),
          SizedBox(height: 10),
          SpecialOrderStatusCard(
              text: "220 ml x 1 Carton",
              iconName: 'assets/petBottles/220ml.png',
              count: 0),
          SpecialOrderStatusCard(
              text: "330 ml x 24 Pcs",
              iconName: 'assets/petBottles/220ml.png',
              count: 0),
          SizedBox(height: 10),
          SpecialOrderStatusCard(
              text: "500 ml x 24 Pcs",
              iconName: 'assets/petBottles/220ml.png',
              count: 0),
          SizedBox(height: 10),
          SpecialOrderStatusCard(
              text: "1.5 Ltr x 12 Pcs",
              iconName: 'assets/petBottles/220ml.png',
              count: 0),
          SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.only(left: 10.0),
            child: Text("Accessories"),
          ),
          SizedBox(height: 10),
          SpecialOrderStatusCard(
              text: "Hot&Cool Dispenser",
              iconName: 'assets/hot&Cool Dispenser.png',
              count: 0),
          SpecialOrderStatusCard(
              text: "Mini Water Disp",
              iconName: 'assets/miniwaterdispenser.png',
              count: 0),
          SizedBox(height: 10),
          SpecialOrderStatusCard(
              text: "Manual Pump",
              iconName: "assets/manual pump.png",
              count: 0),
          SizedBox(height: 10),
          SpecialOrderStatusCard(
              text: "Tissue 1x5 150 Double Ply ",
              iconName: "assets/Tissue.png",
              count: 0),
          SizedBox(height: 10),
          SpecialOrderStatusCard(
              text: "Bottle Rak", iconName: "assets/bottleRak.png", count: 0),
          SizedBox(height: 10),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: SecondaryButton_Widget(
                  text: "Cancel",
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return AlertDialog(
                          backgroundColor: whiteFFFF,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          content: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text_Widget(
                                text: 'Cancel Order',
                                fontSize: font16,
                                fontweight: wt500,
                              ),
                              Text_Widget(
                                text:
                                    'Are you sure you want to cancel this order?',
                                fontSize: font12,
                                fontweight: wt400,
                              ),
                              sizedBoxHT10,
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  InkWell(
                                    onTap: () {
                                      Navigator.pop(context);
                                    },
                                    child: Container(
                                      height: height / 23,
                                      width: width / 5,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(8),
                                        color: blue3F9D,
                                      ),
                                      child: Center(
                                        child: Text_Widget(
                                          text: "Cancel",
                                          fontSize: font14,
                                          fontweight: wt600,
                                          color: whiteFFFF,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
              sizedBoxWT10,
              Expanded(
                child: PrimaryButton_Widget(
                  text: "Submit",
                  onPressed: () {
                    onSubmit();
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return AlertDialog(
                          backgroundColor: whiteFFFF,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          content: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text_Widget(
                                text: 'Submit Request',
                                fontSize: font16,
                                fontweight: wt500,
                              ),
                              Text_Widget(
                                text:
                                    'Are you sure you want to submit this request?',
                                fontSize: font12,
                                fontweight: wt400,
                              ),
                              sizedBoxHT10,
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  InkWell(
                                    onTap: () {
                                      Navigator.pop(context);
                                      Navigator.pop(context);
                                    },
                                    child: Container(
                                      height: height / 23,
                                      width: width / 5,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(8),
                                        color: blue3F9D,
                                      ),
                                      child: Center(
                                        child: Text_Widget(
                                          text: "Submit",
                                          fontSize: font14,
                                          fontweight: wt600,
                                          color: whiteFFFF,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        );
                      },
                    );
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
      ),
    );
  }
}

class SpecialOrderStatusCard extends StatelessWidget {
  const SpecialOrderStatusCard(
      {super.key,
      required this.text,
      required this.iconName,
      required this.count});
  final String text;
  final String iconName;
  final int count;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 12),
      height: 65,
      decoration: BoxDecoration(
          color: whiteFFFF, borderRadius: BorderRadius.circular(13)),
      child: Row(
        children: [
          Container(
            height: 37,
            width: 37,
            decoration: BoxDecoration(
              color: whiteFFFF,
              borderRadius: BorderRadius.circular(9),
              boxShadow: const [
                BoxShadow(
                  color: Color.fromARGB(255, 155, 150, 150),
                  spreadRadius: 0.05,
                  offset: Offset(.05, 0.05),
                ),
              ],
            ),
            child: Center(
              child: Image.asset(iconName),
            ),
          ),
          SizedBox(
            width: 8,
          ),
          Text_Widget(
            text: text,
            color: black0000,
            fontSize: 13,
            fontweight: FontWeight.w400,
          ),
          Spacer(),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: 10,
            ),
            //height: 40,
            decoration: BoxDecoration(
                color: greyF4F5, borderRadius: BorderRadius.circular(6)),
            child: Row(
              children: [
                Image.asset(
                  "assets/icons/package-sent.png",
                  scale: 4,
                  color: black0000,
                ),

                // Text_Widget(
                //   color: black0000,
                //   text: count.toString(),
                //   fontSize: 15,
                //   fontweight: FontWeight.w600,
                // ),
                TextFormField(
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    constraints: BoxConstraints(maxWidth: 40),
                    contentPadding: EdgeInsets.only(left: 3, bottom: 4),
                  ),
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
                  textAlign: TextAlign.left,
                  initialValue: count.toString(),
                  inputFormatters: [
                    LengthLimitingTextInputFormatter(3),
                  ],
                ),
                //Text('     ')
              ],
            ),
          ),
        ],
      ),
    );
  }
}
