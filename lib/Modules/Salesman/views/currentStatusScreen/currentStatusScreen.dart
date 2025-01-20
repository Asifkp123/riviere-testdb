import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Salesman/views/currentStatusScreen/widgets/customAlertDialog1.dart';
import 'package:riviere/Modules/Salesman/views/currentStatusScreen/widgets/customAlertDialog2.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/dropDownButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import 'couponBookReport.dart';

class CurrentStatusScreen extends StatefulWidget {
  CurrentStatusScreen({super.key});

  @override
  State<CurrentStatusScreen> createState() => _CurrentStatusScreenState();
}

class _CurrentStatusScreenState extends State<CurrentStatusScreen> {
  bool _showSpecialOrderSection = false;
  bool _showShortageOrderSection = false;
  List<Map<String, String>> petbottleCards = [
    {
      'text': "220 ml x 1 Carton",
      'iconName': 'assets/petBottles/b330ml.png',
      'count': '20',
    },
    {
      'text': "330 ml x 24 Pcs",
      'iconName': 'assets/petBottles/b330ml.png',
      'count': '40',
    },
    {
      'text': "500 ml x 24 Pcs",
      'iconName': 'assets/petBottles/b500ml.png',
      'count': '50',
    },
    {
      'text': "1.5 Ltr x 12 Pcs",
      'iconName': 'assets/petBottles/b1.5l.png',
      'count': '80',
    },
  ];

