import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/views/phoneOrderScreen/phoneOrderScreen.dart';
import 'package:share_plus/share_plus.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';

class InvoiceForServiceAgreement extends StatelessWidget {
  const InvoiceForServiceAgreement({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteFFFF,
      appBar: AppBar(
        title: Text_Widget(text: "Invoice", fontSize: 18,fontweight: FontWeight.w500),
        centerTitle: true,
        backgroundColor: const Color(0xFFF9F9F9),
        leading: InkWell(
            onTap: (){
              back(context);
            },
            child: const Icon(Icons.arrow_back_ios, color: Colors.black)),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 27),
          child: Column(
            children: [
              Stack(
                children: [
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(horizontal: 15, vertical: 20),
                    decoration: BoxDecoration(
                      color: Colors.white, // Background color of the container
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0x1A000000), // Matches #0000001A
                          offset:
                          Offset(0, 0), // No horizontal or vertical offset
                          blurRadius: 6, // Creates a 6px blur
                          spreadRadius: 0, // No spread
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Service Agreement ",
                                  style: GoogleFonts.inter(
                                    fontSize: 14,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                Text(
                                  "Ref.No. 1311774",
                                  style: GoogleFonts.inter(
                                    fontSize: 11,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Text(
                                  "New Agreement ",
                                  style: GoogleFonts.inter(
                                    fontSize: 8,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Image.asset(
                                  "assets/images/Logo.png",
                                  scale: 4,
                                ),
                                SizedBox(
                                  height: 2,
                                ),
                                Text(
                                  "Riviere-Mineral-Water ",
                                  style: GoogleFonts.inter(
                                    fontSize: 8,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                Text(
                                  "Inside (ICAD - Building #504 - Al Jazair St - 1)",
                                  style: GoogleFonts.inter(
                                    fontSize: 8,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Text(
                                  "Toll Free 800 50005",
                                  style: GoogleFonts.inter(
                                    fontSize: 8,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                Text(
                                  "email: info@rivierewater.com",
                                  style: GoogleFonts.inter(
                                    fontSize: 8,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w400,
                                  ),
                                )
                              ],
                            ),
                          ],
                        ),
                        sizedBoxHT10,
                        Divider(
                          color: grey9B9B.withOpacity(0.5),
                        ),
                        sizedBoxHT10,
                        Row(
                          children: [
                            Expanded(
                              child: RichText(
                                text: TextSpan(
                                  style: GoogleFonts.inter(
                                    fontSize: 7,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w400,
                                  ),
                                  children: [
                                    const TextSpan(
                                      text:
                                      "This agreed between both parties mentioned here under on the",
                                    ),
                                    TextSpan(
                                      text: "Date of 01/01/2025",
                                      style: GoogleFonts.inter(
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black,
                                        fontSize: 8,
                                      ),
                                    ),
                                    const TextSpan(
                                      text:
                                      " Riviere Mineral Water desalination & filling factory shall be called first party and",
                                    ),
                                  ],
                                ),
                                softWrap: true,
                                overflow: TextOverflow.visible,
                              ),
                            ),
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Mr",
                                    style: GoogleFonts.inter(
                                      fontSize: 7,
                                      color: Colors.black,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  Text(
                                    "Muhammed Faris KK",
                                    style: GoogleFonts.inter(
                                      fontSize: 10,
                                      color: Colors.black,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  Text(
                                    "Dubai,Route 60, Shamkha 21, Al Nasar Building",
                                    style: GoogleFonts.inter(
                                      fontSize: 8,
                                      color: Colors.black,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    maxLines: 1,
                                  ),
                                  Text(
                                    "005 7483347",
                                    style: GoogleFonts.inter(
                                      fontSize: 8,
                                      color: Colors.black,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  Text(
                                    "Faris@gmail.com",
                                    style: GoogleFonts.inter(
                                      fontSize: 8,
                                      color: Colors.black,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  )
                                ],
                              ),
                            ),
                            SizedBox(
                              width: 40,
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Text(
                                  "Amount",
                                  style: GoogleFonts.inter(
                                    fontSize: 8,
                                    color: Colors.grey,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                Text(
                                  "AED 0.00",
                                  style: GoogleFonts.inter(
                                    fontSize: 9,
                                    color: Colors.red,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                Text(
                                  "Issued on: Dec 2, 2024 at 10:00 AM",
                                  style: GoogleFonts.inter(
                                    fontSize: 8,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            )
                          ],
                        ),
                        sizedBoxHT10,
                        Column(
                          children: [
                            SizedBox(
                              width: double.infinity,
                              child: DataTable(
                                columnSpacing: 29,
                                horizontalMargin: 0,
                                dataRowMinHeight: 5,
                                dataRowMaxHeight: 15,
                                headingRowColor: MaterialStateColor.resolveWith(
                                      (states) => whiteFFFF,
                                ),
                                dividerThickness: 1.01,
                                showBottomBorder: true,
                                border: TableBorder.symmetric(
                                  // inside: BorderSide(color: Colors.transparent),
                                  //outside: BorderSide(color: Colors.transparent),
                                ),
                                headingRowHeight: 20,
                                columns: <DataColumn>[
                                  DataColumn(
                                    label: Text(
                                      "RETURN  ITEM",
                                      style: GoogleFonts.inter(
                                        fontSize: 8,
                                        color: Colors.black,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                  DataColumn(
                                    label: Text(
                                      "Sale Type",
                                      style: GoogleFonts.inter(
                                        fontSize: 8,
                                        color: Colors.black,
                                        fontWeight: FontWeight.w600,
                                      ),
                                      maxLines: 1,
                                    ),
                                  ),
                                  DataColumn(
                                    label: Text(
                                      "RATE",
                                      style: GoogleFonts.inter(
                                        fontSize: 8,
                                        color: Colors.black,
                                        fontWeight: FontWeight.w600,
                                      ),
                                      maxLines: 1,
                                    ),
                                  ),
                                  DataColumn(
                                    label: Text(
                                      "AMOUNT",
                                      style: GoogleFonts.inter(
                                        fontSize: 8,
                                        color: Colors.black,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ],
                                rows: [
                                  DataRow(
                                    cells: [
                                      DataCell(
                                        Text(
                                          "Hot & Cool Dispenser  (RD987456321359)",
                                          style: GoogleFonts.inter(
                                            fontSize: 7.45,
                                            color: Colors.black,
                                            fontWeight: FontWeight.w600,
                                          ),
                                          maxLines: 1,
                                        ),
                                      ),
                                      DataCell(
                                        Text(
                                          "Facility",
                                          style: GoogleFonts.inter(
                                            fontSize: 7,
                                            color: Colors.black,
                                            fontWeight: FontWeight.w500,
                                          ),
                                          maxLines: 1,
                                        ),
                                      ),
                                      DataCell(
                                        Text(
                                          "AED 0.00",
                                          style: GoogleFonts.inter(
                                            fontSize: 7,
                                            color: Colors.black,
                                            fontWeight: FontWeight.w500,
                                          ),
                                          maxLines: 1,
                                        ),
                                      ),
                                      DataCell(
                                        Text(
                                          "AED 0.00",
                                          style: GoogleFonts.inter(
                                            fontSize: 7,
                                            color: Colors.black,
                                            fontWeight: FontWeight.w800,
                                          ),
                                          maxLines: 1,
                                        ),
                                      ),
                                    ],
                                  ),
                                  // DataRow(
                                  //   cells: [
                                  //     DataCell(
                                  //       Text(
                                  //         "Mini Water Dispenser",
                                  //         style: GoogleFonts.inter(
                                  //           fontSize: 7.45,
                                  //           color: Colors.black,
                                  //           fontWeight: FontWeight.w600,
                                  //         ),
                                  //         maxLines: 1,
                                  //       ),
                                  //     ),
                                  //     DataCell(
                                  //       Text(
                                  //         "Facility",
                                  //         style: GoogleFonts.inter(
                                  //           fontSize: 7,
                                  //           color: Colors.black,
                                  //           fontWeight: FontWeight.w500,
                                  //         ),
                                  //         maxLines: 1,
                                  //       ),
                                  //     ),
                                  //     DataCell(
                                  //       Text(
                                  //         "AED 0.00",
                                  //         style: GoogleFonts.inter(
                                  //           fontSize: 7,
                                  //           color: Colors.black,
                                  //           fontWeight: FontWeight.w500,
                                  //         ),
                                  //         maxLines: 1,
                                  //       ),
                                  //     ),
                                  //     DataCell(
                                  //       Text(
                                  //         "AED 0.00",
                                  //         style: GoogleFonts.inter(
                                  //           fontSize: 7,
                                  //           color: Colors.black,
                                  //           fontWeight: FontWeight.w800,
                                  //         ),
                                  //         maxLines: 1,
                                  //       ),
                                  //     ),
                                  //   ],
                                  // ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        sizedBoxHT16,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            RichText(
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: "Total Return Amount",
                                    style: GoogleFonts.inter(
                                      fontSize: 9,
                                      color: Colors.black,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  TextSpan(
                                    text: ":     ",
                                    style: GoogleFonts.inter(
                                      fontSize: 9,
                                      color: Colors.black,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  TextSpan(
                                    text: "AED 20.00",
                                    style: GoogleFonts.inter(
                                      fontSize: 9,
                                      color: Colors.black,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ],
                              ),
                            )
                          ],
                        ),
                        SizedBox(
                          height: 40,
                        ),
                        Container(
                          width: double.infinity,
                          padding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                              color: Colors
                                  .white, // Background color of the container
                              border:
                              Border.all(color: grey9B9B.withOpacity(0.3))),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "PAYMENT DETAILS\nPayment Mode : Cash",
                                style: GoogleFonts.inter(
                                  fontSize: 7,
                                  color: Colors.black,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                        sizedBoxHT15,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Sales Executive Name   : Rahman\nArea Salesman Mob No : 055 8745216  ",
                              style: GoogleFonts.inter(
                                fontSize: 6.69,
                                color: Colors.black,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  "Service Day : Monday ",
                                  style: GoogleFonts.inter(
                                    fontSize: 6,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Text(
                                  "Thank You!",
                                  style: GoogleFonts.inter(
                                    fontSize: 8,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),



            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(vertical: 7,horizontal: 7),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: SecondaryButton_Widget(text: "Share Agreement", onPressed: () {
                Share.share("Here is the agreement: [link or content]");
              },
              ),
            ),
            sizedBoxWT10,
            Expanded(
              child: PrimaryButton_Widget(text: "Continue", onPressed: () {
                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return Center(
                      child: Container(
                        width: 370,
                        padding: EdgeInsets.symmetric(vertical: 34),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Color(0x1A000000),
                              offset: Offset(0, 0),
                              blurRadius: 6,
                              spreadRadius: 0,
                            ),
                          ],
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  "Confirm the 4 AED service charge",
                                  style: GoogleFonts.inter(
                                      fontSize: 14,
                                      color: Colors.black,
                                      fontWeight: FontWeight.w500,
                                      decoration: TextDecoration.none
                                  ),
                                ),
                                SizedBox(height: 5),
                                Text(
                                  "has been received.",
                                  style: GoogleFonts.inter(
                                      fontSize: 14,
                                      color: Colors.black,
                                      fontWeight: FontWeight.w500,
                                      decoration: TextDecoration.none
                                  ),
                                ),
                              ],
                            ),

                            SizedBox(height: 30),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                // Cancel Button
                                ElevatedButton(
                                  onPressed: () {
                                    back(context);
                                  },
                                  style: ElevatedButton.styleFrom(
                                    elevation: 0,
                                    foregroundColor: Color(0xFF2C3F9D), backgroundColor: Colors.white,
                                    side: BorderSide(color: Color(0xFF2C3F9D), width: 0.44),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(24),
                                    ),
                                    padding: const EdgeInsets.symmetric(horizontal: 55, vertical: 12),
                                  ),
                                  child: Text(
                                    'Cancel',
                                    style: TextStyle(
                                      color: Color(0xFF2C3F9D),
                                      fontSize: font14,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                                sizedBoxWT15,
                                // Submit Button
                                ElevatedButton(
                                  onPressed: () {
                                    callNext(PhoneOrderScreen(), context);
                                  },
                                  style: ElevatedButton.styleFrom(
                                    elevation: 0,
                                    foregroundColor: Colors.white, backgroundColor: Color(0xFF2C3F9D),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(24),
                                    ),
                                    padding: const EdgeInsets.symmetric(horizontal: 55, vertical: 12),
                                  ),
                                  child: Text(
                                    'Confirm',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: font14,
                                      fontWeight: FontWeight.w600,
                                    ),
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
              },),
            ),
          ],
        ),
      ),
    );
  }
}
