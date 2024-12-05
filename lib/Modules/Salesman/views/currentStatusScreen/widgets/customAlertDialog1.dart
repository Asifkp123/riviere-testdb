import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Driver/views/navBarScreen_Driver/navBarScreen_Driver.dart';
import 'package:riviere/Modules/Salesman/views/currentStatusScreen/currentStatusScreen.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class CustomAlertDialog1 extends StatefulWidget {
  final VoidCallback onSubmit;

  CustomAlertDialog1({required this.onSubmit});
  @override
  _CustomAlertDialog1State createState() => _CustomAlertDialog1State();
}

class _CustomAlertDialog1State extends State<CustomAlertDialog1> {
  String _selectedOption = 'Shortage';
  final TextEditingController _fiveGallonController = TextEditingController();
  final TextEditingController _accessoryController = TextEditingController();
  final TextEditingController _petBottleController = TextEditingController();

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
              iconName: 'assets/petBottles/b330ml.png',
              count: 0),
          SizedBox(height: 10),
          SpecialOrderStatusCard(
              text: "500 ml x 24 Pcs",
              iconName: 'assets/petBottles/b500ml.png',
              count: 0),
          SizedBox(height: 10),
          SpecialOrderStatusCard(
              text: "1.5 Ltr x 12 Pcs",
              iconName: 'assets/petBottles/b1.5l.png',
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
              text: "Mini Water Dispenser",
              iconName: 'assets/dispenser_Img.png',
              count: 0),
          SizedBox(height: 10),
          SpecialOrderStatusCard(
              text: "Manual Pump",
              iconName: "assets/manual pump.png",
              count: 0),
          SizedBox(height: 10),
          SpecialOrderStatusCard(
              text: "Tissue 1x5 150 Doubly ply",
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
                                      Navigator.pushReplacement(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                NavBarScreen_Driver(),
                                          ));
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
                  backgroundColor: blue3F9D,
                ),
              ),
              sizedBoxWT10,
              Expanded(
                child: PrimaryButton_Widget(
                  text: "Submit",
                  onPressed: () {
                    // widget.onSubmit();
                    // Navigator.of(context).pop();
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
                                      callNext(NavBarScreen_Driver(), context);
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
          // sizedBoxHT45,
        ],
      ),
    );
  }
}
