import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';

import '../../../Constants/fontWeights.dart';
import '../../../Providers/MainProvider.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';

class FinanceRoutes extends StatelessWidget {
   FinanceRoutes({super.key});

  ScrollController verticalScrollCT= ScrollController();


  @override
  Widget build(BuildContext context) {
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteFFFF,
      appBar: AppBar(),
      body: Column(
        children: [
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
                                  padding: EdgeInsets.only(left: 8),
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
                                        width: width / 6,
                                        child: Text(
                                          "Routs",
                                          style: GoogleFonts.poppins(
                                            color:Colors.black,
                                            fontWeight: FontWeight.w500,
                                            fontSize: width/ 120,
                                          ),
                                        ),
                                      ),
                                      SizedBox(
                                        width: width / 6,
                                        child: Text(
                                          "Salesman",
                                          style: GoogleFonts.poppins(
                                            color:Colors.black,
                                            fontWeight: FontWeight.w500,
                                            fontSize: width/ 120,
                                          ),
                                        ),
                                      ),
                                      SizedBox(
                                        width: width / 7,
                                        child: Text(
                                          "Received Amount",
                                          style: GoogleFonts.poppins(
                                            color: Colors.black,
                                            fontWeight: FontWeight.w500,
                                            fontSize: width/ 120,
                                          ),
                                        ),),
                                      SizedBox(
                                        width: width / 6,
                                        child:  Text("Credit Amount",
                                            style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: width/ 120,
                                            ),
                                            ),
                                      ),
                                      SizedBox(
                                        width: width / 10,
                                        child: Text("Received by",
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
                                            0: FixedColumnWidth(width / 6),
                                            1: FixedColumnWidth(width / 6),
                                            2: FixedColumnWidth(width / 6),
                                            3: FixedColumnWidth(width / 8),
                                            4: FixedColumnWidth(width / 7),
                                          },
                                          children:List.generate(10, (index) {
                                            Color colorRow = Colors.white;
                                            return TableRow(
                                              decoration: BoxDecoration(
                                                color: colorRow,
                                              ),
                                              children: [
                                                TableCell(
                                                  child: Container(
                                                    alignment: Alignment.center,
                                                    height: height / 20,
                                                    child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                        Row(
                                                          children: [
                                                            Padding(
                                                              padding: const EdgeInsets.only(left: 5,right: 5),
                                                              child: Image.asset("assets/images/timeline.png",scale: 5,),
                                                            ),
                                                            Text(
                                                              "Rout 105",
                                                              style: GoogleFonts.poppins(
                                                                color: Colors.black,
                                                                fontWeight: FontWeight.w500,
                                                                fontSize: width/100,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                        Padding(
                                                          padding: const EdgeInsets.only(left: 5),
                                                          child: Text(
                                                            index==0?"Driver : Sainul Abid":"Region",
                                                            style: GoogleFonts.poppins(
                                                              color: Colors.black,
                                                              fontWeight: FontWeight.w400,
                                                              fontSize: width/ 135,
                                                            ),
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
                                                        color: Colors.black,
                                                        fontWeight: FontWeight.w400,
                                                        fontSize:  width/ 135,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                TableCell(
                                                  child: Container(
                                                    // color: Colors.red,
                                                    alignment: Alignment.centerLeft,
                                                    height:height / 15,
                                                    child: Padding(
                                                      padding:  EdgeInsets.only(left: width/30),
                                                      child: RichText(
                                                        text: TextSpan(
                                                          children: [
                                                            TextSpan(
                                                              text: '170',
                                                              style: TextStyle(
                                                                fontSize: width/60,
                                                                fontWeight: wt600,
                                                                color: black0000,
                                                              ),
                                                            ),
                                                            TextSpan(
                                                              text: ' AED',
                                                              style: TextStyle(
                                                                fontSize: width/120,
                                                                fontWeight: wt600,
                                                                color: grey5454,
                                                              ),
                                                            ),

                                                          ],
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
                                                    child: RichText(
                                                      text: TextSpan(
                                                        children: [
                                                          TextSpan(
                                                            text: '170',
                                                            style: TextStyle(
                                                              fontSize: width/60,
                                                              fontWeight: wt600,
                                                              color: black0000,
                                                            ),
                                                          ),
                                                          TextSpan(
                                                            text: ' AED',
                                                            style: TextStyle(
                                                              fontSize: width/120,
                                                              fontWeight: wt600,
                                                              color: grey5454,
                                                            ),
                                                          ),

                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                TableCell(
                                                  child: Container(
                                                    // color: Colors.red,
                                                    alignment: Alignment.center,
                                                    height:height / 15,
                                                    child: Text(
                                                      "Muhammed Naushad",
                                                      style: GoogleFonts.poppins(
                                                        color:Colors.black,
                                                        fontWeight: FontWeight.w500,
                                                        fontSize:  width/ 135,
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
                  // Consumer<MainProvider>(
                  //     builder: (context,val,child) {
                  //       return Container(
                  //         height: height / 12,
                  //         padding: EdgeInsets.only(left: height / 97),
                  //         decoration: BoxDecoration(
                  //           color: Colors.white,
                  //         ),
                  //         child: Row(
                  //           mainAxisAlignment: MainAxisAlignment.center,
                  //           children: [
                  //             InkWell(
                  //               onTap: () {
                  //                 val.previousPage();
                  //               },
                  //               child: Icon(Icons.arrow_back_ios_rounded,size: 15,),
                  //             ),
                  //             SizedBox(width: 20),
                  //             Row(
                  //               children: [
                  //                 if (val.currentPage > 1)
                  //                   Padding(
                  //                     padding: const EdgeInsets.symmetric(horizontal: 4.0),
                  //                     child: Text(
                  //                       '1',
                  //                       style: TextStyle(
                  //                         fontWeight: 1 == val.currentPage ? FontWeight.bold : FontWeight.normal,
                  //                         color: 1 == val.currentPage ? Color(0xffEE2724) : Colors.black,
                  //                       ),
                  //                     ),
                  //                   ),
                  //                 if (val.currentPage > 2)
                  //                   Padding(
                  //                     padding: const EdgeInsets.symmetric(horizontal: 4.0),
                  //                     child: Text(
                  //                       '2',
                  //                       style: TextStyle(
                  //                         fontWeight: 2 == val.currentPage ? FontWeight.bold : FontWeight.normal,
                  //                         color: 2 == val.currentPage ? Color(0xffEE2724) : Colors.black,
                  //                       ),
                  //                     ),
                  //                   ),
                  //
                  //                 if (val.currentPage > 3 && val.totalPages > 5)
                  //                   Padding(
                  //                     padding: const EdgeInsets.symmetric(horizontal: 4.0),
                  //                     child: Text("..."),
                  //                   ),
                  //
                  //                 // This condition ensures we only show the previous pages relevant to the current page
                  //                 if (val.currentPage > 3)
                  //                   Padding(
                  //                     padding: const EdgeInsets.symmetric(horizontal: 4.0),
                  //                     child: Text(
                  //                       (val.currentPage - 2).toString(),
                  //                       style: TextStyle(
                  //                         fontWeight: (val.currentPage - 2) == val.currentPage ? FontWeight.bold : FontWeight.normal,
                  //                         color: (val.currentPage - 2) == val.currentPage ? Color(0xffEE2724) : Colors.black,
                  //                       ),
                  //                     ),
                  //                   ),
                  //                 if (val.currentPage > 2)
                  //                   Padding(
                  //                     padding: const EdgeInsets.symmetric(horizontal: 4.0),
                  //                     child: Text(
                  //                       (val.currentPage - 1).toString(),
                  //                       style: TextStyle(
                  //                         fontWeight: (val.currentPage - 1) == val.currentPage ? FontWeight.bold : FontWeight.normal,
                  //                         color: (val.currentPage - 1) == val.currentPage ? Color(0xffEE2724) : Colors.black,
                  //                       ),
                  //                     ),
                  //                   ),
                  //
                  //                 Padding(
                  //                   padding: const EdgeInsets.symmetric(horizontal: 4.0),
                  //                   child: Text(
                  //                     val.currentPage.toString(),
                  //                     style: TextStyle(
                  //                       fontWeight: FontWeight.bold,
                  //                       color: Color(0xffEE2724),
                  //                     ),
                  //                   ),
                  //                 ),
                  //
                  //                 // Make sure to check totalPages to prevent index out of bounds
                  //                 if (val.currentPage < val.totalPages)
                  //                   Padding(
                  //                     padding: const EdgeInsets.symmetric(horizontal: 4.0),
                  //                     child: Text(
                  //                       (val.currentPage + 1).toString(),
                  //                       style: TextStyle(
                  //                         fontWeight: (val.currentPage + 1) == val.currentPage ? FontWeight.bold : FontWeight.normal,
                  //                         color: (val.currentPage + 1) == val.currentPage ? Color(0xffEE2724) : Colors.black,
                  //                       ),
                  //                     ),
                  //                   ),
                  //
                  //                 if (val.currentPage < val.totalPages - 1)
                  //                   Padding(
                  //                     padding: const EdgeInsets.symmetric(horizontal: 4.0),
                  //                     child: Text(
                  //                       (val.currentPage + 2).toString(),
                  //                       style: TextStyle(
                  //                         fontWeight: (val.currentPage + 2) == val.currentPage ? FontWeight.bold : FontWeight.normal,
                  //                         color: (val.currentPage + 2) == val.currentPage ? Color(0xffEE2724) : Colors.black,
                  //                       ),
                  //                     ),
                  //                   ),
                  //
                  //                 if (val.currentPage < val.totalPages - 3)
                  //                   Padding(
                  //                     padding: const EdgeInsets.symmetric(horizontal: 4.0),
                  //                     child: Text("..."),
                  //                   ),
                  //                 if (val.totalPages > 5)
                  //                   Padding(
                  //                     padding: const EdgeInsets.symmetric(horizontal: 4.0),
                  //                     child: Text(
                  //                       val.totalPages.toString(),
                  //                       style: TextStyle(
                  //                         fontWeight: val.currentPage == val.totalPages ? FontWeight.bold : FontWeight.normal,
                  //                         color: val.currentPage == val.totalPages ? Color(0xffEE2724) : Colors.black,
                  //                       ),
                  //                     ),
                  //                   ),
                  //               ],
                  //             ),
                  //             SizedBox(width: 20),
                  //
                  //             InkWell(
                  //               onTap: () {
                  //                 val.nextPage();
                  //               },
                  //               child: Icon(Icons.arrow_forward_ios_outlined,size: 15,),
                  //             ),
                  //           ],
                  //         ),
                  //       );
                  //     }
                  // )
                ],
              ),
            ),
          ),

        ],
      ),
    );
  }
}
