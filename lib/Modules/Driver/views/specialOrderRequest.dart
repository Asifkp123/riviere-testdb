import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Store/storeOperator/showAddStoreOperatorDialog.dart';

import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../Provider/Driver_provider.dart';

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
          child: CustomAlertDialog(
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
          SizedBox(height: 10),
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
          SizedBox(height: 10),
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
          Expanded(
            child: Text_Widget(
              text: text,
              color: black0000,
              fontSize: 13,
              fontweight: FontWeight.w400,
            ),
          ),
          //   Spacer(),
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



void showSpecialOrderDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Dialog(
          insetPadding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: SpecialOrderRequest(),
        ),
      );
    },
  );
}




class SpecialOrderRequest extends StatefulWidget {
  @override
  _SpecialOrderRequestState createState() => _SpecialOrderRequestState();
}

class _SpecialOrderRequestState extends State<SpecialOrderRequest> {
  final Map<String, int> quantities = {
    "5 Gallon Bottle": 0,
    "350 ML": 0,
    "500 ML": 0,
    "1 L": 10,
    "Dispenser": 2,
    "Cooler": 0,
    "Bottle Rack": 0,
  };

  final List<Map<String, String>> fiveGallonList = [
    {"title": "5 Gallon Bottle", "image": "assets/petBottles/petBottle.png"},
  ];

  final List<Map<String, String>> petBottlesList = [
    {"title": "350 ML", "image": "assets/petBottles/petBottle.png"},
    {"title": "500 ML", "image": "assets/petBottles/petBottle.png"},
    {"title": "1 L", "image": "assets/petBottles/petBottle.png"},
    {"title": "1 L", "image": "assets/petBottles/petBottle.png"},

  ];

  final List<Map<String, String>> accessoriesList = [
    {"title": "Dispenser", "image": "assets/petBottles/petBottle.png"},
    {"title": "Cooler", "image": "assets/petBottles/petBottle.png"},
    {"title": "Bottle Rack", "image": "assets/petBottles/petBottle.png"},
    {"title": "Bottle Rack", "image": "assets/petBottles/petBottle.png"},
    {"title": "Bottle Rack", "image": "assets/petBottles/petBottle.png"},
  ];

  Widget _buildListItem(String title, String imagePath) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 10, horizontal: 15),
      margin: EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 5),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Image.asset(imagePath, width: 40, height: 40),
              SizedBox(width: 10),
              Text(title, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
            ],
          ),
          Row(
            children: [
              IconButton(
                icon: Icon(Icons.remove_circle_outline, color: Colors.grey),
                onPressed: () {
                  setState(() {
                    quantities[title] = (quantities[title] ?? 0) - 1;
                    if (quantities[title]! < 0) {
                      quantities[title] = 0; // Negative count avoid ചെയ്യാൻ
                    }
                  });
                },
              ),
              Text(
                "${quantities[title] ?? 0}",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              IconButton(
                icon: Icon(Icons.add_circle_outline, color: Colors.blue),
                onPressed: () {
                  setState(() {
                    quantities[title] = (quantities[title] ?? 0) + 1;
                  });
                },
              ),
            ],
          ),

        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<DriverProvider>(
      builder: (context2,value,child) {
        return Container(
          decoration: BoxDecoration(
              color: whiteF7F7,
            borderRadius: BorderRadius.circular(12)
          ),
          padding: EdgeInsets.all(16),
          width:double.infinity,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text("Select Items", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                SizedBox(height: 10),
            
                // 5 Gallon List
                Text("5 Gallon Bottle", style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.black)),
                sizedBoxHT10,
                ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: value.fiveGallonList.length,
                  itemBuilder: (context, index) {
                    return _buildListItem(
                    value.fiveGallonList[index].productName,
                      fiveGallonList[index]["image"]!,
                    );
                  },
                ),
                SizedBox(height: 10),
            
                // Pet Bottles List
                Text("Pet Bottles", style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.black)),
                sizedBoxHT10,
                ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: value.petBottlesList.length,
                  itemBuilder: (context, index) {
                    return _buildListItem(
                      value.petBottlesList[index].productName,
                      petBottlesList[index]["image"]!,
                    );
                  },
                ),
                SizedBox(height: 10),
            
                // Accessories List
                Text("Accessories", style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.black)),
                sizedBoxHT10,
                ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: value.accessoriesList.length,
                  itemBuilder: (context, index) {
                    return _buildListItem(
                      value.accessoriesList[index].productName,
                      accessoriesList[index]["image"]!,
                    );
                  },
                ),
                SizedBox(height: 15),
            
                // Buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: SecondaryButton_Widget(
                        text: "Cancel",
                        onPressed: () {
                         back(context);
                        },
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: PrimaryButton_Widget(
                        text: "Submit",
                        onPressed: () {
                          final provider = Provider.of<DriverProvider>(context, listen: false);


                          quantities.forEach((name, count) {
                            if (count > 0) {
                              provider.addShortageItem(name, count);
                            }
                          });

                          // provider.submitShortageToFirebase();
                          back(context);
                        },
                        textColor: Colors.white,
                        fontSize: 13,
                        fontweight: FontWeight.w600,
                      ),
                    )
                  ],
                ),
              ],
            ),
          ),
        );
      }
    );
  }

}
