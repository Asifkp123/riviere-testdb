import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';

import '../../../../../../Widgets/textWidget/texts_Widget.dart';

class InvoiceCustomer extends StatelessWidget {
  const InvoiceCustomer({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteFFFF,
      appBar: AppBar(
        title: Text_Widget(text: "Refer & Earn", fontSize: 18,fontweight: FontWeight.w500),
        centerTitle: true,
        backgroundColor: const Color(0xFFF9F9F9),
        leading: InkWell(
          onTap: (){
            back(context);
          },
            child: const Icon(Icons.arrow_back_ios, color: Colors.black)),
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 15),
        child: Column(
          children: [
            Container(
              width: width,
             padding: EdgeInsets.symmetric(horizontal: 20,vertical: 20),
              decoration: BoxDecoration(
                color: Colors.white, // Background color of the container
                boxShadow: [
                  BoxShadow(
                    color: const Color(0x1A000000), // Matches #0000001A
                    offset: Offset(0, 0), // No horizontal or vertical offset
                    blurRadius: 6, // Creates a 6px blur
                    spreadRadius: 0, // No spread
                  ),
                ],
              ),
              child: Column(
                children: [
                  Row(crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Image.asset("assets/images/Logo.png",scale: 4,),
                          SizedBox(height: 2,),
                          Text("Riviere-Mineral-Water Desalination &\nFilling Factory ",
                            style: GoogleFonts.inter(
                              fontSize: 8,
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Text("Tel: +97 125500280 ",
                            style: GoogleFonts.inter(
                              fontSize: 8,
                              color: Colors.black,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          Text("Temail: accounts@rivierewatyer.com",
                            style: GoogleFonts.inter(
                              fontSize: 8,
                              color: Colors.black,
                              fontWeight: FontWeight.w400,
                            ),
                          )
                        ],
                      ),
                      Column(crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Tax Invoice ",
                            style: GoogleFonts.inter(
                              fontSize: 14,
                              color: Colors.black,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          Text("TRN: 100254789654123",
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),

                    ],
                  ),
                  sizedBoxHT10,
                  Divider(color: grey9B9B.withOpacity(0.5),),
                  sizedBoxHT10,
                  Row(crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Mr",
                              style: GoogleFonts.inter(
                                fontSize: 7,
                                color: Colors.black,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Text("Muhammed Faris KK",
                              style: GoogleFonts.inter(
                                fontSize: 10,
                                color: Colors.black,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text("Dubai,Route 60, Shamkha 21, Al Nasar Building",
                              style: GoogleFonts.inter(
                                fontSize: 8,
                                color: Colors.black,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Text("005 7483347",
                              style: GoogleFonts.inter(
                                fontSize: 8,
                                color: Colors.black,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Text("Faris@gmail.com",
                              style: GoogleFonts.inter(
                                fontSize: 8,
                                color: Colors.black,
                                fontWeight: FontWeight.w500,
                              ),
                            )
                          ],
                        ),
                      ),
                     SizedBox(width: 40,),
                      Expanded(
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text("Invoice",
                                    style: GoogleFonts.inter(
                                      fontSize: 6,
                                      color: Colors.black,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                ),
                                Text(": ",
                                  style: GoogleFonts.inter(
                                    fontSize: 12,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Expanded(
                                  child: Text("AUHINV24- 1027603",
                                    style: GoogleFonts.inter(
                                      fontSize: 6,
                                      color: Colors.black,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                Expanded(
                                  child: Text("Payment Mode",
                                    style: GoogleFonts.inter(
                                      fontSize: 6,
                                      color: Colors.black,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                ),
                                Text(": ",
                                  style: GoogleFonts.inter(
                                    fontSize: 12,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Expanded(
                                  child: Text("Cash",
                                    style: GoogleFonts.inter(
                                      fontSize: 6,
                                      color: Colors.black,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                Expanded(
                                  child: Text("Date & Time",
                                    style: GoogleFonts.inter(
                                      fontSize: 6,
                                      color: Colors.black,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                ),
                                Text(": ",
                                  style: GoogleFonts.inter(
                                    fontSize: 12,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Expanded(
                                  child: Text("Dec 2, 2024 at 10:00 AM",
                                    style: GoogleFonts.inter(
                                      fontSize: 6,
                                      color: Colors.black,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                        
                          ],
                        ),
                      ),

                    ],
                  ),
                  sizedBoxHT10,
                  Row(
                    children: [
                      Expanded(
                        child: Text("DESCRIPTION",
                          style: GoogleFonts.inter(
                            fontSize: 7.8,
                            color: Colors.black,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      SizedBox(width: 20,),
                      Expanded(
                        child: Text("D.O.No",
                          style: GoogleFonts.inter(
                            fontSize: 8,
                            color: Colors.black,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Text("Price",
                          style: GoogleFonts.inter(
                            fontSize: 8,
                            color: Colors.black,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Text("QTY",
                          style: GoogleFonts.inter(
                            fontSize: 8,
                            color: Colors.black,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Text("Tax%",
                          style: GoogleFonts.inter(
                            fontSize: 8,
                            color: Colors.black,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      Text("Total",
                        style: GoogleFonts.inter(
                          fontSize: 8,
                          color: Colors.black,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                    ],
                  ),
                  Divider(color: grey9B9B.withOpacity(0.5),),
                  Row(
                    children: [
                      Expanded(
                        child: Text("1.5 Ltr Bottle",
                          style: GoogleFonts.inter(
                            fontSize: 7,
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      SizedBox(width: 20,),
                      Expanded(
                        child: Text("173286",
                          style: GoogleFonts.inter(
                            fontSize: 7,
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Text("AED 10",
                          style: GoogleFonts.inter(
                            fontSize: 7,
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Text("2",
                          style: GoogleFonts.inter(
                            fontSize: 7,
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Text("0.00",
                          style: GoogleFonts.inter(
                            fontSize: 7,
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Text("AED20.00",
                          style: GoogleFonts.inter(
                            fontSize: 7,
                            color: Colors.black,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),

                    ],
                  ),

                ],
              ),
            )

          ],
        ),
      ),
    );
  }
}
