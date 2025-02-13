import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';

import '../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../../Constants/fontWeights.dart';

class InvoiceSubscriber extends StatelessWidget {
  const InvoiceSubscriber({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteFFFF,

      body: SafeArea(
        child: Column(
          children: [
            AppBar(
              scrolledUnderElevation: 0,
              leading: IconButton(
                onPressed: () {
                  back(context);
                },
                icon: Icon(
                  Icons.arrow_back_ios,
                  size: 18,
                ),
              ),
              centerTitle: true,
              title: Text(
                'Invoice',
                style: GoogleFonts.poppins(
                  color: Colors.black,
                  fontWeight: wt500,
                  fontSize: width / 22.83,
                ),
              ),
              backgroundColor:Colors.grey.withOpacity(0.10),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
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
                                    Text("TRN: 10025478965412",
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
                                                fontSize: 7,
                                                color: Colors.black,
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ),
                                          ),
                                          Text(": ",
                                            style: GoogleFonts.inter(
                                              fontSize: 7,
                                              color: Colors.black,
                                              fontWeight: FontWeight.w400,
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
                                                fontSize: 7,
                                                color: Colors.black,
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ),
                                          ),
                                          Text(": ",
                                            style: GoogleFonts.inter(
                                              fontSize: 7,
                                              color: Colors.black,
                                              fontWeight: FontWeight.w400,
                                            ),
                                          ),
                                          Expanded(
                                            child: Text("Cash",
                                              style: GoogleFonts.inter(
                                                fontSize: 6.5,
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
                                                fontSize: 7,
                                                color: Colors.black,
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ),
                                          ),
                                          Text(": ",
                                            style: GoogleFonts.inter(
                                              fontSize: 7,
                                              color: Colors.black,
                                              fontWeight: FontWeight.w400,
                                            ),
                                          ),
                                          Expanded(
                                            child: Text("Dec 2,2024 at 10:00  AM",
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
                            Column(
                              children: [
                                Stack(
                                  children: [
                                    DataTable(
                                      columnSpacing: 25,
                                      horizontalMargin: 6,
                                      dataRowMinHeight: 4,
                                      dataRowMaxHeight: 20,
                                      headingRowColor: MaterialStateColor.resolveWith(
                                            (states) => whiteFFFF,
                                      ),
                                      dividerThickness: 0.01, // Keep this minimal for internal rows
                                      showBottomBorder: false,
                                      border: TableBorder.symmetric(
                                        inside: BorderSide(color: Colors.transparent),
                                        outside: BorderSide(color: Colors.transparent),
                                      ),
                                      columns: <DataColumn>[
                                        DataColumn(label:
                                        Text("DESCRIPTION",
                                          style: GoogleFonts.inter(
                                            fontSize: 8,
                                            color: Colors.black,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        ),
                                        DataColumn(label: Text("D.O.No",
                                          style: GoogleFonts.inter(
                                            fontSize: 8,
                                            color: Colors.black,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),),
                                        DataColumn(label: Text("Price",
                                          style: GoogleFonts.inter(
                                            fontSize: 8,
                                            color: Colors.black,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),),
                                        DataColumn(label: Text("QTY",
                                          style: GoogleFonts.inter(
                                            fontSize: 8,
                                            color: Colors.black,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        )),
                                        DataColumn(label: Text("Tax%",
                                          style: GoogleFonts.inter(
                                            fontSize: 8,
                                            color: Colors.black,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),),

                                        DataColumn(label: Text("Total",
                                          style: GoogleFonts.inter(
                                            fontSize: 8,
                                            color: Colors.black,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),),
                                      ],
                                      rows: List<DataRow>.generate(
                                        1,
                                            (rowIndex) => DataRow(
                                          cells: [
                                            DataCell(
                                              Text("1.5 Ltr Bottle",
                                                style: GoogleFonts.inter(
                                                  fontSize: 7,
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                            ),
                                            DataCell(
                                              Text("173286",
                                                style: GoogleFonts.inter(
                                                  fontSize: 7,
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),                            ),
                                            DataCell(
                                              Text("AED 10",
                                                style: GoogleFonts.inter(
                                                  fontSize: 7,
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),                            ),
                                            DataCell(
                                              Center(
                                                child: Text("2",
                                                  style: GoogleFonts.inter(
                                                    fontSize: 7,
                                                    color: Colors.black,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                              ),                            ),
                                            DataCell(
                                              Text("0.00",
                                                style: GoogleFonts.inter(
                                                  fontSize: 7,
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ), ),
                                            DataCell(
                                              Text("AED20.00",
                                                style: GoogleFonts.inter(
                                                  fontSize: 7,
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.w700,
                                                ),
                                              ),                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    Positioned.fill(
                                      child: Align(
                                        alignment: Alignment.topCenter,
                                        child: Container(
                                          margin: EdgeInsets.only(top: 50), // Adjust to match the height of your heading row
                                          height: 1,
                                          width: width,
                                          color: grey9B9B, // Customize the divider color
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            sizedBoxHT15,
                            Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    children: [
                                      SizedBox(height: 30,),
                                      Text("TWENTY SIX ONLY",
                                        style: GoogleFonts.inter(
                                          fontSize: 8,
                                          color: Colors.black,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Expanded(
                                  child: Column(
                                    children: [
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Text("Sub Amount",
                                              style: GoogleFonts.inter(
                                                fontSize: 9,
                                                color: Colors.black,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ),
                                          Text(":     ",
                                            style: GoogleFonts.inter(
                                              fontSize: 9,
                                              color: Colors.black,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          Expanded(
                                            child: Text("AED 20.00",
                                              style: GoogleFonts.inter(
                                                fontSize: 9,
                                                color: Colors.black,
                                                fontWeight: FontWeight.w800,
                                              ),
                                            ),
                                          ),


                                        ],
                                      ),
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Text("Total Before Tax",
                                              style: GoogleFonts.inter(
                                                fontSize: 8,
                                                color: Colors.black,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                          ),
                                          Text(":     ",
                                            style: GoogleFonts.inter(
                                              fontSize: 9,
                                              color: Colors.black,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          Expanded(
                                            child: Text("AED 20.00",
                                              style: GoogleFonts.inter(
                                                fontSize: 8,
                                                color: Colors.black,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                          ),


                                        ],
                                      ),
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Text("Total Tax Amount",
                                              style: GoogleFonts.inter(
                                                fontSize: 8,
                                                color: Colors.black,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                          ),
                                          Text(":     ",
                                            style: GoogleFonts.inter(
                                              fontSize: 9,
                                              color: Colors.black,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          Expanded(
                                            child: Text("AED 0.00",
                                              style: GoogleFonts.inter(
                                                fontSize: 8,
                                                color: Colors.black,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                          ),


                                        ],
                                      ),
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Text("Total Amount",
                                              style: GoogleFonts.inter(
                                                fontSize: 9,
                                                color: Colors.black,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ),
                                          Text(":     ",
                                            style: GoogleFonts.inter(
                                              fontSize: 9,
                                              color: Colors.black,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          Expanded(
                                            child: Text("AED 20.00",
                                              style: GoogleFonts.inter(
                                                fontSize: 9,
                                                color: Colors.black,
                                                fontWeight: FontWeight.w800,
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
                            SizedBox(height: 40,),
                            Container(
                              width: width,
                              padding: EdgeInsets.symmetric(horizontal: 10,vertical: 6),
                              decoration: BoxDecoration(
                                  color: Colors.white, // Background color of the container
                                  border: Border.all(color: grey9B9B.withOpacity(0.3))
                              ),
                              child:  Column(crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Please make your payments in favor of \nRIVIERE MINARAL WTR DSLN & FLNG FCT LLC",
                                    style: GoogleFonts.inter(
                                      fontSize: 6,
                                      color: Colors.black,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),





                                ],
                              ),
                            ),
                            sizedBoxHT15,
                            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text("Area Salesman Mob No : 055 8745216 ",
                                  style: GoogleFonts.inter(
                                    fontSize: 6,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Column(crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text("Service Day : Monday ",
                                      style: GoogleFonts.inter(
                                        fontSize: 6,
                                        color: Colors.black,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    Text("Thank You!",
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
                            sizedBoxHT15,
                            Divider(color: grey9B9B.withOpacity(0.5),),
                            Text("Note : if no comments received from customer within 15 days , the invoice is seemed to be accepted and the amount due as per the credit terms,",
                              style: GoogleFonts.inter(
                                fontSize: 6,
                                color: grey5454,
                                fontWeight: FontWeight.w400,
                              ),
                            ),




                          ],
                        ),
                      ),
                      sizedBoxHT25,
                      Row(mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          SizedBox(),
                          Container(
                            padding: EdgeInsets.symmetric(vertical: 12),
                            width: width /3,
                            decoration: BoxDecoration(
                                color: Colors.white, // Background color of the container
                                boxShadow: [
                                  BoxShadow(
                                    color:
                                    const Color(0x1A000000), // Equivalent to #0000000F
                                    offset:
                                    Offset(0, 0), // No horizontal or vertical offset
                                    blurRadius: 10, // Creates a 10px blur
                                    spreadRadius:
                                    0.2, // Spreads the shadow outward by 0.2px
                                  ),
                                ], // Background color of the container
                                borderRadius: BorderRadius.circular(50)),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.file_download_outlined,color: blue2C3F,),
                                sizedBoxWT10,
                                Text_Widget(
                                  text: "Cancel",
                                  fontSize: 14,
                                  fontweight: FontWeight.w500,
                                  color: blue2C3F,
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: EdgeInsets.symmetric(vertical: 12),
                            width: width /3,
                            decoration: BoxDecoration(
                                color: Colors.white, // Background color of the container
                                boxShadow: [
                                  BoxShadow(
                                    color:
                                    const Color(0x1A000000), // Equivalent to #0000000F
                                    offset:
                                    Offset(0, 0), // No horizontal or vertical offset
                                    blurRadius: 10, // Creates a 10px blur
                                    spreadRadius:
                                    0.2, // Spreads the shadow outward by 0.2px
                                  ),
                                ], // Background color of the container
                                borderRadius: BorderRadius.circular(50)),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.share,color: blue2C3F,),
                                sizedBoxWT10,
                                Text_Widget(
                                  text: "Share",
                                  fontSize: 14,
                                  fontweight: FontWeight.w500,
                                  color: blue2C3F,
                                ),
                              ],
                            ),
                          ),
                          SizedBox()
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
      bottomNavigationBar: Row(mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            margin: EdgeInsets.only(bottom: 5),
            width: 50,
            height: 50,
            decoration: BoxDecoration(
                color: blue2C3F,
                shape: BoxShape.circle
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset("assets/images/home-04.png",scale: 4,)
              ],
            ),
          ),
        ],
      ),
    );
  }
}
