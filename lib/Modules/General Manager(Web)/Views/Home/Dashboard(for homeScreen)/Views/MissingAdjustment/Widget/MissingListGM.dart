import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Controllers/generalcontroller.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../../../../Constants/SizedBox.dart';
import '../../../../../../../../Constants/fontSize.dart';
import '../../../../../../../../Constants/fontWeights.dart';
import '../../../../../../../../Constants/myColors.dart';

Widget MissingbuildListGM(BuildContext context, GeneralProvider generalValue) {
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  List<String> Region = [
    "Dubai",
    "Dubai",
    "Dubai",
    "Dubai",
  ];
  List<String> name = [
    "Arif Khan",
    "Arif Khan",
    "Arif Khan",
    "Arif Khan",
  ];
  List<String> Route = [
    "Route 109",
    "Route 109",
    "Route 109",
    "Route 109",
  ];
  List<String> Price = [
    "40 AED ",
    "40 AED ",
    "40 AED ",
    "40 AED ",
  ];
  List<String> bottleName = [
    "Filled Five Gallon Bottle",
    "Filled Five Gallon Bottle",
    "Filled Five Gallon Bottle",
    "Filled Five Gallon Bottle",
  ];

  return SingleChildScrollView(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        sizedBoxHT20,
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 4),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Container(
                    width: width / 4.95,
                    padding: EdgeInsets.all(width / 91.42),
                    decoration: BoxDecoration(
                        color: blueDAEE,
                        borderRadius: BorderRadius.circular(width / 128)),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Image.asset(
                          "assets/icons/user-group.png",
                          width: width / 38.78,
                          height: width / 38.78,
                          color: blue008E,
                        ),
                        sizedBoxWT10,
                        Flexible(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("4",
                                  overflow: TextOverflow.ellipsis,
                                  style: GoogleFonts.inter(
                                    color: black1111,
                                    fontWeight: FontWeight.w600,
                                    fontSize: width / 80,
                                  )),
                              Text("Customers",
                                  overflow: TextOverflow.ellipsis,
                                  style: GoogleFonts.inter(
                                    color: grey5454,
                                    fontWeight: FontWeight.w500,
                                    fontSize: width / 142.22,
                                  )),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                ),
                sizedBoxWT20,
                Container(
                  width: width / 4.95,
                  padding: EdgeInsets.all(width / 91.42),
                  decoration: BoxDecoration(
                      color: blueDAEE,
                      borderRadius: BorderRadius.circular(width / 128)),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Image.asset(
                        "assets/web/icons/emptyGallonBottleNew.png",
                        width: width / 38.78,
                        height: width / 38.78,
                        color: blue008E,
                      ),
                      sizedBoxWT10,
                      Flexible(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("8",
                                overflow: TextOverflow.ellipsis,
                                style: GoogleFonts.inter(
                                  color: black1111,
                                  fontWeight: FontWeight.w600,
                                  fontSize: width / 80,
                                )),
                            Text(
                              "5 Gallon Bottles",
                              overflow: TextOverflow.ellipsis,
                              style: GoogleFonts.inter(
                                color: grey5454,
                                fontWeight: FontWeight.w500,
                                fontSize: width / 142.22,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        sizedBoxHT15,
        ListView.builder(
          itemCount: Region.length,
          shrinkWrap: true,
          physics: ScrollPhysics(),
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                    // color: Colors.blue,
                    border: Border.all(color: whiteF1F1),
                    borderRadius: BorderRadius.circular(12)),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Image.asset(
                                    "assets/images/location.png",
                                    height: 20,
                                  ),
                                  sizedBoxWT5,
                                  Text_Widget(
                                    text: Region[index],
                                    fontSize: 14,
                                    fontweight: FontWeight.w600,
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  Image.asset(
                                    "assets/images/routeimg.png",
                                    height: 24,
                                    color: black1111,
                                  ),
                                  sizedBoxWT5,
                                  Text_Widget(
                                    text: Route[index],
                                    fontSize: 14,
                                    fontweight: FontWeight.w600,
                                  )
                                ],
                              ),
                              Row(
                                children: [
                                  Text_Widget(
                                    text: "40 AED ",
                                    fontSize: 14,
                                    fontweight: FontWeight.w600,
                                    color: red3B30,
                                  )
                                ],
                              )
                            ],
                          ),
                          sizedBoxHT10,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text_Widget(
                                text: name[index],
                                fontSize: 14,
                                fontweight: FontWeight.w500,
                                color: grey5454,
                              ),
                              Text_Widget(
                                text: '23/08/2025',
                                fontSize: 14,
                                fontweight: FontWeight.w500,
                                color: grey5454,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      width: 24,
                    ),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text_Widget(
                                text: bottleName[index],
                                fontSize: 14,
                                fontweight: FontWeight.w600,
                                color: black1111,
                                textAlign: TextAlign.left,
                              ),
                              Consumer<GeneralProvider>(
                                  builder: (context, gValue, child) {
                                return Row(
                                  children: [
                                    GestureDetector(
                                      onTap: () {
                                        gValue.decrementMA(index);
                                      },
                                      child: CircleAvatar(
                                        backgroundColor: blueF3FF,
                                        radius: 15,
                                        child: Icon(
                                          Icons.remove,
                                          color: violet3F9D,
                                        ),
                                      ),
                                    ),
                                    sizedBoxWT10,
                                    Text_Widget(
                                      text: "${gValue.getCount(index)}",
                                      fontSize: 16,
                                      fontweight: FontWeight.w500,
                                      color: black1111,
                                      textAlign: TextAlign.center,
                                    ),
                                    sizedBoxWT10,
                                    GestureDetector(
                                      onTap: () {
                                        gValue.incrementMA(index);
                                      },
                                      child: CircleAvatar(
                                        backgroundColor: blueF3FF,
                                        radius: 15,
                                        child: Icon(
                                          Icons.add,
                                          color: violet3F9D,
                                        ),
                                      ),
                                    ),
                                  ],
                                );
                              }),
                            ],
                          ),
                          sizedBoxHT10,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                height: 40,
                                width: 250,
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(30),
                                    border: Border.all(color: grey5454)),
                                child: Center(
                                    child: Text_Widget(
                                  text: "Reject",
                                  fontSize: 14,
                                  fontweight: FontWeight.w600,
                                  color: red3B30,
                                )),
                              ),
                              Container(
                                height: 40,
                                width: 250,
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(30),
                                    border: Border.all(color: grey5454)),
                                child: Center(
                                    child: Text_Widget(
                                  text: "Approve",
                                  fontSize: 14,
                                  fontweight: FontWeight.w600,
                                  color: greenC759,
                                )),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    // sizedBoxWT10,
                  ],
                ),
              ),
            );
          },
        )
      ],
    ),
  );
}
