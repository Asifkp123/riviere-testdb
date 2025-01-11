


import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../../Widgets/searchBar_Widget.dart';
import '../../../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';

List<String> routeNumbers=["111","123","345","349"];

void showAddSalesExicutiveDialogGM(
    BuildContext context) {
  var height = MediaQuery
      .of(context)
      .size
      .height;
  var width = MediaQuery
      .of(context)
      .size
      .width;
  showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          insetPadding: EdgeInsets.symmetric(horizontal: 15),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.0),
          ),
          backgroundColor:  whiteF4F4,
          child: Container(
            width: width,
            padding: const EdgeInsets.only(
                right: 24, left: 24, top: 40, bottom: 20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20.0),
            ),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Text_Widget(
                    text: 'Add Sales Executive',
                    fontSize: font14,
                    fontweight: wt600,
                    color: black1111,
                  ),
                  sizedBoxHT10,
                  Container(
                    decoration: BoxDecoration(
                      borderRadius:   BorderRadius.circular(30),
                      boxShadow: [BoxShadow(
                        color: whiteEBEB,
                        spreadRadius:-5,
                        blurRadius:1,
                        offset: Offset(1, -6),)],
                    ),
                    child: SearchBar_Widget(
                        length: 600,
                        borderRadius:30,
                        borderColor: grey9B9B,
                        label: 'Search ',
                        iconSize: 18,
                        iconColor: grey8181,
                        fontSize:font14),
                  ),
                  ListView.builder(
                      shrinkWrap: true,
                      itemCount: 5,
                      itemBuilder: (context, i) {
                        return Container(
                          width: 630,
                          padding: const EdgeInsets.all(8),
                          margin: EdgeInsets.only(bottom: 10),
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(14),
                            border:Border.all(color: whiteEEEE),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              children: [
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      height: 90,
                                      width: 90,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(17),
                                        image: DecorationImage(
                                          image: AssetImage("assets/images/Ahsan.png"),
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: width/100,),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text_Widget(
                                            text: "Ahsan Abdullah",
                                            fontSize: 14,
                                            fontweight: FontWeight.w500,
                                            color: black1111,
                                          ),
                                          SizedBox(width:width/192),
                                          Row(
                                            // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Expanded(
                                                child: Column(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    RichText(
                                                      text: TextSpan(
                                                        children: [
                                                          TextSpan(
                                                            text: "EMP ID ",
                                                            style: GoogleFonts.poppins(
                                                              fontSize: 10,
                                                              color: grey5454,
                                                              fontWeight: FontWeight.w400,
                                                            ),
                                                          ),
                                                          TextSpan(
                                                            text: "1030",
                                                            style: GoogleFonts.poppins(
                                                              fontSize: 12,
                                                              color: blue008E,
                                                              fontWeight: FontWeight.w600,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    SizedBox(width:width/192),
                                                    const Text_Widget(
                                                      text: "055 7483347",
                                                      fontSize: 10,
                                                      fontweight: FontWeight.w400,
                                                      color: grey5454,
                                                    ),
                                                    SizedBox(width:width/192),
                                                    const Text_Widget(
                                                      text: "EID 784 9876 12345671",
                                                      fontSize: 10,
                                                      fontweight: FontWeight.w400,
                                                      color: grey5454,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              sizedBoxHT20,
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),

                                  ],
                                ),

                                sizedBoxHT10,
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [Row(
                                    children: [
                                      Row(
                                        children: [
                                          Row(
                                            children: [
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  routeNumbers.length > 1
                                                      ? Container(
                                                    padding: const EdgeInsets.only(top: 1, left: 6, right: 6, bottom: 1),
                                                    decoration: const BoxDecoration(
                                                      borderRadius: BorderRadius.only(
                                                        topRight: Radius.circular(26),
                                                        bottomRight: Radius.circular(26),
                                                      ),
                                                      color: blueDBF3,
                                                    ),
                                                    child: Row(
                                                      children: [
                                                        const Text_Widget(
                                                          text: "In charge Route",
                                                          fontSize: 10,
                                                          fontweight: FontWeight.w400,
                                                          color: blue2C3F,
                                                        ),
                                                        sizedBoxWT5,

                                                        SingleChildScrollView(
                                                          scrollDirection: Axis.horizontal,
                                                          child: Row(
                                                            children: [
                                                              ...routeNumbers.map((route) {
                                                                return Padding(
                                                                  padding: const EdgeInsets.only(left: 5),
                                                                  child: Container(
                                                                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                                                    decoration: BoxDecoration(
                                                                      color: whiteFFFF,
                                                                      borderRadius: BorderRadius.circular(18),
                                                                    ),
                                                                    child: Center(
                                                                      child: Text_Widget(
                                                                        text: route,
                                                                        fontSize: 12,
                                                                        fontweight: FontWeight.w400,
                                                                        color: Colors.black,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                );
                                                              }),
                                                            ],
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  )
                                                      : Container(
                                                    padding: const EdgeInsets.only(top: 1, left: 6, right: 6, bottom: 1),
                                                    decoration: const BoxDecoration(
                                                      borderRadius: BorderRadius.only(
                                                        topRight: Radius.circular(26),
                                                        bottomRight: Radius.circular(26),
                                                      ),
                                                      color: blueDBF3,
                                                    ),
                                                    child: Row(
                                                      children: [
                                                        const Text_Widget(
                                                          text: "In charge Route",
                                                          fontSize: 10,
                                                          fontweight: FontWeight.w400,
                                                          color: blue2C3F,
                                                        ),
                                                        sizedBoxWT5,
                                                        Container(
                                                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                                          decoration: BoxDecoration(
                                                            color: whiteFFFF,
                                                            borderRadius: BorderRadius.circular(18),
                                                          ),
                                                          child: Center(
                                                            child: Text_Widget(
                                                              text: routeNumbers[0],
                                                              fontSize: 12,
                                                              fontweight: FontWeight.w400,
                                                              color: Colors.black,
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  sizedBoxWT5,
                                                ],

                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),Row(
                                    children: [
                                      Image.asset(
                                        'assets/whatsAppButton.png',
                                        scale: 2.8,
                                      ),
                                      SizedBox(width:width/192),
                                      Image.asset(
                                        'assets/callButton.png',
                                        scale: 2.8,
                                      ),
                                    ],
                                  ),],)

                              ],
                            ),
                          ),
                        );
                      }
                  )

                ],
              ),
            ),
          ),
        );
      });
}

void showChangeRouteDialogGM(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return AlertDialog(
        backgroundColor: whiteF4F4,
        insetPadding: const EdgeInsets.symmetric(horizontal: 10),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        content: Container(
          width: 400,
          padding: const EdgeInsets.symmetric(vertical: 1),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              sizedBoxHT10,
              Text_Widget(
                text: 'Change Route',
                fontSize: font14,
                fontweight: wt600,
                color: black1111,
              ),
              const DropDownButton_Widget(items: ['Dubai','Ajman','Sharjah',],label: 'Change Route',title: 'Region',),
              sizedBoxHT10,
              const DropDownButton_Widget(items: ['101',' 102','103','104','105'],label: 'Change Route',title: 'Change to',),
              sizedBoxHT20,
              const DropDownButton_Widget(items: ['Salesman A',' 102Salesman B','Salesman B','Salesman C','Salesman D'],label: 'Change Route',title: 'Building Section',),
              sizedBoxHT20,
              Row(
                children: [
                  Expanded(
                      child: SecondaryButton_Widget(
                          text: 'Cancel',
                          onPressed: () {
                            Navigator.pop(context);
                          })),
                  sizedBoxWT10,
                  Expanded(
                    child: PrimaryButton_Widget(
                      text: "Submit",
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    },
  );
}
