import 'package:ant_design_flutter/ant_design_flutter.dart';
import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/myColors.dart';

Widget ProductWise_ListFor_SalesExicutive(BuildContext context,int index){
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  return  Container(
    width: width,height: height,
    child: SingleChildScrollView(
      child: Column(
        children: [
          sizedBoxHT10,
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 13),
            child: Container(
              width: width,
              height: 80,
              decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                      color: CupertinoColors.inactiveGray
                          .withOpacity(0.34),
                      width: 1)
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6,horizontal: 8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text("Five Gallon Bottle",
                              style: GoogleFonts.inter(
                                color: grey5454,
                                fontWeight: FontWeight.w500,
                                fontSize: 11,
                              )
                          ),
                          sizedBoxHT10,
                          Row(
                            children: [
                              Container(
                                height: 35,
                                width: 40,
                                decoration: BoxDecoration(
                                    borderRadius:
                                    BorderRadius.circular(10),
                                    color: Colors.transparent,
                                    border: Border.all(
                                        color: CupertinoColors
                                            .inactiveGray
                                            .withOpacity(0.10),
                                        width: 1),
                                    image: DecorationImage(
                                      image: AssetImage(
                                          "assets/Bottle.png"),
                                      scale: 2,
                                    )),
                              ),
                              Text("Five Gallon Bottle",
                                  style: GoogleFonts.inter(
                                    color: grey5454,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 11,
                                  )
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Column(
                     children: [
                       Text("Quantity ",
                           style: GoogleFonts.inter(
                             color: grey5454,
                             fontWeight: FontWeight.w500,
                             fontSize: 11,
                           )),
                       sizedBoxHT18,
                       Text("400",
                           style: GoogleFonts.inter(
                             color: Colors.black,
                             fontWeight: FontWeight.w600,
                             fontSize: 12,
                           )),
                     ],
                    ),
                    Column(
                      children: [
                        Text("Amount",
                            style: GoogleFonts.inter(
                              color: grey5454,
                              fontWeight: FontWeight.w500,
                              fontSize: 11,
                            )),
                        sizedBoxHT18,
                        Text("4,000 AED",
                            style: GoogleFonts.inter(
                              color: Colors.black,
                              fontWeight: FontWeight.w600,
                              fontSize: 12,
                            ))
                      ],
                    )
                  ],
                ),
              ),
            ),
          ),
          sizedBoxHT10,
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 13),
            child: Container(
              width: width,
              height: 250,
              decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                      color: CupertinoColors.inactiveGray
                          .withOpacity(0.34),
                      width: 1)),
              child: Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: 12, vertical: 5),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Pet Bottles",
                        style: GoogleFonts.inter(
                          color: grey5454,
                          fontWeight: FontWeight.w500,
                          fontSize: 11,
                        )),
      
                    // Pet Bottles list Starting .......
                    sizedBoxHT12,
                    Row(
                      children: [
                        Container(
                          height: 35,
                          width: 40,
                          decoration: BoxDecoration(
                              borderRadius:
                              BorderRadius.circular(10),
                              color: Colors.transparent,
                              border: Border.all(
                                  color: CupertinoColors
                                      .inactiveGray
                                      .withOpacity(0.10),
                                  width: 1),
                              image: DecorationImage(
                                image: AssetImage(
                                    "assets/images/dispossibleBottle.png"),
                                scale: 2,
                              )),
                        ),
                        sizedBoxWT8,
                        Text("200 ml x 1 Carton",
                            style: GoogleFonts.inter(
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                              fontSize: 12,
                            )),
                        Spacer(),
                        Text("2000",
                            style: GoogleFonts.inter(
                              color: Colors.black,
                              fontWeight: FontWeight.w600,
                              fontSize: 12,
                            )),
                      ],
                    ),
                    sizedBoxHT18,
                    Row(
                      children: [
                        Container(
                          height: 35,
                          width: 40,
                          decoration: BoxDecoration(
                              borderRadius:
                              BorderRadius.circular(10),
                              color: Colors.transparent,
                              border: Border.all(
                                  color: CupertinoColors
                                      .inactiveGray
                                      .withOpacity(0.10),
                                  width: 1),
                              image: DecorationImage(
                                image: AssetImage(
                                    "assets/images/dispossibleBottle.png"),
                                scale: 2,
                              )),
                        ),
                        sizedBoxWT8,
                        Text("330 ml x 24 Pcs",
                            style: GoogleFonts.inter(
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                              fontSize: 12,
                            )),
                        Spacer(),
                        Text("2000",
                            style: GoogleFonts.inter(
                              color: Colors.black,
                              fontWeight: FontWeight.w600,
                              fontSize: 12,
                            )),
                      ],
                    ),
                    sizedBoxHT18,
                    Row(
                      children: [
                        Container(
                          height: 35,
                          width: 40,
                          decoration: BoxDecoration(
                              borderRadius:
                              BorderRadius.circular(10),
                              color: Colors.transparent,
                              border: Border.all(
                                  color: CupertinoColors
                                      .inactiveGray
                                      .withOpacity(0.10),
                                  width: 1),
                              image: DecorationImage(
                                image: AssetImage(
                                    "assets/images/dispossibleBottle.png"),
                                scale: 2,
                              )),
                        ),
                        sizedBoxWT8,
                        Text("500 ml x 24 Pcs",
                            style: GoogleFonts.inter(
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                              fontSize: 12,
                            )),
                        Spacer(),
                        Text("2000",
                            style: GoogleFonts.inter(
                              color: Colors.black,
                              fontWeight: FontWeight.w600,
                              fontSize: 12,
                            )),
                      ],
                    ),
                    sizedBoxHT18,
                    Row(
                      children: [
                        Container(
                          height: 35,
                          width: 40,
                          decoration: BoxDecoration(
                              borderRadius:
                              BorderRadius.circular(10),
                              color: Colors.transparent,
                              border: Border.all(
                                  color: CupertinoColors
                                      .inactiveGray
                                      .withOpacity(0.10),
                                  width: 1),
                              image: DecorationImage(
                                image: AssetImage(
                                    "assets/images/dispossibleBottle.png"),
                                scale: 2,
                              )),
                        ),
                        sizedBoxWT8,
                        Text("1.5 Ltr x 12 Pcs",
                            style: GoogleFonts.inter(
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                              fontSize: 12,
                            )),
                        Spacer(),
                        Text("2000",
                            style: GoogleFonts.inter(
                              color: Colors.black,
                              fontWeight: FontWeight.w600,
                              fontSize: 12,
                            )
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          sizedBoxHT10,
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 13),
            child: Container(
              width: width,
              height: 290,
              decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                      color: CupertinoColors.inactiveGray
                          .withOpacity(0.34),
                      width: 1)),
              child:Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: 12, vertical: 5),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Accessories",
                        style: GoogleFonts.inter(
                          color: grey5454,
                          fontWeight: FontWeight.w500,
                          fontSize: 11,
                        )),
      
                    // Pet Bottles list Starting .......
                    sizedBoxHT12,
                    Row(
                      children: [
                        Container(
                          height: 35,
                          width: 40,
                          decoration: BoxDecoration(
                              borderRadius:
                              BorderRadius.circular(5),
                              color: Colors.transparent,
                              border: Border.all(
                                  color: CupertinoColors
                                      .inactiveGray
                                      .withOpacity(0.10),
                                  width: 1),
                              image: DecorationImage(
                                image: AssetImage(
                                    "assets/hot&Cool Dispenser.png"),
                                scale: 4,
                              )),
                        ),
                        sizedBoxWT8,
                        Text("Hot & Cool Dispenser",
                            style: GoogleFonts.inter(
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                              fontSize: 12,
                            )),
                        Spacer(),
                        Text("50",
                            style: GoogleFonts.inter(
                              color: Colors.black,
                              fontWeight: FontWeight.w600,
                              fontSize: 12,
                            )),
                      ],
                    ),
                    sizedBoxHT18,
                    Row(
                      children: [
                        Container(
                          height: 35,
                          width: 40,
                          decoration: BoxDecoration(
                              borderRadius:
                              BorderRadius.circular(5),
                              color: Colors.transparent,
                              border: Border.all(
                                  color: CupertinoColors
                                      .inactiveGray
                                      .withOpacity(0.10),
                                  width: 1),
                              image: DecorationImage(
                                image: AssetImage(
                                    "assets/miniwaterdispenser.png"),
                                scale: 4,
                              )),
                        ),
                        sizedBoxWT8,
                        Text("Mini Water Dispenser",
                            style: GoogleFonts.inter(
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                              fontSize: 12,
                            )),
                        Spacer(),
                        Text("50",
                            style: GoogleFonts.inter(
                              color: Colors.black,
                              fontWeight: FontWeight.w600,
                              fontSize: 12,
                            )),
                      ],
                    ),
                    sizedBoxHT18,
                    Row(
                      children: [
                        Container(
                          height: 35,
                          width: 40,
                          decoration: BoxDecoration(
                              borderRadius:
                              BorderRadius.circular(10),
                              color: Colors.transparent,
                              border: Border.all(
                                  color: CupertinoColors
                                      .inactiveGray
                                      .withOpacity(0.10),
                                  width: 1),
                              image: DecorationImage(
                                image: AssetImage(
                                    "assets/manual pump.png"),
                                scale: 4,
                              )),
                        ),
                        sizedBoxWT8,
                        Text("Manual Pump",
                            style: GoogleFonts.inter(
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                              fontSize: 12,
                            )),
                        Spacer(),
                        Text("50",
                            style: GoogleFonts.inter(
                              color: Colors.black,
                              fontWeight: FontWeight.w600,
                              fontSize: 12,
                            )),
                      ],
                    ),
                    sizedBoxHT18,
                    Row(
                      children: [
                        Container(
                          height: 35,
                          width: 40,
                          decoration: BoxDecoration(
                              borderRadius:
                              BorderRadius.circular(10),
                              color: Colors.transparent,
                              border: Border.all(
                                  color: CupertinoColors
                                      .inactiveGray
                                      .withOpacity(0.10),
                                  width: 1),
                              image: DecorationImage(
                                image: AssetImage(
                                    "assets/bottleRak.png"),
                                scale: 4,
                              )),
                        ),
                        sizedBoxWT8,
                        Text("Bottle Rank",
                            style: GoogleFonts.inter(
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                              fontSize: 12,
                            )),
                        Spacer(),
                        Text("50",
                            style: GoogleFonts.inter(
                              color: Colors.black,
                              fontWeight: FontWeight.w600,
                              fontSize: 12,
                            )),
                      ],
                    ),
                    sizedBoxHT18,
                    Row(
                      children: [
                        Container(
                          height: 35,
                          width: 40,
                          decoration: BoxDecoration(
                              borderRadius:
                              BorderRadius.circular(10),
                              color: Colors.transparent,
                              border: Border.all(
                                  color: CupertinoColors
                                      .inactiveGray
                                      .withOpacity(0.10),
                                  width: 1),
                              image: DecorationImage(
                                image: AssetImage(
                                    "assets/Tissue.png"),
                                scale: 4,
                              )),
                        ),
                        sizedBoxWT8,
                        Text("Tissue 1*5 150 double ply",
                            style: GoogleFonts.inter(
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                              fontSize: 12,
                            )),
                        Spacer(),
                        Text("50",
                            style: GoogleFonts.inter(
                              color: Colors.black,
                              fontWeight: FontWeight.w600,
                              fontSize: 12,
                            )),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}