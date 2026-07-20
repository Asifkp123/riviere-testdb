import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';

import '../../../Constants/SizedBox.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Providers/MainProvider.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';

class ActivityLogsOthersTabScreen extends StatelessWidget {
  ActivityLogsOthersTabScreen({super.key});
  final selectedRouteNotifier = ValueNotifier<String?>(null);
  ScrollController verticalScrollCT= ScrollController();

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    double baseFontSize = (screenWidth / 1920) * 14;
    double baseIconSize = (screenWidth / 1920) * 20;
    double basePadding = (screenWidth / 1920) * 10;
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF4F4,
      body: Column(
        children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  sizedBoxWT5,
                  Consumer<MainProvider>(
                      builder: (context,value,child) {
                        return ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            elevation: 0,
                            padding: EdgeInsets.zero,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                          onPressed: () {
                            value.selectCusFromDate(context);
                          },
                          child: Container(
                            width: width/9.3,
                            height: height/17,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(color: Color(0xFF9B9B9B)),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  blurRadius: 4,
                                  offset: const Offset(0, 2),
                                ),
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.2),
                                  blurRadius: 6,
                                  spreadRadius: -0.25,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children:  [
                                Icon(Icons.calendar_month_outlined, color: Colors.black, size: width/70),
                                SizedBox(width: 8),
                                Text_Widget(text: "From Date", fontSize: width/118,fontweight: FontWeight.w500,)
                              ],
                            ),
                          ),
                        );
                      }
                  ),
                  sizedBoxWT5,
                  Consumer<MainProvider>(
                      builder: (context,value,child) {
                        return ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            elevation: 0,
                            padding: EdgeInsets.zero,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                          onPressed: () {
                            value.selectCusToDate(context);
                          },
                          child: Container(
                            width: width/9.3,
                            height: height/17,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(color: Color(0xFF9B9B9B)),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  blurRadius: 4,
                                  offset: const Offset(0, 2),
                                ),
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.2),
                                  blurRadius: 6,
                                  spreadRadius: -0.25,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children:  [
                                Icon(Icons.calendar_month_outlined, color: Colors.black, size: width/70),
                                SizedBox(width: 8),
                                Text_Widget(text: "To Date", fontSize: width/118,fontweight: FontWeight.w500,)
                              ],
                            ),
                          ),
                        );
                      }
                  ),
                  sizedBoxWT5,
                  Consumer<MainProvider>(
                      builder: (context,value,child) {
                        return ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            elevation: 0,
                            padding: EdgeInsets.zero,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                          onPressed: () {
                            value.selectCusWeekDate(context);
                          },
                          child: Container(
                            width: width/9.3,
                            height: height/17,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(color: Color(0xFF9B9B9B)),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  blurRadius: 4,
                                  offset: const Offset(0, 2),
                                ),
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.2),
                                  blurRadius: 6,
                                  spreadRadius: -0.25,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children:  [
                                Icon(Icons.calendar_month_outlined, color: Colors.black, size: width/70),
                                SizedBox(width: 8),
                                Text_Widget(text: "Select Week",fontSize: width/118,fontweight: FontWeight.w500,)
                              ],
                            ),
                          ),
                        );
                      }
                  ),
                  sizedBoxWT5,
                  Consumer<MainProvider>(
                      builder: (context,value,child) {
                        return ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            elevation: 0,
                            padding: EdgeInsets.zero,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                          onPressed: () {
                            value.selectCusMonthDate(context);
                          },
                          child: Container(
                            width: width/9.3,
                            height: height/17,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(color: Color(0xFF9B9B9B)),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  blurRadius: 4,
                                  offset: const Offset(0, 2),
                                ),
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.2),
                                  blurRadius: 6,
                                  spreadRadius: -0.25,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children:  [
                                Icon(Icons.calendar_month_outlined, color: Colors.black, size: width/70),
                                SizedBox(width: 8),
                                Text_Widget(text: "Select Month", fontSize: width/118,fontweight: FontWeight.w500,)
                              ],
                            ),
                          ),
                        );
                      }
                  ),
                  sizedBoxWT5,
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      elevation: 0,
                      padding: EdgeInsets.zero,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    onPressed: () {},
                    child: Container(
                      width: width/10.5,
                      height: height/17,
                      decoration: BoxDecoration(
                        color: blue3F9D,
                        borderRadius: BorderRadius.circular(28),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            blurRadius: 6,
                            spreadRadius: -0.25,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.search, color: whiteFFFF,size: width/50,),
                          sizedBoxWT5,
                          Text_Widget(
                            text: "Search",
                            fontSize: width/118,
                            fontweight: wt500,
                            color: Colors.white,
                          )
                        ],
                      ),
                    ),
                  ),
                  sizedBoxWT5,
                  // Replay button
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      elevation: 0,
                      padding: EdgeInsets.zero,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    onPressed: () {},
                    child: Container(
                      width: width/38,
                      height: height/17,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: blue3F9D,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            blurRadius: 6,
                            spreadRadius: -0.25,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Icon(Icons.replay, color: whiteFFFF,size: width/50,),
                    ),
                  ),
                  sizedBoxWT5,
                ],
              ),
              Row(
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      elevation: 0,
                      padding: EdgeInsets.zero,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    onPressed: () {},
                    child: Container(
                      height: height/17,
                      width: width/7.5,
                      decoration: BoxDecoration(
                        color: blue3F9D,
                        borderRadius: BorderRadius.circular(28),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            blurRadius: 6,
                            spreadRadius: -0.25,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset("assets/web/images/excel icon.png",scale:4.5,),
                          sizedBoxWT5,
                          Text_Widget(
                            text: "Download",
                            fontSize: width/108,
                            fontweight: wt500,
                            color: Colors.white,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          sizedBoxHT20,
          Flexible(
            fit: FlexFit.tight,
            child: Container(
              height: height / 1.2,
              // width: width,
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
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                      color: tableblue,
                                      borderRadius: BorderRadius.circular(8)
                                  ),
                                  height: 54,
                                  // width: width,
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      SizedBox(
                                        width: width / 19,
                                        child: Text(
                                          "SL.No",
                                          style: GoogleFonts.poppins(
                                            color:Colors.black,
                                            fontWeight: FontWeight.w500,
                                            fontSize: width/ 120,
                                          ),
                                        ),
                                      ),
                                      SizedBox(
                                        width: width / 8,
                                        child: Text(
                                          "Region",
                                          style: GoogleFonts.poppins(
                                            color:Colors.black,
                                            fontWeight: FontWeight.w500,
                                            fontSize: width/ 120,
                                          ),
                                        ),
                                      ),
                                      SizedBox(
                                        width: width / 9,
                                        child: Text(
                                          "Route",
                                          style: GoogleFonts.poppins(
                                            color: Colors.black,
                                            fontWeight: FontWeight.w500,
                                            fontSize: width/ 120,
                                          ),
                                        ),),
                                      SizedBox(
                                        width: width / 9,
                                        child:  Text(
                                            style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width/ 120,
                                            ),
                                            "Agent Name"),
                                      ),
                                      SizedBox(
                                        width: width / 7,
                                        child: Text(
                                            style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width/ 120,
                                            ),
                                            "Customer type"),
                                      ),


                                      SizedBox(
                                        width: width / 10,
                                        child: Text(
                                          "Customer Name",
                                          style: GoogleFonts.poppins(
                                            color:Colors.black,
                                            fontWeight: FontWeight.w500,
                                            fontSize: width/ 120,
                                          ),
                                        ),
                                      ),
                                      SizedBox(
                                        width: width/ 9,
                                        child: Text(
                                          "Customer ID",
                                          style: GoogleFonts.poppins(
                                            color:Colors.black,
                                            fontWeight: FontWeight.w500,
                                            fontSize: width/ 120,
                                          ),
                                        ),
                                      ),
                                      SizedBox(
                                        width: width / 9,
                                        child: Text(
                                          "Mobile Number",
                                          style: GoogleFonts.poppins(
                                            color: Colors.black,
                                            fontWeight: FontWeight.w500,
                                            fontSize: width/ 120,
                                          ),
                                        ),
                                      ),
                                      SizedBox(
                                        width: width / 9.5,
                                        child: Text(
                                          "DSR",
                                          style: GoogleFonts.poppins(
                                            color: Colors.black,
                                            fontWeight: FontWeight.w500,
                                            fontSize: width/ 120,
                                          ),
                                        ),
                                      ),
                                      SizedBox(
                                        width: width / 9.5,
                                        child: Text(
                                          "Service Day",
                                          style: GoogleFonts.poppins(
                                            color: Colors.black,
                                            fontWeight: FontWeight.w500,
                                            fontSize: width/ 120,
                                          ),
                                        ),
                                      ),
                                      SizedBox(
                                        width: width / 8.5,
                                        child: Text(
                                          "Type",
                                          style: GoogleFonts.poppins(
                                            color:Colors.black,
                                            fontWeight: FontWeight.w500,
                                            fontSize: width/ 120,
                                          ),
                                        ),
                                      ),
                                      SizedBox(
                                        width: width / 9,
                                        child: Text(
                                          "Details",
                                          style: GoogleFonts.poppins(
                                            color:Colors.black,
                                            fontWeight: FontWeight.w500,
                                            fontSize: width/ 120,
                                          ),
                                        ),
                                      ),
                                      SizedBox(
                                        width: width / 10,
                                        child: Text(
                                          "Previous",
                                          style: GoogleFonts.poppins(
                                            color:Colors.black,
                                            fontWeight: FontWeight.w500,
                                            fontSize: width/ 120,
                                          ),
                                        ),
                                      ),
                                      SizedBox(
                                        width: width / 10,
                                        child: Text(
                                          "Edited as",
                                          style: GoogleFonts.poppins(
                                            color: Colors.black,
                                            fontWeight: FontWeight.w500,
                                            fontSize: width/ 120,
                                          ),
                                        ),
                                      ),
                                      SizedBox(
                                        width: width / 10,
                                        child: Text(
                                          "Date",
                                          style: GoogleFonts.poppins(
                                            color: Colors.black,
                                            fontWeight: FontWeight.w500,
                                            fontSize: width/ 120,
                                          ),
                                        ),
                                      ),
                                      SizedBox(
                                        width: width / 10,
                                        child: Text(
                                          "Time",
                                          style: GoogleFonts.poppins(
                                            color: Colors.black,
                                            fontWeight: FontWeight.w500,
                                            fontSize: width/ 120,
                                          ),
                                        ),
                                      ),
                                      SizedBox(
                                        width: width / 10,
                                        child: Text(
                                          "Message",
                                          style: GoogleFonts.poppins(
                                            color: Colors.black,
                                            fontWeight: FontWeight.w500,
                                            fontSize: width/ 120,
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
                                          padding:
                                          const EdgeInsets.only(left: 8),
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
                                      child: Consumer<MainProvider>(builder: (context, val, _) {
                                        return Table(
                                          columnWidths: {
                                            0: FixedColumnWidth(width / 19),
                                            1: FixedColumnWidth(width / 8),
                                            2: FixedColumnWidth(width / 9),
                                            3: FixedColumnWidth(width / 9),
                                            4: FixedColumnWidth(width / 7),
                                            5: FixedColumnWidth(width / 10),
                                            6: FixedColumnWidth(width / 9),
                                            7: FixedColumnWidth(width / 9),
                                            8: FixedColumnWidth(width / 9.5),
                                            9:FixedColumnWidth(width/9.5),
                                            10:FixedColumnWidth(width/8.5),
                                            11:FixedColumnWidth(width/9),
                                            12:FixedColumnWidth(width/10),
                                            13:FixedColumnWidth(width/10),
                                            14:FixedColumnWidth(width/10),
                                            15:FixedColumnWidth(width/10),
                                            16:FixedColumnWidth(width/10),
                                          },
                                          children:List.generate(1, (index) {
                                            Color colorRow = index.isEven ? Colors.white : whiteF4F4;
                                            return TableRow(
                                              decoration: BoxDecoration(
                                                color: colorRow,
                                              ),
                                              children: [
                                                TableCell(
                                                  child: Container(
                                                    alignment: Alignment.centerLeft,
                                                    height: height / 20,
                                                    child: Text(
                                                      "1",
                                                      style: GoogleFonts.poppins(
                                                        color: Colors.black,
                                                        fontWeight: FontWeight.w500,
                                                        fontSize: width/ 135,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                TableCell(
                                                  child: Container(
                                                    alignment: Alignment.centerLeft,
                                                    height: height / 15,
                                                    child: Text(
                                                      "Dubai",
                                                      style: GoogleFonts.poppins(
                                                        color: Colors.black,
                                                        fontWeight: FontWeight.w500,
                                                        fontSize:  width/ 135,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                TableCell(
                                                  child: Container(
                                                    alignment: Alignment.centerLeft,
                                                    height:height / 15,
                                                    child: Text(
                                                      "106",
                                                      style: GoogleFonts.poppins(
                                                        color:Colors.black,
                                                        fontWeight: FontWeight.w500,
                                                        fontSize:  width/ 135,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                TableCell(
                                                  child: Container(
                                                    alignment: Alignment.centerLeft,
                                                    height: height / 15,
                                                    child: Text(
                                                      "Muhammed Ch",
                                                      style: GoogleFonts.poppins(
                                                        color:Colors.black,
                                                        fontWeight: FontWeight.w500,
                                                        fontSize:  width/ 135,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                TableCell(
                                                  child: Container(
                                                    alignment: Alignment.centerLeft,
                                                    height:height / 15,
                                                    child: Text(
                                                      "Residence Customer",
                                                      // DateFormat('dd-MM-yyyy hh:mm a').format("f"),
                                                      style: GoogleFonts.poppins(
                                                        color:Colors.black,
                                                        fontWeight: FontWeight.w500,
                                                        fontSize:  width/ 135,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                TableCell(
                                                  child: Container(
                                                    alignment: Alignment.centerLeft,
                                                    height: height / 15,
                                                    child: Text(
                                                      "Asif Rahman",
                                                      style: GoogleFonts.poppins(
                                                        color: Colors.black,
                                                        fontWeight: FontWeight.w500,
                                                        fontSize: width/ 135,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                TableCell(
                                                  child: Container(
                                                    alignment: Alignment.centerLeft,
                                                    height: height / 15,
                                                    child: Text(
                                                      "10265",
                                                      style: GoogleFonts.poppins(
                                                        color: Colors.black,
                                                        fontWeight: FontWeight.w500,
                                                        fontSize: width/ 135,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                TableCell(
                                                  child: Container(
                                                    alignment: Alignment.center,
                                                    height: height / 15,
                                                    child: Align(
                                                      alignment: Alignment.centerLeft,
                                                      child: Padding(
                                                        padding: const EdgeInsets.only(right: 10),
                                                        child: Text(
                                                          "+91345-67584",
                                                          style: GoogleFonts.poppins(
                                                            color:Colors.black,
                                                            fontWeight: FontWeight.w500,
                                                            fontSize:  width/ 135,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                TableCell(
                                                  child: Container(
                                                    alignment: Alignment.centerLeft,
                                                    height: height / 15,
                                                    child: Text(
                                                      "5",
                                                      style: GoogleFonts.poppins(
                                                        color: Colors.black,
                                                        fontWeight: FontWeight.w500,
                                                        fontSize:  width/ 135,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                TableCell(
                                                  child: Container(
                                                    alignment: Alignment.centerLeft,
                                                    height: height / 15,
                                                    child: Text(
                                                      "Monday",
                                                      style: GoogleFonts.poppins(
                                                        color: Colors.black,
                                                        fontWeight: FontWeight.w500,
                                                        fontSize: width/ 135,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                TableCell(
                                                  child: Container(
                                                    alignment: Alignment.centerLeft,
                                                    height: height / 15,
                                                    child: Text(
                                                      "Customer Details Edited",
                                                      style: GoogleFonts.poppins(
                                                        color:Colors.black,
                                                        fontWeight: FontWeight.w500,
                                                        fontSize:  width/ 135,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                TableCell(
                                                  child: Container(
                                                    alignment: Alignment.centerLeft,
                                                    height: height / 15,
                                                    child: Text(
                                                      "Room Number",
                                                      style: GoogleFonts.poppins(
                                                        color: Colors.black,
                                                        fontWeight: FontWeight.w500,
                                                        fontSize:  width/ 135,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                TableCell(
                                                  child: Container(
                                                    alignment: Alignment.centerLeft,
                                                    height: height / 15,
                                                    child: Text(
                                                      "102",
                                                      style: GoogleFonts.poppins(
                                                        color: Colors.black,
                                                        fontWeight: FontWeight.w500,
                                                        fontSize: width/ 135,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                TableCell(
                                                  child: Container(
                                                    alignment: Alignment.centerLeft,
                                                    height: height / 15,
                                                    child: Text(
                                                      "104",
                                                      style: GoogleFonts.poppins(
                                                        color: Colors.black,
                                                        fontWeight: FontWeight.w500,
                                                        fontSize: width/ 135,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                TableCell(
                                                  child: Container(
                                                    alignment: Alignment.centerLeft,
                                                    height: height / 15,
                                                    child: Text(
                                                      "08/12/2024",
                                                      style: GoogleFonts.poppins(
                                                        color: Colors.black,
                                                        fontWeight: FontWeight.w500,
                                                        fontSize: width/ 135,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                TableCell(
                                                  child: Container(
                                                    alignment: Alignment.centerLeft,
                                                    height: height / 15,
                                                    child: Text(
                                                      "10:30 AM",
                                                      style: GoogleFonts.poppins(
                                                        color: Colors.black,
                                                        fontWeight: FontWeight.w500,
                                                        fontSize: width/ 135,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                TableCell(
                                                  child: Container(
                                                    alignment: Alignment.centerLeft,
                                                    height: height / 15,
                                                    child: Text(
                                                      "----------",
                                                      style: GoogleFonts.poppins(
                                                        color: Colors.black,
                                                        fontWeight: FontWeight.w500,
                                                        fontSize: width/ 135,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            );
                                          }),

                                        );

                                      })),
                                ),
                              ],
                            ),
                          );
                        }
                    ),
                  ),
                  Consumer<MainProvider>(
                      builder: (context,val,child) {
                        return Container(
                          height: height / 12,
                          padding: EdgeInsets.only(left: height / 97),
                          decoration: BoxDecoration(
                            color: Colors.white,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              InkWell(
                                onTap: () {
                                  val.previousPage();
                                },
                                child: Icon(Icons.arrow_back_ios_rounded,size: 15,),
                              ),
                              SizedBox(width: 20),
                              Row(
                                children: [
                                  if (val.currentPage > 1)
                                    Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 4.0),
                                      child: Text(
                                        '1',
                                        style: TextStyle(
                                          fontWeight: 1 == val.currentPage ? FontWeight.bold : FontWeight.normal,
                                          color: 1 == val.currentPage ? Color(0xffEE2724) : Colors.black,
                                        ),
                                      ),
                                    ),
                                  if (val.currentPage > 2)
                                    Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 4.0),
                                      child: Text(
                                        '2',
                                        style: TextStyle(
                                          fontWeight: 2 == val.currentPage ? FontWeight.bold : FontWeight.normal,
                                          color: 2 == val.currentPage ? Color(0xffEE2724) : Colors.black,
                                        ),
                                      ),
                                    ),

                                  if (val.currentPage > 3 && val.totalPages > 5)
                                    Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 4.0),
                                      child: Text("..."),
                                    ),

                                  // This condition ensures we only show the previous pages relevant to the current page
                                  if (val.currentPage > 3)
                                    Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 4.0),
                                      child: Text(
                                        (val.currentPage - 2).toString(),
                                        style: TextStyle(
                                          fontWeight: (val.currentPage - 2) == val.currentPage ? FontWeight.bold : FontWeight.normal,
                                          color: (val.currentPage - 2) == val.currentPage ? Color(0xffEE2724) : Colors.black,
                                        ),
                                      ),
                                    ),
                                  if (val.currentPage > 2)
                                    Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 4.0),
                                      child: Text(
                                        (val.currentPage - 1).toString(),
                                        style: TextStyle(
                                          fontWeight: (val.currentPage - 1) == val.currentPage ? FontWeight.bold : FontWeight.normal,
                                          color: (val.currentPage - 1) == val.currentPage ? Color(0xffEE2724) : Colors.black,
                                        ),
                                      ),
                                    ),

                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 4.0),
                                    child: Text(
                                      val.currentPage.toString(),
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xffEE2724),
                                      ),
                                    ),
                                  ),

                                  // Make sure to check totalPages to prevent index out of bounds
                                  if (val.currentPage < val.totalPages)
                                    Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 4.0),
                                      child: Text(
                                        (val.currentPage + 1).toString(),
                                        style: TextStyle(
                                          fontWeight: (val.currentPage + 1) == val.currentPage ? FontWeight.bold : FontWeight.normal,
                                          color: (val.currentPage + 1) == val.currentPage ? Color(0xffEE2724) : Colors.black,
                                        ),
                                      ),
                                    ),

                                  if (val.currentPage < val.totalPages - 1)
                                    Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 4.0),
                                      child: Text(
                                        (val.currentPage + 2).toString(),
                                        style: TextStyle(
                                          fontWeight: (val.currentPage + 2) == val.currentPage ? FontWeight.bold : FontWeight.normal,
                                          color: (val.currentPage + 2) == val.currentPage ? Color(0xffEE2724) : Colors.black,
                                        ),
                                      ),
                                    ),

                                  if (val.currentPage < val.totalPages - 3)
                                    Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 4.0),
                                      child: Text("..."),
                                    ),
                                  if (val.totalPages > 5)
                                    Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 4.0),
                                      child: Text(
                                        val.totalPages.toString(),
                                        style: TextStyle(
                                          fontWeight: val.currentPage == val.totalPages ? FontWeight.bold : FontWeight.normal,
                                          color: val.currentPage == val.totalPages ? Color(0xffEE2724) : Colors.black,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                              SizedBox(width: 20),

                              InkWell(
                                onTap: () {
                                  val.nextPage();
                                },
                                child: Icon(Icons.arrow_forward_ios_outlined,size: 15,),
                              ),
                            ],
                          ),
                        );
                      }
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