  List<Map<String, String>> accessoriesCards = [
    {
      'text': "Hot & Cool Dispenser",
      'iconName': 'assets/hot&Cool Dispenser.png',
      'count': '2',
    },
    {
      'text': "Bottle Rak",
      'iconName': "assets/images/bottle rak.png",
      'count': '3',
    },
    {
      'text': "Mini Water Dispenser",
      'iconName': "assets/miniwaterdispenser.png",
      'count': '10',
    },
    {
      'text': "Manual Pump",
      'iconName': "assets/manual pump.png",
      'count': '4',
    },
    {
      'text': "Tissue 1x5 150 Doubly ply",
      'iconName': "assets/Tissue.png",
      'count': '20',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: greyF3F3,
        body: Padding(
          padding: const EdgeInsets.all(14.55),
          child: ListView(
            children: [
              Container(
                height: 41,
                decoration: BoxDecoration(
                    color: whiteFFFF, borderRadius: BorderRadius.circular(8)),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text_Widget(
                      text: "Daily Closing Status : ",
                      fontSize: 12,
                      color: grey5454,
                    ),
                    Text_Widget(
                      text: "Pending",
                      fontSize: 12,
                      color: orange9500,
                    )
                  ],
                ),
              ),
              SizedBox(
                height: 22,
              ),
              Container(
                height: 108,
                width: double.infinity,
                padding:
                    const EdgeInsets.symmetric(vertical: 14, horizontal: 26),
                // margin: const EdgeInsets.symmetric(
                //   horizontal: 16,
                // ),
                decoration: BoxDecoration(
                    color: blue4E9E,
                    borderRadius: BorderRadius.circular(17),
                    image: const DecorationImage(
                      image: AssetImage('assets/bottleStatusBG_Img.png'),
                      fit: BoxFit.cover,
                    )),
                child: Column(
                  children: [
                    Text_Widget(
                      text: '5 Gallon Bottles - 50',
                      color: whiteFFFF,
                      fontSize: font14,
                      fontweight: wt600,
                    ),
                    sizedBoxHT10,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        SizedBox(
                          child: Row(
                            children: [
                              SizedBox(
                                  height: 50,
                                  child: const Image(
                                      image: AssetImage(
                                          'assets/bottleFilled_Img.png'))),
                              sizedBoxWT10,
                              SizedBox(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text_Widget(
                                      text: '30',
                                      fontSize: font14,
                                      fontweight: wt600,
                                      color: whiteFFFF,
                                    ),
                                    Text_Widget(
                                      text: 'Filled',
                                      fontSize: font12,
                                      color: whiteFFFF,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          child: Row(
                            children: [
                              SizedBox(
                                  height: 50,
                                  child: const Image(
                                      image: AssetImage(
                                          'assets/bottleEmpty_Img.png'))),
                              sizedBoxWT10,
                              SizedBox(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text_Widget(
                                      text: '20',
                                      fontSize: font14,
                                      fontweight: wt600,
                                      color: whiteFFFF,
                                    ),
                                    Text_Widget(
                                      text: 'Empty',
                                      fontSize: font12,
                                      color: whiteFFFF,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          child: Row(
                            children: [
                              SizedBox(
                                  height: 50,
                                  child: const Image(
                                      image: AssetImage(
                                          'assets/bottleDamage_Img.png'))),
                              sizedBoxWT10,
                              SizedBox(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text_Widget(
                                      text: '0',
                                      fontSize: font14,
                                      fontweight: wt600,
                                      color: whiteFFFF,
                                    ),
                                    Text_Widget(
                                      text: 'Damaged',
                                      fontSize: font12,
                                      color: whiteFFFF,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
              SizedBox(
                height: 13,
              ),
              Text_Widget(
                text: 'Pet Bottles',
                fontSize: font14,
                fontweight: wt600,
              ),
              ListView.separated(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount:
                    petbottleCards.length, // Use the length of the data list
                separatorBuilder: (context, index) =>
                    SizedBox(height: 13), // Separator widget
                itemBuilder: (context, index) {
                  final cardData = petbottleCards[
                      index]; // Get the data for the current index
                  return StatusCard(
                    text: cardData['text']!,
                    iconName: cardData['iconName']!,
                    count:
                        int.parse(cardData['count']!), // Convert count to int
                  );
                },
              ),
              SizedBox(
                height: 13,
              ),
              Text_Widget(
                text: 'Accessories',
                fontSize: font14,
                fontweight: wt600,
              ),
              SizedBox(
                height: 13,
              ),
              ListView.separated(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount:
                    accessoriesCards.length, // Use the length of the data list
                separatorBuilder: (context, index) =>
                    SizedBox(height: 13), // Separator widget
                itemBuilder: (context, index) {
                  final cardData = accessoriesCards[
                      index]; // Get the data for the current index
                  return StatusCard(
                    text: cardData['text']!,
                    iconName: cardData['iconName']!,
                    count:
                        int.parse(cardData['count']!), // Convert count to int
                  );
                },
              ),
              SizedBox(
                height: 13,
              ),
              if (_showSpecialOrderSection) SpecialOrderSection(),
              SizedBox(
                height: 13,
              ),
              if (_showShortageOrderSection) ShortageOrderSection(),
              SizedBox(
                height: 13,
              ),
              InkWell(
                  onTap: () => SpecialOrderDialog(context),
                  child: ButtonContainer(ButtonName: 'Special Order Request')),
              SizedBox(
                height: 13,
              ),
              // InkWell(
              //     onTap: () => markStorageDialog(context),
              //     child:
              //         ButtonContainer(ButtonName: 'Mark Shortage or Excess')),
              // SizedBox(
              //   height: 13,
              // ),
              InkWell(
                  onTap: () {
                    callNext(CouponBookReport(), context);
                  },
                  child: ButtonContainer(
                    ButtonName: 'Coupon Book Report',
                    buttonColor: whiteFFFF,
                  )),
            ],
          ),
        ));
  }

  void SpecialOrderDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: greyF3F3,
          insetPadding:
              const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          content: CustomAlertDialog1(
            onSubmit: () {
              setState(() {
                // Update the state to show the special order section
                _showSpecialOrderSection =
                    true; // Assuming this variable controls visibility
              });
            },
          ),
        );
      },
    );
  }

  void markStorageDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: greyF3F3,
          insetPadding: const EdgeInsets.symmetric(horizontal: 15),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          content: CustomAlertDialog2(onSubmit: () {
            setState(() {
              _showShortageOrderSection = true;
            });
          }),
        );
      },
    );
  }
}

class StatusCard extends StatelessWidget {
  const StatusCard(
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
      padding: EdgeInsets.all(8),
      height: 51,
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
          Text_Widget(
            color: black0000,
            text: count.toString(),
            fontSize: 15,
            fontweight: FontWeight.w600,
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
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 3),
            height: 40,
            decoration: BoxDecoration(
                color: greyF4F5, borderRadius: BorderRadius.circular(6)),
            child: Row(
              children: [
                Image.asset(
                  "assets/icons/package-sent.png",
                  scale: 4,
                  color: black0000,
                ),
                SizedBox(
                  width: 1,
                ),
                Text_Widget(
                  color: black0000,
                  text: count.toString(),
                  fontSize: 15,
                  fontweight: FontWeight.w600,
                ),
                Text('     ')
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ButtonContainer extends StatelessWidget {
  const ButtonContainer(
      {super.key, required this.ButtonName, this.buttonColor});

  final String ButtonName;
  final Color? buttonColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 51,
      decoration: BoxDecoration(
        color: buttonColor ??
            blueF3FF, // Default color if no buttonColor is provided
        border: Border.all(color: blue3F9D),
        borderRadius: BorderRadius.circular(25),
      ),
      child: Center(
        child: Text_Widget(
          color: blue3F9D,
          text: ButtonName,
          fontSize: 13,
          fontweight: FontWeight.w500,
        ),
      ),
    );
  }
}

class SpecialOrderSection extends StatelessWidget {
  const SpecialOrderSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Image.asset(
              "assets/icons/package-sent.png",
              scale: 4,
            ),
            Text_Widget(
              text: "Special Orders",
              fontSize: 13,
              color: black0000,
              fontweight: FontWeight.w600,
            ),
          ],
        ),
        SizedBox(
          height: 5,
        ),
        Container(
          padding: EdgeInsets.symmetric(vertical: 15, horizontal: 10),
          height: 55,
          decoration: BoxDecoration(
              color: blueF3FF, borderRadius: BorderRadius.circular(11)),
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              Container(
                height: 26,
                padding: EdgeInsets.symmetric(horizontal: 5),
                decoration: BoxDecoration(
                    color: whiteFFFF, borderRadius: BorderRadius.circular(5)),
                child: Center(
                  child: Row(
                    children: [
                      Text_Widget(
                        text: "cooler ",
                        fontSize: 13,
                        fontweight: FontWeight.w500,
                      ),
                      Text_Widget(
                        text: "2",
                        fontSize: 13,
                        fontweight: FontWeight.w500,
                      )
                    ],
                  ),
                ),
              ),
              sizedBoxWT10,
              Container(
                height: 26,
                padding: EdgeInsets.symmetric(horizontal: 5),
                decoration: BoxDecoration(
                    color: whiteFFFF, borderRadius: BorderRadius.circular(5)),
                child: Center(
                  child: Row(
                    children: [
                      Text_Widget(
                        text: "cooler ",
                        fontSize: 13,
                        fontweight: FontWeight.w500,
                      ),
                      Text_Widget(
                        text: "2",
                        fontSize: 13,
                        fontweight: FontWeight.w500,
                      )
                    ],
                  ),
                ),
              )
            ],
          ),
        )
      ],
    );
  }
}

class ShortageOrderSection extends StatelessWidget {
  const ShortageOrderSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Image.asset(
              "assets/icons/package-sent.png",
              scale: 4,
            ),
            Text_Widget(
              text: "Shortages",
              fontSize: 13,
              color: black0000,
              fontweight: FontWeight.w600,
            ),
          ],
        ),
        SizedBox(
          height: 5,
        ),
        Container(
          padding: EdgeInsets.symmetric(vertical: 15, horizontal: 10),
          height: 55,
          decoration: BoxDecoration(
              color: redD0CA, borderRadius: BorderRadius.circular(11)),
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              Container(
                height: 26,
                padding: EdgeInsets.symmetric(horizontal: 5),
                decoration: BoxDecoration(
                    color: whiteFFFF, borderRadius: BorderRadius.circular(5)),
                child: Center(
                  child: Row(
                    children: [
                      Text_Widget(
                        text: "cooler ",
                        fontSize: 13,
                        fontweight: FontWeight.w500,
                      ),
                      Text_Widget(
                        text: "2",
                        fontSize: 13,
                        fontweight: FontWeight.w500,
                      )
                    ],
                  ),
                ),
              ),
              sizedBoxWT10,
              Container(
                height: 26,
                padding: EdgeInsets.symmetric(horizontal: 5),
                decoration: BoxDecoration(
                    color: whiteFFFF, borderRadius: BorderRadius.circular(5)),
                child: Center(
                  child: Row(
                    children: [
                      Text_Widget(
                        text: "cooler ",
                        fontSize: 13,
                        fontweight: FontWeight.w500,
                      ),
                      Text_Widget(
                        text: "2",
                        fontSize: 13,
                        fontweight: FontWeight.w500,
                      )
                    ],
                  ),
                ),
              )
            ],
          ),
        )
      ],
    );
  }
}
