import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Controllers/generalcontroller.dart';

import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Providers/MainProvider.dart';

class SettlementreportGen extends StatelessWidget {
  SettlementreportGen({super.key});

  ScrollController verticalScrollCT = ScrollController();

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
          child: Consumer<GeneralController>(
            builder: (context,val,child) {
              return Column(
                children: [
                  Flexible(
                    fit: FlexFit.loose,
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
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: [
                                FilterButton(
                                  label: "All",
                                  isSelected: val.selectedFilter == "ALL",
                                  onTap: () => val.updateFilter("ALL"),
                                ),
                                sizedBoxWT5,
                                FilterButton(
                                  label: "Abu Dhabi",
                                  isSelected: val.selectedFilter == "Abu Dhabi",
                                  onTap: () => val.updateFilter("Abu Dhabi"),
                                ),
                                sizedBoxWT5,
                                FilterButton(
                                  label: "Dubai",
                                  isSelected: val.selectedFilter == "Dubai",
                                  onTap: () => val.updateFilter("Dubai"),
                                ),
                                sizedBoxWT5,
                                FilterButton(
                                  label: "Sharjah",
                                  isSelected: val.selectedFilter == "Sharjah",
                                  onTap: () => val.updateFilter("Sharjah"),
                                ),
                                sizedBoxWT5,
                                FilterButton(
                                  label: "Umm Al Qaiwain",
                                  isSelected: val.selectedFilter == "Umm Al Qaiwain",
                                  onTap: () => val.updateFilter("Umm Al Qaiwain"),
                                ),
                                sizedBoxWT5,
                                FilterButton(
                                  label: "Fujairah",
                                  isSelected: val.selectedFilter == "Fujairah",
                                  onTap: () => val.updateFilter("Fujairah"),
                                ),
                                sizedBoxWT5,
                                FilterButton(
                                  label: "Ajman",
                                  isSelected: val.selectedFilter == "Ajman",
                                  onTap: () => val.updateFilter("Ajman"),
                                ),
                                sizedBoxWT5,
                                FilterButton(
                                  label: "Ras Al Khaimah",
                                  isSelected: val.selectedFilter == "Ras Al Khaimah",
                                  onTap: () => val.updateFilter("Ras Al Khaimah"),
                                ),



                              ],
                            ),
                          ),
                          sizedBoxHT15,
                          Row(
                            children: [
                              Container(
                                  width: width / 4,
                                  decoration: BoxDecoration(
                                      color: whiteFFFF,
                                      borderRadius: BorderRadius.circular(30),
                                      border: Border.all(
                                          color: grey9B9B.withOpacity(0.5))),
                                  child: Center(
                                    child: TextField(
                                      decoration: InputDecoration(
                                        // contentPadding: EdgeInsets.only(left: width/80,bottom: width/80),
                                        border: InputBorder.none,
                                        prefixIcon: Icon(
                                          Icons.search_rounded,
                                          size: 18,
                                        ),
                                        hintText: "Search ",
                                        hintStyle: GoogleFonts.poppins(
                                          color: grey5454,
                                          fontWeight: FontWeight.w400,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                  )),
                              Spacer(),
                              DatePickersettlementGen(),
                              SizedBox(
                                width: width / 80,
                              ),
                              Container(
                                height: 40,
                                width: 40,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  color: whiteFFFF,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Color(0xFF000000).withOpacity(
                                          0.2), // Equivalent to var(--sds-color-black-200)
                                      offset: Offset(0, 4),
                                      blurRadius: 4,
                                      spreadRadius: -1,
                                    ),
                                  ],
                                ),
                                child: Image.asset(
                                  "assets/icons/pdf.png",
                                  scale: 5,
                                ),
                              ),
                              SizedBox(
                                width: width / 80,
                              ),
                              Container(
                                height: 40,
                                width: 40,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  color: whiteFFFF,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Color(0xFF000000).withOpacity(
                                          0.2), // Equivalent to var(--sds-color-black-200)
                                      offset: Offset(0, 4),
                                      blurRadius: 4,
                                      spreadRadius: -1,
                                    ),
                                  ],
                                ),
                                child: Image.asset(
                                  "assets/icons/excel.png",
                                  scale: 5,
                                ),
                              ),
                            ],
                          ),
                          sizedBoxHT15,
                          Flexible(
                            fit: FlexFit.tight,
                            child: Container(
                              width: width / 1,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                color: Colors.white,
                              ),
                              child: Column(
                                children: [
                                  Flexible(
                                    fit: FlexFit.tight,
                                    child: Consumer<MainProvider>(
                                        builder: (context, val, child) {
                                          return SingleChildScrollView(
                                            scrollDirection: Axis.horizontal,
                                            child: Column(
                                              crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                              children: [
                                                Container(
                                                  padding: EdgeInsets.symmetric(
                                                      horizontal: 10),
                                                  decoration: BoxDecoration(
                                                      color: tableblue,
                                                      borderRadius:
                                                      BorderRadius.circular(8)),
                                                  height: 54,
                                                  // width: width,
                                                  child: Row(
                                                    mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                    children: [
                                                      SizedBox(
                                                        width: width / 20,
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
                                                        width: width / 10,
                                                        child: Text(
                                                          "Date",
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
                                                          "Time",
                                                          style: GoogleFonts.poppins(
                                                            color: black1111,
                                                            fontWeight: FontWeight.w500,
                                                            fontSize: 12,
                                                          ),
                                                        ),
                                                      ),
                                                      SizedBox(
                                                        width: width / 9,
                                                        child: Text(
                                                          "Route",
                                                          style: GoogleFonts.poppins(
                                                            color: black1111,
                                                            fontWeight: FontWeight.w500,
                                                            fontSize: 12,
                                                          ),
                                                        ),
                                                      ),
                                                      SizedBox(
                                                        width: width / 9,
                                                        child: Text(
                                                          "Cashier",
                                                          style: GoogleFonts.poppins(
                                                            color: black1111,
                                                            fontWeight: FontWeight.w500,
                                                            fontSize: 12,
                                                          ),
                                                        ),
                                                      ),
                                                      SizedBox(
                                                        width: width / 6.1,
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
                                                          "Sales by Card",
                                                          style: GoogleFonts.poppins(
                                                            color: black1111,
                                                            fontWeight: FontWeight.w500,
                                                            fontSize: 12,
                                                          ),
                                                        ),
                                                      ),
                                                      SizedBox(
                                                        width: width / 6.5,
                                                        child: Text(
                                                          "Sales by Credit",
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
                                                          "Sales by offline Coupen",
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
                                                          "Sales by online Coupen",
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
                                                          "Sales by Cash",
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
                                                          "Penalty",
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
                                                          "Company Adjustment",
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
                                                          "Cash Recieved",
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
                                                          "Credit",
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
                                                          "Credit Party",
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
                                                          physics:
                                                          const BouncingScrollPhysics(),
                                                          // padding: const EdgeInsets.only(left: 8),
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
                                                          return Column(
                                                            children: [
                                                              Table(
                                                                columnWidths: {
                                                                  0: FixedColumnWidth(
                                                                      width / 20),
                                                                  1: FixedColumnWidth(
                                                                      width / 10),
                                                                  2: FixedColumnWidth(
                                                                      width / 8),
                                                                  3: FixedColumnWidth(
                                                                      width / 9),
                                                                  4: FixedColumnWidth(
                                                                      width / 9),
                                                                  5: FixedColumnWidth(
                                                                      width / 6),
                                                                  6: FixedColumnWidth(
                                                                      width / 6),
                                                                  7: FixedColumnWidth(
                                                                      width / 6),
                                                                  8: FixedColumnWidth(
                                                                      width / 6),
                                                                  9: FixedColumnWidth(
                                                                      width / 6),
                                                                  10: FixedColumnWidth(
                                                                      width / 7),
                                                                  11: FixedColumnWidth(
                                                                      width / 6),
                                                                  12: FixedColumnWidth(
                                                                      width / 6),
                                                                  13: FixedColumnWidth(
                                                                      width / 6),
                                                                  14: FixedColumnWidth(
                                                                      width / 6),
                                                                  15: FixedColumnWidth(
                                                                      width / 5),
                                                                },
                                                                children: List.generate(8,
                                                                        (index) {
                                                                      Color colorRow =
                                                                      index.isEven
                                                                          ? Colors.white
                                                                          : whiteF4F4;
                                                                      return TableRow(
                                                                          decoration:
                                                                          BoxDecoration(
                                                                            color: colorRow,
                                                                          ),
                                                                          children: [
                                                                            TableCell(
                                                                              child: Container(
                                                                                alignment: Alignment
                                                                                    .centerLeft,
                                                                                height:
                                                                                height / 15,
                                                                                child: Padding(
                                                                                  padding: EdgeInsets
                                                                                      .only(
                                                                                      left: width /
                                                                                          120),
                                                                                  child: Text(
                                                                                    (index + 1).toString(),
                                                                                    style: GoogleFonts
                                                                                        .poppins(
                                                                                      color:
                                                                                      black1111,
                                                                                      fontWeight:
                                                                                      FontWeight
                                                                                          .w500,
                                                                                      fontSize:
                                                                                      12,
                                                                                    ),
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                            ),
                                                                            TableCell(
                                                                              child: Container(
                                                                                alignment: Alignment
                                                                                    .centerLeft,
                                                                                height:
                                                                                height / 15,
                                                                                child: Padding(
                                                                                  padding: EdgeInsets
                                                                                      .only(
                                                                                      left: width /
                                                                                          120),
                                                                                  child: Text(
                                                                                    "12/02/2024",
                                                                                    style: GoogleFonts
                                                                                        .poppins(
                                                                                      color:
                                                                                      black1111,
                                                                                      fontWeight:
                                                                                      FontWeight
                                                                                          .w500,
                                                                                      fontSize:
                                                                                      12,
                                                                                    ),
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                            ),
                                                                            TableCell(
                                                                              child: Container(
                                                                                alignment: Alignment
                                                                                    .centerLeft,
                                                                                height:
                                                                                height / 15,
                                                                                child: Text(
                                                                                  "11:54 AM",
                                                                                  style:
                                                                                  GoogleFonts
                                                                                      .poppins(
                                                                                    color:
                                                                                    black1111,
                                                                                    fontWeight:
                                                                                    FontWeight
                                                                                        .w500,
                                                                                    fontSize: 12,
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                            ),
                                                                            TableCell(
                                                                              child: Container(
                                                                                alignment: Alignment
                                                                                    .centerLeft,
                                                                                height:
                                                                                height / 15,
                                                                                child: Text(
                                                                                  "Route 102",
                                                                                  style:
                                                                                  GoogleFonts
                                                                                      .poppins(
                                                                                    color:
                                                                                    black1111,
                                                                                    fontWeight:
                                                                                    FontWeight
                                                                                        .w500,
                                                                                    fontSize: 12,
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                            ),
                                                                            TableCell(
                                                                              child: Container(
                                                                                alignment: Alignment
                                                                                    .centerLeft,
                                                                                height:
                                                                                height / 15,
                                                                                child: Text(
                                                                                  "Sainul Abid",
                                                                                  style:
                                                                                  GoogleFonts
                                                                                      .poppins(
                                                                                    color:
                                                                                    black1111,
                                                                                    fontWeight:
                                                                                    FontWeight
                                                                                        .w500,
                                                                                    fontSize: 12,
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                            ),
                                                                            TableCell(
                                                                              child: Container(
                                                                                alignment: Alignment
                                                                                    .centerLeft,
                                                                                height:
                                                                                height / 15,
                                                                                child: Text(
                                                                                  "Salman Faris",
                                                                                  style:
                                                                                  GoogleFonts
                                                                                      .poppins(
                                                                                    color:
                                                                                    black1111,
                                                                                    fontWeight:
                                                                                    FontWeight
                                                                                        .w500,
                                                                                    fontSize: 12,
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                            ),
                                                                            TableCell(
                                                                              child: Container(
                                                                                alignment: Alignment
                                                                                    .centerLeft,
                                                                                height:
                                                                                height / 15,
                                                                                child: Row(
                                                                                  children: [
                                                                                    RichText(
                                                                                      text:
                                                                                      TextSpan(
                                                                                        children: [
                                                                                          TextSpan(
                                                                                            text:
                                                                                            '170',
                                                                                            style:
                                                                                            TextStyle(
                                                                                              fontSize:
                                                                                              12,
                                                                                              fontWeight:
                                                                                              wt500,
                                                                                              color:
                                                                                              black1111,
                                                                                            ),
                                                                                          ),
                                                                                          TextSpan(
                                                                                            text:
                                                                                            ' AED',
                                                                                            style:
                                                                                            TextStyle(
                                                                                              fontSize:
                                                                                              9,
                                                                                              fontWeight:
                                                                                              wt500,
                                                                                              color:
                                                                                              grey5454,
                                                                                            ),
                                                                                          ),
                                                                                        ],
                                                                                      ),
                                                                                    ),
                                                                                    SizedBox(
                                                                                      width: 5,
                                                                                    ),
                                                                                    Container(
                                                                                      width:
                                                                                      width /
                                                                                          30,
                                                                                      height:
                                                                                      height /
                                                                                          40,
                                                                                      decoration:
                                                                                      BoxDecoration(
                                                                                        borderRadius:
                                                                                        BorderRadius.circular(
                                                                                            5),
                                                                                        color:
                                                                                        blueDBF3,
                                                                                      ),
                                                                                      child:
                                                                                      Center(
                                                                                        child:
                                                                                        Text(
                                                                                          "23",
                                                                                          style: GoogleFonts
                                                                                              .poppins(
                                                                                            color:
                                                                                            blue2C3F,
                                                                                            fontWeight:
                                                                                            FontWeight.w600,
                                                                                            fontSize:
                                                                                            12,
                                                                                          ),
                                                                                        ),
                                                                                      ),
                                                                                    )
                                                                                  ],
                                                                                ),
                                                                              ),
                                                                            ),
                                                                            TableCell(
                                                                              child: Container(
                                                                                alignment: Alignment
                                                                                    .centerLeft,
                                                                                height:
                                                                                height / 15,
                                                                                child: Row(
                                                                                  children: [
                                                                                    RichText(
                                                                                      text:
                                                                                      TextSpan(
                                                                                        children: [
                                                                                          TextSpan(
                                                                                            text:
                                                                                            '170',
                                                                                            style:
                                                                                            TextStyle(
                                                                                              fontSize:
                                                                                              12,
                                                                                              fontWeight:
                                                                                              wt500,
                                                                                              color:
                                                                                              black1111,
                                                                                            ),
                                                                                          ),
                                                                                          TextSpan(
                                                                                            text:
                                                                                            ' AED',
                                                                                            style:
                                                                                            TextStyle(
                                                                                              fontSize:
                                                                                              9,
                                                                                              fontWeight:
                                                                                              wt500,
                                                                                              color:
                                                                                              grey5454,
                                                                                            ),
                                                                                          ),
                                                                                        ],
                                                                                      ),
                                                                                    ),
                                                                                    SizedBox(
                                                                                      width: 5,
                                                                                    ),
                                                                                    Container(
                                                                                      width:
                                                                                      width /
                                                                                          30,
                                                                                      height:
                                                                                      height /
                                                                                          40,
                                                                                      decoration:
                                                                                      BoxDecoration(
                                                                                        borderRadius:
                                                                                        BorderRadius.circular(
                                                                                            5),
                                                                                        color:
                                                                                        blueDBF3,
                                                                                      ),
                                                                                      child:
                                                                                      Center(
                                                                                        child:
                                                                                        Text(
                                                                                          "23",
                                                                                          style: GoogleFonts
                                                                                              .poppins(
                                                                                            color:
                                                                                            blue2C3F,
                                                                                            fontWeight:
                                                                                            FontWeight.w600,
                                                                                            fontSize:
                                                                                            12,
                                                                                          ),
                                                                                        ),
                                                                                      ),
                                                                                    )
                                                                                  ],
                                                                                ),
                                                                              ),
                                                                            ),
                                                                            TableCell(
                                                                              child: Container(
                                                                                alignment:
                                                                                Alignment
                                                                                    .center,
                                                                                height:
                                                                                height / 15,
                                                                                child: Align(
                                                                                  alignment: Alignment
                                                                                      .centerLeft,
                                                                                  child: Row(
                                                                                    children: [
                                                                                      RichText(
                                                                                        text:
                                                                                        TextSpan(
                                                                                          children: [
                                                                                            TextSpan(
                                                                                              text:
                                                                                              '170',
                                                                                              style:
                                                                                              TextStyle(
                                                                                                fontSize: 12,
                                                                                                fontWeight: wt500,
                                                                                                color: black1111,
                                                                                              ),
                                                                                            ),
                                                                                            TextSpan(
                                                                                              text:
                                                                                              ' AED',
                                                                                              style:
                                                                                              TextStyle(
                                                                                                fontSize: 9,
                                                                                                fontWeight: wt500,
                                                                                                color: grey5454,
                                                                                              ),
                                                                                            ),
                                                                                          ],
                                                                                        ),
                                                                                      ),
                                                                                      SizedBox(
                                                                                        width: 5,
                                                                                      ),
                                                                                      Container(
                                                                                        width:
                                                                                        width /
                                                                                            30,
                                                                                        height:
                                                                                        height /
                                                                                            40,
                                                                                        decoration:
                                                                                        BoxDecoration(
                                                                                          borderRadius:
                                                                                          BorderRadius.circular(5),
                                                                                          color:
                                                                                          blueDBF3,
                                                                                        ),
                                                                                        child:
                                                                                        Center(
                                                                                          child:
                                                                                          Text(
                                                                                            "23",
                                                                                            style:
                                                                                            GoogleFonts.poppins(
                                                                                              color:
                                                                                              blue2C3F,
                                                                                              fontWeight:
                                                                                              FontWeight.w600,
                                                                                              fontSize:
                                                                                              12,
                                                                                            ),
                                                                                          ),
                                                                                        ),
                                                                                      )
                                                                                    ],
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                            ),
                                                                            TableCell(
                                                                              child: Container(
                                                                                  alignment: Alignment
                                                                                      .centerLeft,
                                                                                  height:
                                                                                  height / 15,
                                                                                  child: Row(
                                                                                    children: [
                                                                                      RichText(
                                                                                        text:
                                                                                        TextSpan(
                                                                                          children: [
                                                                                            TextSpan(
                                                                                              text:
                                                                                              '170',
                                                                                              style:
                                                                                              TextStyle(
                                                                                                fontSize: 12,
                                                                                                fontWeight: wt500,
                                                                                                color: black1111,
                                                                                              ),
                                                                                            ),
                                                                                            TextSpan(
                                                                                              text:
                                                                                              ' AED',
                                                                                              style:
                                                                                              TextStyle(
                                                                                                fontSize: 9,
                                                                                                fontWeight: wt500,
                                                                                                color: grey5454,
                                                                                              ),
                                                                                            ),
                                                                                          ],
                                                                                        ),
                                                                                      ),
                                                                                      SizedBox(
                                                                                        width: 5,
                                                                                      ),
                                                                                      Container(
                                                                                        width:
                                                                                        width /
                                                                                            30,
                                                                                        height:
                                                                                        height /
                                                                                            40,
                                                                                        decoration:
                                                                                        BoxDecoration(
                                                                                          borderRadius:
                                                                                          BorderRadius.circular(5),
                                                                                          color:
                                                                                          blueDBF3,
                                                                                        ),
                                                                                        child:
                                                                                        Center(
                                                                                          child:
                                                                                          Text(
                                                                                            "23",
                                                                                            style:
                                                                                            GoogleFonts.poppins(
                                                                                              color:
                                                                                              blue2C3F,
                                                                                              fontWeight:
                                                                                              FontWeight.w600,
                                                                                              fontSize:
                                                                                              12,
                                                                                            ),
                                                                                          ),
                                                                                        ),
                                                                                      )
                                                                                    ],
                                                                                  )),
                                                                            ),
                                                                            TableCell(
                                                                              child: Container(
                                                                                  alignment: Alignment
                                                                                      .centerLeft,
                                                                                  height:
                                                                                  height / 15,
                                                                                  child: Row(
                                                                                    children: [
                                                                                      RichText(
                                                                                        text:
                                                                                        TextSpan(
                                                                                          children: [
                                                                                            TextSpan(
                                                                                              text:
                                                                                              '170',
                                                                                              style:
                                                                                              TextStyle(
                                                                                                fontSize: 12,
                                                                                                fontWeight: wt500,
                                                                                                color: black1111,
                                                                                              ),
                                                                                            ),
                                                                                            TextSpan(
                                                                                              text:
                                                                                              ' AED',
                                                                                              style:
                                                                                              TextStyle(
                                                                                                fontSize: 9,
                                                                                                fontWeight: wt500,
                                                                                                color: grey5454,
                                                                                              ),
                                                                                            ),
                                                                                          ],
                                                                                        ),
                                                                                      ),
                                                                                      SizedBox(
                                                                                        width: 5,
                                                                                      ),
                                                                                      Container(
                                                                                        width:
                                                                                        width /
                                                                                            30,
                                                                                        height:
                                                                                        height /
                                                                                            40,
                                                                                        decoration:
                                                                                        BoxDecoration(
                                                                                          borderRadius:
                                                                                          BorderRadius.circular(5),
                                                                                          color:
                                                                                          blueDBF3,
                                                                                        ),
                                                                                        child:
                                                                                        Center(
                                                                                          child:
                                                                                          Text(
                                                                                            "23",
                                                                                            style:
                                                                                            GoogleFonts.poppins(
                                                                                              color:
                                                                                              blue2C3F,
                                                                                              fontWeight:
                                                                                              FontWeight.w600,
                                                                                              fontSize:
                                                                                              12,
                                                                                            ),
                                                                                          ),
                                                                                        ),
                                                                                      )
                                                                                    ],
                                                                                  )),
                                                                            ),
                                                                            TableCell(
                                                                              child: Container(
                                                                                  alignment: Alignment
                                                                                      .centerLeft,
                                                                                  height:
                                                                                  height / 15,
                                                                                  child: Row(
                                                                                    children: [
                                                                                      RichText(
                                                                                        text:
                                                                                        TextSpan(
                                                                                          children: [
                                                                                            TextSpan(
                                                                                              text:
                                                                                              '170',
                                                                                              style:
                                                                                              TextStyle(
                                                                                                fontSize: 12,
                                                                                                fontWeight: wt500,
                                                                                                color: black1111,
                                                                                              ),
                                                                                            ),
                                                                                            TextSpan(
                                                                                              text:
                                                                                              ' AED',
                                                                                              style:
                                                                                              TextStyle(
                                                                                                fontSize: 9,
                                                                                                fontWeight: wt500,
                                                                                                color: grey5454,
                                                                                              ),
                                                                                            ),
                                                                                          ],
                                                                                        ),
                                                                                      ),
                                                                                      SizedBox(
                                                                                        width: 5,
                                                                                      ),
                                                                                      Container(
                                                                                        width:
                                                                                        width /
                                                                                            30,
                                                                                        height:
                                                                                        height /
                                                                                            40,
                                                                                        decoration:
                                                                                        BoxDecoration(
                                                                                          borderRadius:
                                                                                          BorderRadius.circular(5),
                                                                                          color:
                                                                                          blueDBF3,
                                                                                        ),
                                                                                        child:
                                                                                        Center(
                                                                                          child:
                                                                                          Text(
                                                                                            "23",
                                                                                            style:
                                                                                            GoogleFonts.poppins(
                                                                                              color:
                                                                                              blue2C3F,
                                                                                              fontWeight:
                                                                                              FontWeight.w600,
                                                                                              fontSize:
                                                                                              9,
                                                                                            ),
                                                                                          ),
                                                                                        ),
                                                                                      )
                                                                                    ],
                                                                                  )),
                                                                            ),
                                                                            TableCell(
                                                                              child: Container(
                                                                                  alignment:
                                                                                  Alignment
                                                                                      .center,
                                                                                  height:
                                                                                  height / 15,
                                                                                  child: Center(
                                                                                    child:
                                                                                    Padding(
                                                                                      padding: EdgeInsets.only(
                                                                                          left: width /
                                                                                              20),
                                                                                      child: Row(
                                                                                        children: [
                                                                                          RichText(
                                                                                            text:
                                                                                            TextSpan(
                                                                                              children: [
                                                                                                TextSpan(
                                                                                                  text: '170',
                                                                                                  style: TextStyle(
                                                                                                    fontSize: 12,
                                                                                                    fontWeight: wt500,
                                                                                                    color: black1111,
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
                                                                                          SizedBox(
                                                                                            width:
                                                                                            5,
                                                                                          ),
                                                                                          Container(
                                                                                            width:
                                                                                            width / 30,
                                                                                            height:
                                                                                            height / 40,
                                                                                            decoration:
                                                                                            BoxDecoration(
                                                                                              borderRadius:
                                                                                              BorderRadius.circular(5),
                                                                                              color:
                                                                                              blueDBF3,
                                                                                            ),
                                                                                            child:
                                                                                            Center(
                                                                                              child:
                                                                                              Text(
                                                                                                "23",
                                                                                                style: GoogleFonts.poppins(
                                                                                                  color: blue2C3F,
                                                                                                  fontWeight: FontWeight.w600,
                                                                                                  fontSize: 9,
                                                                                                ),
                                                                                              ),
                                                                                            ),
                                                                                          )
                                                                                        ],
                                                                                      ),
                                                                                    ),
                                                                                  )),
                                                                            ),
                                                                            TableCell(
                                                                              child: Container(
                                                                                  alignment:
                                                                                  Alignment
                                                                                      .center,
                                                                                  height:
                                                                                  height / 15,
                                                                                  child: Padding(
                                                                                    padding: EdgeInsets.only(
                                                                                        left: width /
                                                                                            40),
                                                                                    child: Center(
                                                                                      child: Row(
                                                                                        crossAxisAlignment:
                                                                                        CrossAxisAlignment
                                                                                            .center,
                                                                                        children: [
                                                                                          RichText(
                                                                                            text:
                                                                                            TextSpan(
                                                                                              children: [
                                                                                                TextSpan(
                                                                                                  text: '170',
                                                                                                  style: TextStyle(
                                                                                                    fontSize: 12,
                                                                                                    fontWeight: wt500,
                                                                                                    color: black1111,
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
                                                                                          SizedBox(
                                                                                            width:
                                                                                            5,
                                                                                          ),
                                                                                          Container(
                                                                                            width:
                                                                                            width / 30,
                                                                                            height:
                                                                                            height / 40,
                                                                                            decoration:
                                                                                            BoxDecoration(
                                                                                              borderRadius:
                                                                                              BorderRadius.circular(5),
                                                                                              color:
                                                                                              blueDBF3,
                                                                                            ),
                                                                                            child:
                                                                                            Center(
                                                                                              child:
                                                                                              Text(
                                                                                                "23",
                                                                                                style: GoogleFonts.poppins(
                                                                                                  color: blue2C3F,
                                                                                                  fontWeight: FontWeight.w600,
                                                                                                  fontSize: 12,
                                                                                                ),
                                                                                              ),
                                                                                            ),
                                                                                          )
                                                                                        ],
                                                                                      ),
                                                                                    ),
                                                                                  )),
                                                                            ),
                                                                            TableCell(
                                                                              child: Container(
                                                                                  alignment: Alignment
                                                                                      .centerLeft,
                                                                                  height:
                                                                                  height / 15,
                                                                                  child: Row(
                                                                                    children: [
                                                                                      RichText(
                                                                                        text:
                                                                                        TextSpan(
                                                                                          children: [
                                                                                            TextSpan(
                                                                                              text:
                                                                                              '170',
                                                                                              style:
                                                                                              TextStyle(
                                                                                                fontSize: 12,
                                                                                                fontWeight: wt500,
                                                                                                color: black1111,
                                                                                              ),
                                                                                            ),
                                                                                            TextSpan(
                                                                                              text:
                                                                                              ' AED',
                                                                                              style:
                                                                                              TextStyle(
                                                                                                fontSize: 9,
                                                                                                fontWeight: wt500,
                                                                                                color: grey5454,
                                                                                              ),
                                                                                            ),
                                                                                          ],
                                                                                        ),
                                                                                      ),
                                                                                      SizedBox(
                                                                                        width: 5,
                                                                                      ),
                                                                                      Container(
                                                                                        width:
                                                                                        width /
                                                                                            30,
                                                                                        height:
                                                                                        height /
                                                                                            40,
                                                                                        decoration:
                                                                                        BoxDecoration(
                                                                                          borderRadius:
                                                                                          BorderRadius.circular(5),
                                                                                          color:
                                                                                          blueDBF3,
                                                                                        ),
                                                                                        child:
                                                                                        Center(
                                                                                          child:
                                                                                          Text(
                                                                                            "23",
                                                                                            style:
                                                                                            GoogleFonts.poppins(
                                                                                              color:
                                                                                              blue2C3F,
                                                                                              fontWeight:
                                                                                              FontWeight.w600,
                                                                                              fontSize:
                                                                                              12,
                                                                                            ),
                                                                                          ),
                                                                                        ),
                                                                                      )
                                                                                    ],
                                                                                  )),
                                                                            ),
                                                                            TableCell(
                                                                              child: Container(
                                                                                alignment: Alignment
                                                                                    .centerLeft,
                                                                                height:
                                                                                height / 15,
                                                                                child: Padding(
                                                                                  padding: EdgeInsets
                                                                                      .only(
                                                                                      left:
                                                                                      20),
                                                                                  child: Text(
                                                                                    "Sainul Abid",
                                                                                    style: GoogleFonts
                                                                                        .poppins(
                                                                                      color:
                                                                                      black1111,
                                                                                      fontWeight:
                                                                                      FontWeight
                                                                                          .w500,
                                                                                      fontSize:
                                                                                      12,
                                                                                    ),
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                            ),
                                                                          ]);
                                                                    }),
                                                              ),
                                                              Row(
                                                                children: [
                                                                  Container(
                                                                    width: width / 18,
                                                                    alignment:
                                                                    Alignment.centerLeft,
                                                                    height: height / 20,
                                                                    color: blueDBF3,
                                                                    child: Text(
                                                                      "",
                                                                      style:
                                                                      GoogleFonts.poppins(
                                                                        color: black1111,
                                                                        fontWeight:
                                                                        FontWeight.w500,
                                                                        fontSize: 12,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  Container(
                                                                    width: width / 6,
                                                                    alignment:
                                                                    Alignment.centerLeft,
                                                                    height: height / 20,
                                                                    color: blueDBF3,
                                                                    child: Text(
                                                                      "",
                                                                      style:
                                                                      GoogleFonts.poppins(
                                                                        color: black1111,
                                                                        fontWeight:
                                                                        FontWeight.w500,
                                                                        fontSize: 12,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  Container(
                                                                    width: width / 8,
                                                                    alignment:
                                                                    Alignment.centerLeft,
                                                                    height: height / 20,
                                                                    color: blueDBF3,
                                                                    child: Text(
                                                                      "",
                                                                      style:
                                                                      GoogleFonts.poppins(
                                                                        color: black1111,
                                                                        fontWeight:
                                                                        FontWeight.w500,
                                                                        fontSize: 12,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  Container(
                                                                    width: width / 9,
                                                                    alignment:
                                                                    Alignment.centerLeft,
                                                                    height: height / 20,
                                                                    color: blueDBF3,
                                                                    child: Text(
                                                                      "",
                                                                      style:
                                                                      GoogleFonts.poppins(
                                                                        color: black1111,
                                                                        fontWeight:
                                                                        FontWeight.w500,
                                                                        fontSize: width / 135,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  Container(
                                                                    width: width / 9,
                                                                    alignment:
                                                                    Alignment.centerLeft,
                                                                    height: height / 20,
                                                                    color: blueDBF3,
                                                                    child: Text(
                                                                      "",
                                                                      style:
                                                                      GoogleFonts.poppins(
                                                                        color: black1111,
                                                                        fontWeight:
                                                                        FontWeight.w500,
                                                                        fontSize: 12,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  Container(
                                                                    width: width / 9,
                                                                    alignment:
                                                                    Alignment.centerLeft,
                                                                    height: height / 20,
                                                                    color: blueDBF3,
                                                                    child: Text(
                                                                      "",
                                                                      style:
                                                                      GoogleFonts.poppins(
                                                                        color: black1111,
                                                                        fontWeight:
                                                                        FontWeight.w500,
                                                                        fontSize: 12,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  Container(
                                                                    width: width / 6,
                                                                    alignment:
                                                                    Alignment.centerLeft,
                                                                    height: height / 20,
                                                                    color: blueDBF3,
                                                                    child: RichText(
                                                                      text: TextSpan(
                                                                        children: [
                                                                          TextSpan(
                                                                            text: '1700',
                                                                            style: TextStyle(
                                                                              fontSize: 12,
                                                                              fontWeight:
                                                                              wt700,
                                                                              color: blue2C3F,
                                                                            ),
                                                                          ),
                                                                          TextSpan(
                                                                            text: ' AED',
                                                                            style: TextStyle(
                                                                              fontSize: 9,
                                                                              fontWeight:
                                                                              wt700,
                                                                              color: blue2C3F,
                                                                            ),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  Container(
                                                                    width: width / 6,
                                                                    alignment:
                                                                    Alignment.centerLeft,
                                                                    height: height / 20,
                                                                    color: blueDBF3,
                                                                    child: RichText(
                                                                      text: TextSpan(
                                                                        children: [
                                                                          TextSpan(
                                                                            text: '1700',
                                                                            style: TextStyle(
                                                                              fontSize: 12,
                                                                              fontWeight:
                                                                              wt700,
                                                                              color: blue2C3F,
                                                                            ),
                                                                          ),
                                                                          TextSpan(
                                                                            text: ' AED',
                                                                            style: TextStyle(
                                                                              fontSize: 9,
                                                                              fontWeight:
                                                                              wt700,
                                                                              color: blue2C3F,
                                                                            ),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  Container(
                                                                    width: width / 6,
                                                                    alignment:
                                                                    Alignment.centerLeft,
                                                                    height: height / 20,
                                                                    color: blueDBF3,
                                                                    child: RichText(
                                                                      text: TextSpan(
                                                                        children: [
                                                                          TextSpan(
                                                                            text: '1700',
                                                                            style: TextStyle(
                                                                              fontSize: 12,
                                                                              fontWeight:
                                                                              wt700,
                                                                              color: blue2C3F,
                                                                            ),
                                                                          ),
                                                                          TextSpan(
                                                                            text: ' AED',
                                                                            style: TextStyle(
                                                                              fontSize: 9,
                                                                              fontWeight:
                                                                              wt700,
                                                                              color: blue2C3F,
                                                                            ),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  Container(
                                                                    width: width / 6,
                                                                    alignment:
                                                                    Alignment.centerLeft,
                                                                    height: height / 20,
                                                                    color: blueDBF3,
                                                                    child: RichText(
                                                                      text: TextSpan(
                                                                        children: [
                                                                          TextSpan(
                                                                            text: '1700',
                                                                            style: TextStyle(
                                                                              fontSize: 12,
                                                                              fontWeight:
                                                                              wt700,
                                                                              color: blue2C3F,
                                                                            ),
                                                                          ),
                                                                          TextSpan(
                                                                            text: ' AED',
                                                                            style: TextStyle(
                                                                              fontSize: 9,
                                                                              fontWeight:
                                                                              wt700,
                                                                              color: blue2C3F,
                                                                            ),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  Container(
                                                                    width: width / 8,
                                                                    alignment:
                                                                    Alignment.centerLeft,
                                                                    height: height / 20,
                                                                    color: blueDBF3,
                                                                    child: RichText(
                                                                      text: TextSpan(
                                                                        children: [
                                                                          TextSpan(
                                                                            text: '1700',
                                                                            style: TextStyle(
                                                                              fontSize: 12,
                                                                              fontWeight:
                                                                              wt700,
                                                                              color: blue2C3F,
                                                                            ),
                                                                          ),
                                                                          TextSpan(
                                                                            text: ' AED',
                                                                            style: TextStyle(
                                                                              fontSize: 9,
                                                                              fontWeight:
                                                                              wt700,
                                                                              color: blue2C3F,
                                                                            ),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  Container(
                                                                    width: width / 6,
                                                                    alignment:
                                                                    Alignment.centerLeft,
                                                                    height: height / 20,
                                                                    color:blueDBF3,
                                                                    child: Padding(
                                                                      padding: const EdgeInsets.only(left: 15),
                                                                      child: RichText(
                                                                        text: TextSpan(
                                                                          children: [
                                                                            TextSpan(
                                                                              text: '1700',
                                                                              style: TextStyle(
                                                                                fontSize: 12,
                                                                                fontWeight:
                                                                                wt700,
                                                                                color: blue2C3F,
                                                                              ),
                                                                            ),
                                                                            TextSpan(
                                                                              text: ' AED',
                                                                              style: TextStyle(
                                                                                fontSize: 9,
                                                                                fontWeight:
                                                                                wt700,
                                                                                color: blue2C3F,
                                                                              ),
                                                                            ),
                                                                          ],
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  Container(
                                                                    width: width / 6,
                                                                    alignment:
                                                                    Alignment.center,
                                                                    height: height / 20,
                                                                    color: blueDBF3,
                                                                    child: RichText(
                                                                      text: TextSpan(
                                                                        children: [
                                                                          TextSpan(
                                                                            text: '1700',
                                                                            style: TextStyle(
                                                                              fontSize: 12,
                                                                              fontWeight:
                                                                              wt700,
                                                                              color: blue2C3F,
                                                                            ),
                                                                          ),
                                                                          TextSpan(
                                                                            text: ' AED',
                                                                            style: TextStyle(
                                                                              fontSize: 9,
                                                                              fontWeight:
                                                                              wt700,
                                                                              color: blue2C3F,
                                                                            ),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  Container(
                                                                    width: width / 6,
                                                                    alignment:
                                                                    Alignment.center,
                                                                    height: height / 20,
                                                                    color: blueDBF3,
                                                                    child: Padding(
                                                                      padding:
                                                                      EdgeInsets.only(
                                                                          right:
                                                                          width / 20),
                                                                      child: RichText(
                                                                        text: TextSpan(
                                                                          children: [
                                                                            TextSpan(
                                                                              text: '1700',
                                                                              style:
                                                                              TextStyle(
                                                                                fontSize: 12,
                                                                                fontWeight:
                                                                                wt700,
                                                                                color:
                                                                                blue2C3F,
                                                                              ),
                                                                            ),
                                                                            TextSpan(
                                                                              text: ' AED',
                                                                              style:
                                                                              TextStyle(
                                                                                fontSize: 9,
                                                                                fontWeight:
                                                                                wt700,
                                                                                color:
                                                                                blue2C3F,
                                                                              ),
                                                                            ),
                                                                          ],
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  Container(
                                                                    width: width / 6,
                                                                    alignment:
                                                                    Alignment.centerLeft,
                                                                    height: height / 20,
                                                                    color: blueDBF3,
                                                                    child: Padding(
                                                                      padding: const EdgeInsets.only(left: 15),
                                                                      child: RichText(
                                                                        text: TextSpan(
                                                                          children: [
                                                                            TextSpan(
                                                                              text: '1700',
                                                                              style: TextStyle(
                                                                                fontSize: 12,
                                                                                fontWeight:
                                                                                wt700,
                                                                                color: blue2C3F,
                                                                              ),
                                                                            ),
                                                                            TextSpan(
                                                                              text: ' AED',
                                                                              style: TextStyle(
                                                                                fontSize: 9,
                                                                                fontWeight:
                                                                                wt700,
                                                                                color: blue2C3F,
                                                                              ),
                                                                            ),
                                                                          ],
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  Container(
                                                                    width: width / 5,
                                                                    alignment:
                                                                    Alignment.centerLeft,
                                                                    height: height / 20,
                                                                    color: blueDBF3,
                                                                    child: Text(
                                                                      "",
                                                                      style:
                                                                      GoogleFonts.poppins(
                                                                        color: Colors.black,
                                                                        fontWeight:
                                                                        FontWeight.w500,
                                                                        fontSize: 12,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                            ],
                                                          );
                                                        }),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          );
                                        }),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                ],
              );
            }
          )),
    );
  }
}

class DatePickersettlementGen extends StatelessWidget {
  const DatePickersettlementGen();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.grey),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            offset: const Offset(0, 4),
            blurRadius: 8,
            spreadRadius: -2,
          ),
        ],
      ),
      child: Consumer<GeneralController>(
        builder: (context, dateProvider, _) => Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            GestureDetector(
              onTap: () => _showDatePicker(context, dateProvider),
              child: Text(
                dateProvider.selectedsettlementdate.isEmpty
                    ? 'Today'
                    : dateProvider.selectedsettlementdate,
                style: const TextStyle(fontSize: 14),
              ),
            ),
            const SizedBox(width: 15),
            Container(
              height: 18,
              width: 1,
              color: Colors.grey,
            ),
            sizedBoxWT5,
            Icon(Icons.calendar_month),
          ],
        ),
      ),
    );
  }

  Future<void> _showDatePicker(
      BuildContext context, GeneralController dateProvider) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      final formattedDate =
          "${pickedDate.day}/${pickedDate.month}/${pickedDate.year}";
      dateProvider.selectSettlementDate(formattedDate);
    }
  }
}
class FilterButton extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  FilterButton({required this.label, required this.isSelected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? blue2C3F : Colors.white,
          border: Border.all(color: isSelected? Colors.transparent:grey9B9B),
          borderRadius: BorderRadius.circular(30),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 14,
            color: isSelected ? Colors.white : grey5454,
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
    );
  }
}
