import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/my_functions.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/AlertBoxes/orderCancel_customerApp.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';

class ActivitylogsPage extends StatelessWidget {
  const ActivitylogsPage({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return  Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            AppBar(
              centerTitle: true,
              title: Text(
                'Activity Logs',
                style: GoogleFonts.poppins(
                  color: Colors.black,
                  fontWeight: wt500,
                  fontSize: font16
                ),
              ),
              backgroundColor:Colors.grey.withOpacity(0.10),
            ),
            Padding(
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
                              // onTap: () => callNext(orderCancel_customerApp(), context),
                              onTap: () {
                                showDialog(
                                  context: context,
                                  builder: (BuildContext context) {
                                    return AlertDialog(
                                      backgroundColor: whiteFFFF,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(15),
                                      ),
                                      content: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Column(
                                            children: [
                                              Center(child: Image.asset("assets/cancelOrederic.png", scale: 4)),
                                              sizedBoxHT15,
                                              Center(
                                                child: Text_Widget(
                                                  text: 'Cancel Order',
                                                  fontSize: font16,
                                                  fontweight: wt600,
                                                  color: black1111,
                                                ),
                                              ),
                                              sizedBoxHT10,
                                              Center(
                                                child: Text_Widget(
                                                  text: 'Are you sure you want to cancel this order?',
                                                  fontSize: font12,
                                                  fontweight: wt400,
                                                  color: black1111,
                                                ),
                                              ),
                                            ],
                                          ),
                                          sizedBoxHT10,
                                          Row(
                                            children: [
                                              // Cancel Button
                                              InkWell(
                                                onTap: () {
                                                  Navigator.pop(context); // Close the dialog
                                                },
                                                child: Container(
                                                  height: height / 23,
                                                  width: width / 3.1,
                                                  decoration: BoxDecoration(
                                                    borderRadius: BorderRadius.circular(18),
                                                    color: greyF4F4,
                                                  ),
                                                  child: Center(
                                                    child: Text_Widget(
                                                      text: "No",
                                                      fontSize: font14,
                                                      fontweight: wt600,
                                                      color: black1111,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              sizedBoxWT10,
                                              // Confirm Button
                                              InkWell(
                                                onTap: () {
                                                  Navigator.pop(context); // Close the dialog
                                                  // Perform your action, e.g., cancel order
                                                },
                                                child: Container(
                                                  height: height / 23,
                                                  width: width / 3.1,
                                                  decoration: BoxDecoration(
                                                    borderRadius: BorderRadius.circular(18),
                                                    color: blue3F9D,
                                                  ),
                                                  child: Center(
                                                    child: Text_Widget(
                                                      text: "Yes",
                                                      fontSize: font14,
                                                      fontweight: wt600,
                                                      color: whiteFFFF,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          )
                                        ],
                                      ),
                                    );
                                  },
                                );
                              },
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
          ],
        ),
      ),
    );
  }
}
