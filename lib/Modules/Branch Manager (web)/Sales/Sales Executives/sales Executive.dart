import 'package:ant_design_flutter/ant_design_flutter.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart' as material;
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';

class salseExecutive extends StatelessWidget {
  final List<String> leftColumnNames = [
    " Rehnman Ali",
    " Rehnman Ali",
    " Rehnman Ali",
    " Rehnman Ali",
  ];

  final List<String> rightColumnNames = [
    " Rehnman Ali",
    " Rehnman Ali",
    " Rehnman Ali",
    " Rehnman Ali",
  ];

  salseExecutive({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return material.Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Sales Executives",
                style: GoogleFonts.poppins(
                  fontSize: font13,
                  fontWeight: wt400,
                  color: material.Colors.black,
                ),
              ),
              SizedBox(height: 15),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Left Column
                  Expanded(
                    child: ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: leftColumnNames.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: EdgeInsets.only(bottom: 5),
                          child: _buildExecutiveCard(
                              context, index, leftColumnNames[index], width),
                        );
                      },
                    ),
                  ),
                  SizedBox(width: 5),
                  // Right Column
                  Expanded(
                    child: ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: rightColumnNames.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: EdgeInsets.only(bottom: 5),
                          child: _buildExecutiveCard(
                              context, index, rightColumnNames[index], width),
                        );
                      },
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildExecutiveCard(BuildContext context, int index, String name,
      double width) {
    return Container(
      decoration: BoxDecoration(
        color: whiteFFFF, 
        borderRadius: BorderRadius.circular(10), 
        border: Border.all(
            color: CupertinoColors.inactiveGray.withOpacity(0.34)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  height: 85,
                  width: width / 15.8,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    image: DecorationImage(
                      image: AssetImage("assets/images/personimg.png"),
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
                sizedBoxWT5,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text_Widget(
                            text: name,
                            fontSize: 14,
                            fontweight: FontWeight.w500,
                            color: black1111,
                          ),
                          material.InkWell(
                            onTap: () {},
                            child: material.Image.asset(
                              "assets/images/edits.png",
                              scale: 4,
                            ),
                          ),
                        ],
                      ),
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
                      sizedBoxHT3,
                      Text_Widget(
                        text: "055 7483347",
                        fontSize: 10,
                        fontweight: FontWeight.w400,
                        color: grey5454,
                      ),
                      sizedBoxHT3,
                      Text_Widget(
                        text: "EID 784 9876 1234567 1",
                        fontSize: 10,
                        fontweight: FontWeight.w400,
                        color: grey5454,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            sizedBoxHT10,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 15, vertical: 6),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(26),
                      bottomRight: Radius.circular(26),
                    ),
                    color: blueDBF3,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                        text: "In charge Route",
                        fontSize: 10,
                        fontweight: FontWeight.w400,
                        color: blue2C3F,
                      ),
                      sizedBoxWT5,
                      Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Center(
                          child: Text_Widget(
                            text: "E109",
                            fontSize: 12,
                            fontweight: FontWeight.w400,
                            color: material.Colors.black,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Row(
                    children: [
                      Spacer(),
                      material.Image.asset(
                        'assets/whatsAppButton.png',
                        scale: 2.8,
                      ),
                      sizedBoxWT5,
                      material.Image.asset(
                        'assets/callButton.png',
                        scale: 2.8,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}