import 'package:flutter/material.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
class In_hand_Products extends StatelessWidget {
  const In_hand_Products({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteFFFF,
      appBar: Appbar_Widget(
        title: "In Hand Products",
        fontSize: 16,
        fontWeight: wt500,
        onBackPressed: () {
          Navigator.pop(context);
        },
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            sizedBoxHT25,
            Stack(
              children: [
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 15),
                  child: SizedBox(
                    width: width * 1,
                    child: Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: Image.asset(
                            "assets/blu bg2 1.png",
                            fit: BoxFit.cover,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
        
                              RichText(
                                text: TextSpan(
                                  text: '32.5',
                                  style: TextStyle(
                                    fontSize: 61,
                                    color: whiteFFFF,
                                    fontWeight: wt700,
                                  ),
                                  children: <TextSpan>[
                                    TextSpan(
                                      text: 'AED ',
                                      style: TextStyle(
                                        fontSize: 32,
                                        color: whiteFFFF,
                                        fontWeight: wt700,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
        
                              sizedBoxHT5,
                              Text_Widget(
                                text: "Deposit Amount",
                                fontSize: font10,
                                fontweight: wt400,
                                color: whiteFFFF,
                              ),
                              sizedBoxHT15,
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Positioned(
                    left: 300,
                    bottom: 118,
                    child: Image.asset("assets/Riviere logo arabic.png",scale: 4,)),
                Positioned(
                  left: 280,
                  bottom: 45,
                  child: const Stack(
                    children: [
                      SizedBox(
                        width: 70,
                        child: Icon(
                          Icons.circle,
                          size: 23,
                          color: blue7BD7,
                        ),
                      ),
                      Positioned(
                        right: 12,
                        child: Icon(
                          Icons.circle,
                          size: 23,
                          color: blueCEF3,
                        ),
                      ),
                    ],
                  ),
                ),
        
              ],
            ),
            sizedBoxHT15,
            ListView.builder(
              physics: NeverScrollableScrollPhysics(),
              itemCount: 6,
              shrinkWrap: true,
              itemBuilder: (BuildContext context, int index) {

                // Names List
                List<String> names = [
                  "Five Gallon Bottle",
                  "Mini Water Dispenser",
                  "Hot & Cool Dispenser ",
                  "Manual Pump",
                  "Rak",
                  "Others"
                ];

                // Images List
                List<String> images = [
                  "assets/Bottle.png",
                  "assets/icons/miniwaterdispenser.png",
                  "assets/hot&Cool Dispenser.png",
                  "assets/manual pump.png",
                  "assets/bottleRak.png",
                  ""
                ];

                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Stack(
                    children: [
                      Container(
                        padding: EdgeInsets.only(top: 20),
                        child: Container(
                          margin: EdgeInsets.symmetric(horizontal: 15),
                          height: height / 7,
                          width: width / 1,
                          decoration: BoxDecoration(
                              color: whiteF4F4,
                              borderRadius: BorderRadius.circular(15)),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 15, vertical: 15),
                            child: Row(
                              mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(top: 15),
                                  child: CircleAvatar(
                                    backgroundColor: whiteFFFF,
                                    radius: 35,
                                    child: Image.asset(
                                      images[index],
                                      scale: 4,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.only(top: 12),
                                  child: Column(
                                    children: [
                                      Column(
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        children: [
        
                                          Row(
                                            children: [
                                              sizedBoxWT58,
                                              Text_Widget(
                                                text: "Issued",
                                                fontSize: font10,
                                                color: grey5454,
                                                fontweight: wt400,
                                              ),
                                              sizedBoxWT10,
                                              Text_Widget(
                                                text: "Return",
                                                fontSize: font10,
                                                color: grey5454,
                                                fontweight: wt400,
                                              ),
                                              sizedBoxWT10,
                                              Text_Widget(
                                                text: "Net",
                                                fontSize: font10,
                                                color: grey5454,
                                                fontweight: wt400,
                                              )
                                            ],
                                          ),
                                          sizedBoxHT8,
                                          Row(
                                            children: [
                                              Text_Widget(
                                                text: "Deposit",
                                                fontSize: font12,
                                                color: grey5454,
                                                fontweight: wt400,
                                              ),
                                              sizedBoxWT10,
                                              Container(
                                                width: width / 12,
                                                decoration: BoxDecoration(
                                                    color: whiteFFFF),
                                                child: Center(
                                                  child: Text_Widget(
                                                    text: "5",
                                                    fontSize: font12,
                                                    color: black0000,
                                                    fontweight: wt400,
                                                  ),
                                                ),
                                              ),
                                              sizedBoxWT8,
                                              Container(
                                                width: width / 12,
                                                decoration: BoxDecoration(
                                                    color: whiteFFFF),
                                                child: Center(
                                                  child: Text_Widget(
                                                    text: "0",
                                                    fontSize: font12,
                                                    color: black0000,
                                                    fontweight: wt400,
                                                  ),
                                                ),
                                              ),
                                              sizedBoxWT8,
                                              Container(
                                                width: width / 12,
                                                decoration: BoxDecoration(
                                                    color: whiteFFFF),
                                                child: Center(
                                                  child: Text_Widget(
                                                    text: "5",
                                                    fontSize: font12,
                                                    color: grey5454,
                                                    fontweight: wt500,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                          sizedBoxHT8,
                                          Row(
                                            children: [
                                              Text_Widget(
                                                text: "Facility",
                                                fontSize: font12,
                                                color: grey5454,
                                                fontweight: wt400,
                                              ),
                                              sizedBoxWT14,
                                              Container(
                                                width: width / 12,
                                                decoration: BoxDecoration(
                                                    color: whiteFFFF),
                                                child: Center(
                                                  child: Text_Widget(
                                                    text: "5",
                                                    fontSize: font12,
                                                    color: black0000,
                                                    fontweight: wt400,
                                                  ),
                                                ),
                                              ),
                                              sizedBoxWT8,
                                              Container(
                                                width: width / 12,
                                                decoration: BoxDecoration(
                                                    color: whiteFFFF),
                                                child: Center(
                                                  child: Text_Widget(
                                                    text: "0",
                                                    fontSize: font12,
                                                    color: black0000,
                                                    fontweight: wt400,
                                                  ),
                                                ),
                                              ),
                                              sizedBoxWT8,
                                              Container(
                                                width: width / 12,
                                                decoration: BoxDecoration(
                                                    color: whiteFFFF),
                                                child: Center(
                                                  child: Text_Widget(
                                                    text: "5",
                                                    fontSize: font12,
                                                    color: black0000,
                                                    fontweight: wt400,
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
                                Padding(
                                  padding: EdgeInsets.only(top: 12),
                                  child: Column(
                                    children: [
        
                                      Text_Widget(
                                        text: "Total",
                                        fontSize: font10,
                                        color: grey5454,
                                        fontweight: wt400,
                                      ),
                                      sizedBoxHT5,
                                      Text_Widget(
                                        text: "32.5\nAED",
                                        fontSize: font15,
                                        color: blue3F9D,
                                        fontweight: wt600,
                                      ),
                                    ],
                                  ),
                                ),
        
                              ],
                            ),
        
                          ),
                        ),
                      ),
        
                      Positioned(
                        left: width / 12,
                        top: height/355,
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 15,vertical: 8),
                          // height: height / 30,
                          // width: width / 2.5,
                          decoration: BoxDecoration(
                              color: blueF3FF,
                              borderRadius: BorderRadius.circular(15)),
                          child: Center(
                            child: Text_Widget(
                              text: names[index],
                              fontSize: font14,
                              fontweight: wt500,
                              color: black1111,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            )
        
          ],
        ),
      ),
    );
  }
}
