import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/my_functions.dart';

import '../../../../Constants/myColors.dart';
import '../../../../Widgets/AlertBoxes/orderCancel_customerApp.dart';

class ActivitylogsPage extends StatelessWidget {
  const ActivitylogsPage({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return  SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          centerTitle: true,
          title: Text(
            'Activity Logs',
            style: GoogleFonts.poppins(
              color: Colors.black,
              fontWeight: wt500,
              fontSize: width / 22.83,
            ),
          ),
          backgroundColor:Colors.grey.withOpacity(0.10),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding:  EdgeInsets.symmetric(horizontal: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [

                // First Container
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(15),
                  margin: EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.1),
                        spreadRadius: 1,
                        blurRadius: 5,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Phone Order",
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              fontWeight: wt700,
                            ),
                          ),
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: Color(0xFFFFEFD9),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              "Pending",
                              style: GoogleFonts.poppins(
                                color: Color(0xFF9500).withOpacity(1),
                                fontSize: 12,
                                fontWeight: wt600,
                              ),
                            ),
                          ),
                        ],
                      ),
                      // SizedBox(height: 5),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Text(
                                "Five Gallon Bottle",
                                style: GoogleFonts.poppins(
                                  fontSize: 12,
                                  fontWeight: wt400,
                                ),
                              ),
                              SizedBox(width: width/56.76),
                              Text(
                                "1",
                                style: GoogleFonts.poppins(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                          Text(
                            "6.5 AED",
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 5),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "26-12-2024  03:04 PM",
                            style: GoogleFonts.poppins(
                              color: Colors.grey,
                              fontSize: 12,
                              fontWeight: wt500
                            ),
                          ),
                          Row(
                            children: [
                              Text(
                                "Delivery Time ",
                                style: GoogleFonts.poppins(
                                  color: Colors.grey,
                                  fontSize: 12,
                                 fontWeight:  wt500,
                                ),
                              ),
                              Text(
                                "03:04 PM",
                                style: GoogleFonts.poppins(
                                  color: Colors.grey,
                                  fontSize: width/30,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(height: 15),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 19, vertical: 12),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(35),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  spreadRadius: 1,
                                  blurRadius: 5,
                                  offset: Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                               Image.asset("assets/reshedule.png",scale: 5,),
                                SizedBox(width: 8),
                                Text(
                                  "Reschedule",
                                  style: GoogleFonts.poppins(
                                    color: blue3F9D,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(width: 15.56,),
                          InkWell(
                            onTap: () => callNext(orderCancel_customerApp(), context),
                            child: Container(
                              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 9),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(35),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.1),
                                    spreadRadius: 1,
                                    blurRadius: 5,
                                    offset: Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Image.asset("assets/cancelorder.png",scale: 4,),
                                  SizedBox(width: 5),
                                  Text(
                                    "Cancel Order",
                                    style: GoogleFonts.poppins(
                                      color: Colors.red,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),


                // SecondContainer
                sizedBoxHT5,
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(15),
                  margin: EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.1),
                        spreadRadius: 1,
                        blurRadius: 5,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Complaint - Service",
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              fontWeight: wt700,
                            ),
                          ),
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: Color(0xFFE8F5E9),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              "Resolved",
                              style: GoogleFonts.poppins(
                                color: Color(0xff34C759).withOpacity(1),
                                fontSize:12,
                                fontWeight: wt600
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 5),
                      Text(
                        "Dissatisfied with delivery time",
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          fontWeight: wt400,
                        ),
                      ),
                      SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "26-12-2024  03:04 PM",
                            style: GoogleFonts.poppins(
                                color: Colors.grey,
                                fontSize: 12,
                                fontWeight: wt500
                            ),
                          ),
                          Text(
                            "26-12-2024  03:04 PM",
                            style: GoogleFonts.poppins(
                                color: Colors.grey,
                                fontSize: 12,
                                fontWeight: wt500
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // 3rd Container
                sizedBoxHT5,
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(15),
                  margin: EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.1),
                        spreadRadius: 1,
                        blurRadius: 5,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Complaint - Service",
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              fontWeight: wt700,
                            ),
                          ),
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: Color(0xFFE8F5E9),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              "Resolved",
                              style: GoogleFonts.poppins(
                                  color: Color(0xff34C759).withOpacity(1),
                                  fontSize: 12,
                                  fontWeight: wt600
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 5),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              "Previous Room Number : 102 ",
                              style: GoogleFonts.poppins(
                                fontSize: 11,
                                fontWeight: wt400,
                              ),
                            ),
                          ),
                          Expanded(
                            child: Text(
                              "Previous Room Edited as : 104",
                              style: GoogleFonts.poppins(
                                fontSize: 11,
                                fontWeight: wt400,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "26-12-2024  03:04 PM",
                            style: GoogleFonts.poppins(
                                color: Colors.grey,
                                fontSize: 12,
                                fontWeight: wt500
                            ),
                          ),
                          Text(
                            "26-12-2024  03:04 PM",
                            style: GoogleFonts.poppins(
                                color: Colors.grey,
                                fontSize: 12,
                                fontWeight: wt500
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

              ],
            ),
          ),
        ),
      ),
    );
  }
}
