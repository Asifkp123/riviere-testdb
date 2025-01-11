import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Providers/MainProvider.dart';

class RoutescreenBranch extends StatelessWidget {
   RoutescreenBranch({super.key});

   ScrollController verticalScrollCT = ScrollController();


   @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteFFFF,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 15),
          child: Column(
            children: [
              Flexible(
                fit: FlexFit.tight,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                  width: width,
                  decoration: BoxDecoration(
                    color: Colors.transparent,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(
                      color: CupertinoColors.inactiveGray.withOpacity(0.30),
                      width: 1,
                    ),
                  ),
                  child: Column(
                    children: [
                      Flexible(
                        fit: FlexFit.tight,
                        child: Consumer<MainProvider>(builder: (context, val, child) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: EdgeInsets.only(left: 8),
                                decoration: BoxDecoration(
                                    color: tableblue,
                                    borderRadius: BorderRadius.circular(8)),
                                height: 42,
                                width: width,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    SizedBox(
                                      width: width / 10,
                                      child: Text(
                                        "SL",
                                        style: GoogleFonts.poppins(
                                          color: black1111,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: width / 6,
                                      child: Text(
                                        "Routs",
                                        style: GoogleFonts.poppins(
                                          color: black1111,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: width / 6,
                                      child: Text(
                                        "Salesman",
                                        style: GoogleFonts.poppins(
                                          color: black1111,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: width / 6,
                                      child: Text(
                                        "Received Amount",
                                        style: GoogleFonts.poppins(
                                          color: black1111,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: width / 6,
                                      child: Text(
                                        "Credit Amount",
                                        style: GoogleFonts.poppins(
                                          color: black1111,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: width / 8,
                                      child: Text(
                                        "Received by",
                                        style: GoogleFonts.poppins(
                                          color: black1111,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                    Scrollbar(
                                      controller: verticalScrollCT,
                                      scrollbarOrientation:
                                      ScrollbarOrientation.right,
                                      thumbVisibility: true,
                                      thickness: 8,
                                      child: SingleChildScrollView(
                                        controller: verticalScrollCT,
                                        physics: const BouncingScrollPhysics(),
                                        padding: const EdgeInsets.only(left: 8),
                                        scrollDirection: Axis.vertical,
                                        child: child,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Flexible(
                                fit: FlexFit.tight,
                                child: SingleChildScrollView(
                                    scrollDirection: Axis.vertical,
                                    child: Consumer<MainProvider>(
                                        builder: (context, val, _) {
                                          return Container(
                                            width: width,
                                            child: Table(
                                              border: TableBorder(
                                                  horizontalInside:
                                                  BorderSide(color: grey, width: .5)),
                                              columnWidths: {
                                                0: FixedColumnWidth(width / 50),
                                                1: FixedColumnWidth(width / 10),
                                                2: FixedColumnWidth(width / 9),
                                                3: FixedColumnWidth(width / 9),
                                                4: FixedColumnWidth(width / 10),
                                                5: FixedColumnWidth(width / 8),
                                              },
                                              children: List.generate(10, (index) {
                                                Color colorRow = Colors.white;
                                                return TableRow(
                                                  decoration: BoxDecoration(
                                                    color: colorRow,
                                                  ),
                                                  children: [
                                                    TableCell(
                                                      child: Container(
                                                        // color: Colors.blueGrey,
                                                        alignment: Alignment.centerLeft,
                                                        height: height / 15,
                                                        child: Padding(
                                                          padding: const EdgeInsets.only(left: 10),
                                                          child: Text(
                                                            "1",
                                                            style: GoogleFonts.poppins(
                                                              color: black1111,
                                                              fontWeight: FontWeight.w400,
                                                              fontSize: 12,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    TableCell(
                                                      child: Container(
                                                        alignment: Alignment.center,
                                                        height: height / 13,
                                                        child: Column(
                                                          crossAxisAlignment:
                                                          CrossAxisAlignment.start,
                                                          mainAxisAlignment: MainAxisAlignment.center,
                                                          children: [
                                                            Row(
                                                              children: [
                                                                Padding(
                                                                  padding:
                                                                  const EdgeInsets
                                                                      .only(
                                                                      right: 5),
                                                                  child: Image.asset(
                                                                    "assets/images/timeline.png",
                                                                    scale: 5,
                                                                  ),
                                                                ),
                                                                Text(
                                                                  "Rout 105",
                                                                  style:
                                                                  GoogleFonts.poppins(
                                                                    color: black1111,
                                                                    fontWeight:
                                                                    FontWeight.w500,
                                                                    fontSize: 14,
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                            Text(
                                                              index == 0
                                                                  ? "Driver : Sainul Abid"
                                                                  : "Region",
                                                              style:
                                                              GoogleFonts.poppins(
                                                                color: black1111,
                                                                fontWeight:
                                                                FontWeight.w400,
                                                                fontSize: 12,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                    TableCell(
                                                      child: Container(
                                                        // color: Colors.blueGrey,
                                                        alignment: Alignment.centerLeft,
                                                        height: height / 15,
                                                        child: Text(
                                                          "Muhammed Naushad",
                                                          style: GoogleFonts.poppins(
                                                            color: black1111,
                                                            fontWeight: FontWeight.w400,
                                                            fontSize: 12,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    TableCell(
                                                      child: Container(
                                                        // color: Colors.red,
                                                        alignment: Alignment.centerLeft,
                                                        height: height / 15,
                                                        child: Center(
                                                          child: Padding(
                                                            padding:  EdgeInsets.only(right:width/20 ),
                                                            child: RichText(
                                                              text: TextSpan(
                                                                children: [
                                                                  TextSpan(
                                                                    text: '170',
                                                                    style:
                                                                    GoogleFonts.poppins(
                                                                      color: black1111,
                                                                      fontWeight:
                                                                      FontWeight.w500,
                                                                      fontSize: 16,
                                                                    ),
                                                                  ),
                                                                  TextSpan(
                                                                    text: ' AED',
                                                                    style: TextStyle(
                                                                      fontSize: 9,
                                                                      fontWeight: wt500,
                                                                      color: grey5454,
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    TableCell(
                                                      child: Container(
                                                        // color: Colors.blueGrey,
                                                        alignment: Alignment.centerLeft,
                                                        height: height / 15,
                                                        child: Center(
                                                          child: Padding(
                                                            padding:  EdgeInsets.only(right: width/20),
                                                            child: RichText(
                                                              text: TextSpan(
                                                                children: [
                                                                  TextSpan(
                                                                    text: '170',
                                                                    style:
                                                                    GoogleFonts.poppins(
                                                                      color: black1111,
                                                                      fontWeight:
                                                                      FontWeight.w500,
                                                                      fontSize: 16,
                                                                    ),
                                                                  ),
                                                                  TextSpan(
                                                                    text: ' AED',
                                                                    style: TextStyle(
                                                                      fontSize: 9,
                                                                      fontWeight: wt500,
                                                                      color: grey5454,
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    TableCell(
                                                      child: Container(
                                                        // color: Colors.red,
                                                        alignment: Alignment.centerLeft,
                                                        height: height / 15,
                                                        child: Text(
                                                          "Muhammed Naushad",
                                                          style: GoogleFonts.poppins(
                                                            color: black1111,
                                                            fontWeight: FontWeight.w500,
                                                            fontSize: 12,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                );
                                              }),
                                            ),
                                          );
                                        })),
                              ),
                            ],
                          );
                        }),
                      ),
                    ],
                  ),
                ),
              ),

            ],

              ),
        ));
  }
}
