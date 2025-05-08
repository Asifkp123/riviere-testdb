import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/SalesManager/views/Routes/homeScreen/route_details_screen.dart';

import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../controllers/salesmanager_Home_Screen_Controller.dart';

class SalesManagerRouteScreen extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  String addedRegion;
   SalesManagerRouteScreen({super.key,required this.addedById,required this.addedByName,required this.addedByPhone,required this.addedRegion});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: "Route",
        fontSize: 16,
        fontWeight: wt500,
        onBackPressed: () {
          Navigator.pop(context);
        },
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Container(
                height: height / 17,
                width: width,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: whiteFFFF,
                ),
                child: TextFormField(
                  cursorColor: grey9B9B,
                  decoration: InputDecoration(
                    prefixIcon: Icon(
                      Icons.search,
                      color: grey5454,
                      size: 24,
                    ),
                    contentPadding: EdgeInsets.only(bottom: 10, left: 10),
                    hintText: "Search Route",
                    hintStyle: GoogleFonts.inter(
                      fontWeight: FontWeight.w400,
                      fontSize: 13,
                      color: grey9B9B,
                    ),
                    labelStyle: GoogleFonts.poppins(
                      textStyle: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                        color: grey5454,
                      ),
                    ),
                    floatingLabelBehavior: FloatingLabelBehavior.always,
                    border: const OutlineInputBorder(
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 16,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SizedBox(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          height: 12,
                          width: 12,
                          decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: blueDBF3,
                              border: Border.all(
                                  color: black0000.withOpacity(0.04),
                                  width: 1)),
                        ),
                        SizedBox(
                          width: 3,
                        ),
                        Text("Total",
                            style: GoogleFonts.inter(
                              color: grey5454,
                              fontWeight: FontWeight.w500,
                              fontSize: 12,
                            ))
                      ],
                    ),
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  SizedBox(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          height: 12,
                          width: 12,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: green34C7,
                          ),
                        ),
                        SizedBox(
                          width: 3,
                        ),
                        Text("Delivered",
                            style: GoogleFonts.inter(
                              color: grey5454,
                              fontWeight: FontWeight.w500,
                              fontSize: 12,
                            ))
                      ],
                    ),
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  SizedBox(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          height: 12,
                          width: 12,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: blue32AD,
                          ),
                        ),
                        SizedBox(
                          width: 3,
                        ),
                        Text("Pending",
                            style: GoogleFonts.inter(
                              color: grey5454,
                              fontWeight: FontWeight.w500,
                              fontSize: 12,
                            ))
                      ],
                    ),
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  SizedBox(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          height: 12,
                          width: 12,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: redFF3B30,
                          ),
                        ),
                        SizedBox(
                          width: 3,
                        ),
                        Text("Cancelled",
                            style: GoogleFonts.inter(
                              color: grey5454,
                              fontWeight: FontWeight.w500,
                              fontSize: 12,
                            ))
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 12,
              ),
              Consumer<SalesManagerHomeScreenProvider>(
                builder: (context, provider, _) {
                  return SizedBox(
                    child: ListView.separated(
                      separatorBuilder: (BuildContext context, int index) {
                        return SizedBox(
                          height: 10,
                        );
                      },
                      itemCount: provider.routeProgressBarsCount.length,
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        final progressBarItem =
                            provider.routeProgressBarsCount[index];
                        return InkWell(
                          onTap: () {
                            callNext( RouteDetailsScreen(addedById: addedById,addedByName: addedByName,addedByPhone: addedByPhone,addedRegion: addedRegion,routeNumber: '',regionId: '',), context);
                          },
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Progress Bar for each item
                              Container(
                                width: width,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 10),
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(6),
                                    color: whiteFFFF),
                                child: Row(
                                  children: [
                                    Container(
                                      // height:30,
                                      // width:30,
                                      padding: EdgeInsets.all(5),
                                      decoration: BoxDecoration(
                                        color: blue008E.withOpacity(0.15),
                                        shape: BoxShape.circle,
                                      ),
                                      child: Image.asset(
                                        "assets/images/routeimg.png",
                                        scale: 4,
                                      ),
                                    ),
                                    SizedBox(
                                      width: 5,
                                    ),
                                    Text(progressBarItem.routeNumber,
                                        style: GoogleFonts.inter(
                                          color: black1111,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 12,
                                        )),
                                    SizedBox(
                                      width: 9,
                                    ),
                                    Expanded(
                                      child: Stack(
                                        children: [
                                          Container(
                                            width: width / 1.5,
                                            height: 30,
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(4),
                                              color: Colors.grey[300],
                                            ),
                                          ),
                                          Row(
                                            children: [
                                              // First Section
                                              Expanded(
                                                flex: progressBarItem
                                                    .percentage1
                                                    .toInt(),
                                                child: Container(
                                                  height: 30,
                                                  decoration: BoxDecoration(
                                                    color: green34C7,
                                                    borderRadius:
                                                        BorderRadius.horizontal(
                                                      left: Radius.circular(4),
                                                      right: Radius.circular(
                                                        progressBarItem.percentage2 ==
                                                                    0 &&
                                                                progressBarItem
                                                                        .percentage3 ==
                                                                    0
                                                            ? 4
                                                            : 0,
                                                      ),
                                                    ),
                                                  ),
                                                  child: Align(
                                                    alignment:
                                                        Alignment.centerLeft,
                                                    child: progressBarItem
                                                                .percentage1 !=
                                                            0
                                                        ? Padding(
                                                            padding:
                                                                const EdgeInsets
                                                                    .only(
                                                                    left: 3),
                                                            child: Text(
                                                                "${progressBarItem.percentage1.toStringAsFixed(0)}",
                                                                style:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  color:
                                                                      whiteFFFF,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontSize: 12,
                                                                )),
                                                          )
                                                        : SizedBox(),
                                                  ),
                                                ),
                                              ),
                                              // Second Section
                                              Expanded(
                                                flex: progressBarItem
                                                    .percentage2
                                                    .toInt(),
                                                child: Container(
                                                  height: 30,
                                                  color: redFF3B30,
                                                  child: Align(
                                                    alignment:
                                                        Alignment.centerLeft,
                                                    child: progressBarItem
                                                                .percentage2 !=
                                                            0
                                                        ? Padding(
                                                            padding:
                                                                const EdgeInsets
                                                                    .only(
                                                                    left: 3),
                                                            child: Text(
                                                                "${progressBarItem.percentage2.toStringAsFixed(0)}",
                                                                style:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  color:
                                                                      whiteFFFF,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontSize: 12,
                                                                )),
                                                          )
                                                        : SizedBox(),
                                                  ),
                                                ),
                                              ),
                                              // Third Section
                                              Expanded(
                                                flex: progressBarItem
                                                    .percentage3
                                                    .toInt(),
                                                child: Container(
                                                  height: 30,
                                                  decoration: BoxDecoration(
                                                    color: blue32AD,
                                                    borderRadius:
                                                        BorderRadius.horizontal(
                                                      right: Radius.circular(4),
                                                      left: Radius.circular(
                                                        progressBarItem.percentage1 ==
                                                                    0 &&
                                                                progressBarItem
                                                                        .percentage2 ==
                                                                    0
                                                            ? 4
                                                            : 0,
                                                      ),
                                                    ),
                                                  ),
                                                  child: Align(
                                                    alignment:
                                                        Alignment.centerLeft,
                                                    child: progressBarItem
                                                                .percentage3 !=
                                                            0
                                                        ? Padding(
                                                            padding:
                                                                const EdgeInsets
                                                                    .only(
                                                                    left: 3),
                                                            child: Text(
                                                                "${progressBarItem.percentage3.toStringAsFixed(0)}",
                                                                style:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  color:
                                                                      whiteFFFF,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontSize: 12,
                                                                )),
                                                          )
                                                        : SizedBox(),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(
                                      width: 5,
                                    ),
                                    Container(
                                      // height: 10,
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 8, vertical: 5),
                                      decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(5),
                                          color: blueDBF3),
                                      child: Text(progressBarItem.total.toString(),
                                          style: GoogleFonts.inter(
                                            color: black1111,
                                            fontWeight: FontWeight.w500,
                                            fontSize: 12,
                                          )),
                                    )
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
