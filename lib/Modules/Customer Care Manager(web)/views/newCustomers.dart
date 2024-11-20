
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';

// class NewCustomers extends StatelessWidget {
//   const NewCustomers({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//     return Scaffold(
//       appBar: AppBar(
//         automaticallyImplyLeading: true,
//         flexibleSpace: Container(
//           decoration: BoxDecoration(
//             color: whiteFFFF,
//             borderRadius: BorderRadius.circular(30)
//           ),
//           child: const Text(
//             "Welcome New Customer",
//             style: TextStyle(
//               color: Colors.white,
//               fontWeight: FontWeight.bold,
//               fontSize: 20,
//             ),
//           ),
//         ),
//       ),
//       body: SingleChildScrollView(
//         child: Padding(
//           padding:  EdgeInsets.symmetric(horizontal: width/100.8, vertical: height/98.2),
//           child: Column(
//             children: [
//               SizedBox(
//                 height: height/49.1,
//               ),
//               Padding(
//                 padding:  EdgeInsets.all(width/75.6),
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Column(
//                           // crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               'Total Overdue Amount',
//                               style: GoogleFonts.poppins(
//                                   color: Colors.red,
//                                   fontSize: width/70,
//                                   fontWeight: FontWeight.w400),
//                             ),
//                             Text(
//                               '₹2,00,000',
//                               style: GoogleFonts.poppins(
//                                   color: Colors.blue,
//                                   fontSize: width/30,
//                                   fontWeight: FontWeight.w600),
//                             ),
//                           ],
//                         ),
//
//                         SizedBox(
//                           width: width/10,
//                         ),
//
//                         SizedBox(
//                           width: width/70,
//                         ),
//                         Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(textAlign: TextAlign.center,
//                               'Total Number of overdue\n Subscribers',
//                               style: GoogleFonts.poppins(
//                                   color: Colors.green,
//                                   fontSize: width/90,
//                                   fontWeight: FontWeight.w400),
//                             ),
//                             Row(
//                               children: [
//                                 Image(
//                                   image: AssetImage(
//                                     'assets/group.png',),
//                                   height: height/20,
//                                 ),
//                                 SizedBox(width: width/90,),
//                                 Text(
//                                   '120',
//                                   style: GoogleFonts.poppins(
//                                       color: yellowB500,
//                                       fontSize: width/40,
//                                       fontWeight: FontWeight.w600),
//                                 ),
//                               ],
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                     SizedBox(
//                       height:25,
//                     ),
//                     // Container(
//                     //   decoration: BoxDecoration(
//                     //     color: clwhite,
//                     //     boxShadow: [
//                     //       BoxShadow(
//                     //         color: clE2ECF980
//                     //       )
//                     //     ]
//                     //   ),
//                     //   child:
//                     //
//                     // ),
//                     // SizedBox(
//                     //   height: 10,
//                     // ),
//                   ],
//                 ),
//               ),
//               SizedBox(
//                 height: height/65.46,
//               ),
//               Container(
//                 padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(15),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.black12, // Hex color with transparency
//                       offset: Offset(0, 9.46), // Horizontal and vertical offset
//                       blurRadius: 56.77, // Blur radius
//                     ),
//                   ],
//                 ),
//                 child: SingleChildScrollView(
//                   scrollDirection: Axis.vertical,
//                   child: Column(
//                     children: [
//                       Row(
//                         // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                         children: [
//                           Text("Showing 01 - 20 of 110",style: GoogleFonts.inter(
//                               color: Colors.blueAccent,
//                               fontWeight: FontWeight.w500,
//                               fontSize: width / 157.089),
//                           ),
//                           // SizedBox(width: width/1.88,),
//                           Spacer(),
//                           Container(
//                             decoration: BoxDecoration(
//                               borderRadius: BorderRadius.circular(6),
//                               color: whiteFFFF,
//                               boxShadow: [
//                                 BoxShadow(
//                                   color: black1111.withOpacity(0.10),
//                                   spreadRadius: 0,
//                                   blurRadius: 5,
//                                   offset: const Offset(0, 0),
//                                 ),
//                               ],
//                             ),
//                             child: ElevatedButton(
//                               style: ElevatedButton.styleFrom(
//                                 // foregroundColor: clFFFFFF,
//                                 disabledBackgroundColor: whiteFFFF,
//                                 // foregroundColor: clHover,
//                                 backgroundColor: whiteFFFF,
//                                 padding: EdgeInsets.zero,
//                                 minimumSize: Size.zero,
//                                 fixedSize: Size(
//                                   width / 12,
//                                   height / 18,
//                                 ),
//                                 elevation: 0.0,
//                                 shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(6),
//                                 ),
//                                 shadowColor: black1111.withOpacity(0.10),
//                               ),
//                               onPressed: () {
//                                 // value.selectFromDate(context);
//                               },
//                               child: Row(
//                                 crossAxisAlignment: CrossAxisAlignment.center,
//                                 mainAxisAlignment: MainAxisAlignment.start,
//                                 children: [
//                                   SizedBox(width: width / 172.8),
//                                   Icon(
//                                     Icons.calendar_month_outlined,
//                                     color: black0000,
//                                     size: width / 70,
//                                   ),
//                                   SizedBox(
//                                     width: width / 142.5154,
//                                   ),
//                                   Column(
//                                     mainAxisAlignment: MainAxisAlignment.center,
//                                     crossAxisAlignment: CrossAxisAlignment.start,
//                                     children: [
//                                       Text(
//                                         "From",
//                                         style: GoogleFonts.inter(
//                                           color: Colors.pink,
//                                           fontWeight: FontWeight.w500,
//                                           fontSize: width / 157.089,
//                                         ),
//                                       ),
//                                       Text(
//                                         "dd/MM/yyyy",
//                                         style: GoogleFonts.inter(
//                                           color: Colors.black,
//                                           fontWeight: FontWeight.w500,
//                                           fontSize: width / 130,
//                                         ),
//                                       ),
//                                     ],
//                                   )
//                                   //     :
//                                   // Text(
//                                   //                                     "From Date",
//                                   //                                     style: GoogleFonts.inter(
//                                   //                                       color: cl808080,
//                                   //                                       fontWeight:
//                                   //                                       FontWeight.w500,
//                                   //                                       fontSize:width /120,
//                                   //                                     ),
//                                   //                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                           SizedBox(width: 10,),
//                           Container(
//                             decoration: BoxDecoration(
//                               borderRadius: BorderRadius.circular(6),
//                               color: whiteFFFF,
//                               boxShadow: [
//                                 BoxShadow(
//                                   color: black0000.withOpacity(0.10),
//                                   spreadRadius: 0,
//                                   blurRadius: 5,
//                                   offset: const Offset(0, 0),
//                                 ),
//                               ],
//                             ),
//                             child: ElevatedButton(
//                               style: ElevatedButton.styleFrom(
//                                 // foregroundColor: clFFFFFF,
//                                 disabledBackgroundColor: Colors.blueAccent,
//                                 // foregroundColor: clHover,
//                                 backgroundColor: whiteFFFF,
//                                 padding: EdgeInsets.zero,
//                                 minimumSize: Size.zero,
//                                 fixedSize: Size(
//                                   width / 12,
//                                   height / 18,
//                                 ),
//                                 elevation: 0.0,
//                                 shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(6),
//                                 ),
//                                 shadowColor: Colors.blueGrey.withOpacity(0.10),
//                               ),
//                               onPressed: () {
//                                 // value.selectToDate(context);
//                               },
//                               child: Row(
//                                 crossAxisAlignment: CrossAxisAlignment.center,
//                                 mainAxisAlignment: MainAxisAlignment.start,
//                                 children: [
//                                   SizedBox(width: width / 172.8),
//                                   Icon(Icons.calendar_month_outlined,
//                                       color: Colors.black, size: width / 70),
//                                   SizedBox(
//                                     width: width / 142.5154,
//                                   ),
//
//                                   Column(
//                                     mainAxisAlignment: MainAxisAlignment.center,
//                                     crossAxisAlignment: CrossAxisAlignment.start,
//                                     children: [
//                                       Text(
//                                         "To",
//                                         style: GoogleFonts.inter(
//                                           color: Colors.white,
//                                           fontWeight: FontWeight.w500,
//                                           fontSize: width / 157.089,
//                                         ),
//                                       ),
//                                       Text(
//                                         "dd/MM/yyyy",
//                                         style: GoogleFonts.inter(
//                                           color: Colors.black,
//                                           fontWeight: FontWeight.w500,
//                                           fontSize: width / 130,
//                                         ),
//                                       ),
//                                     ],
//                                   )
//                                   // : Text(
//                                   //                                 "To Date",
//                                   //                                 style: GoogleFonts.inter(
//                                   //                                   color: cl808080,
//                                   //                                   fontWeight:
//                                   //                                   FontWeight.w500,
//                                   //                                   fontSize:width /120,
//                                   //                                 ),
//                                   //                               ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                           SizedBox(width: 10,),
//
//                           Container(
//                             height: height / 20,
//                             width: width / 6,
//                             decoration: BoxDecoration(
//                               borderRadius: BorderRadius.circular(6),
//                               color: whiteFFFF,
//                               boxShadow: [
//                                 BoxShadow(
//                                   color: Colors.black12.withOpacity(0.10),
//                                   spreadRadius: 0,
//                                   blurRadius: 5,
//                                   offset: Offset(0, 0),
//                                 ),
//                               ],
//                             ),
//                             child: TextField(
//                               decoration: InputDecoration(
//                                   border: InputBorder.none,
//                                   prefixIcon: Icon(
//                                     Icons.search,
//                                     color: Colors.orange,
//                                     size: width / 50,
//                                   ),
//                                   labelText: "Search",
//                                   labelStyle: GoogleFonts.poppins(
//                                     color: Colors.brown,
//                                     fontSize: width / 130,
//                                     fontWeight: FontWeight.w500,
//                                   )),
//                             ),
//                           ),
//                         ],
//                       ),
//                       SizedBox(height: 20,),
//                       Table(
//                         // border: TableBorder(
//                         //   horizontalInside: BorderSide(
//                         //     color: cl808080,
//                         //     width: 0.2,
//                         //   ),
//                         //   verticalInside: BorderSide(
//                         //     color: cl808080,
//                         //     width: 0.2,
//                         //   ),
//                         // ),
//                         columnWidths: const {
//                           0: FlexColumnWidth(1),
//                           1: FlexColumnWidth(4),
//                           2: FlexColumnWidth(4),
//                           3: FlexColumnWidth(3),
//                           4: FlexColumnWidth(3),
//                           5: FlexColumnWidth(3),
//                           6: FlexColumnWidth(3),
//
//                           // 8: FlexColumnWidth(4),
//
//                         },
//                         children: [
//                           TableRow(
//                             decoration: BoxDecoration(color: Color(0xFFF1F1F1)),
//                             children: [
//                               _buildHeaderCell("SL", height),
//
//
//                               _buildHeaderCellWithDivider("Name", height),
//                               _buildHeaderCellWithDivider("Phone Number", height),
//                               _buildHeaderCellWithDivider("Plan", height),
//                               _buildHeaderCellWithDivider("Pending Months", height),
//
//
//                               _buildHeaderCellWithDivider("Due Amount", height),
//                               _buildHeaderCellWithDivider(" Plan Amount", height),
//
//                             ],
//                           ),
//                           ...List.generate(
//                               7, (index) => _buildDataRow(index, height, width)),
//                         ],
//                       ),
//                       SizedBox(height: 20,),
//                       // Consumer<MainProvider>(
//                       //     builder: (context,val,child) {
//                       //       return Row(
//                       //         mainAxisAlignment: MainAxisAlignment.end,
//                       //         children: [
//                       //           InkWell(
//                       //             onTap: () {
//                       //               val.previousPage();
//                       //             },
//                       //             child: Icon(Icons.arrow_back_ios_rounded,size: 15,),
//                       //           ),
//                       //           SizedBox(width: 20),
//                       //
//                       //           Row(
//                       //             children: [
//                       //               if (val.currentPage > 1)
//                       //                 Padding(
//                       //                   padding: const EdgeInsets.symmetric(horizontal: 4.0),
//                       //                   child: Text(
//                       //                     '1',
//                       //                     style: TextStyle(
//                       //                       fontWeight: 1 == val.currentPage ? FontWeight.bold : FontWeight.normal,
//                       //                       color: 1 == val.currentPage ? Color(0xffEE2724) : Colors.black,
//                       //                     ),
//                       //                   ),
//                       //                 ),
//                       //
//                       //               if (val.currentPage > 2)
//                       //                 Padding(
//                       //                   padding: const EdgeInsets.symmetric(horizontal: 4.0),
//                       //                   child: Text(
//                       //                     '2',
//                       //                     style: TextStyle(
//                       //                       fontWeight: 2 == val.currentPage ? FontWeight.bold : FontWeight.normal,
//                       //                       color: 2 == val.currentPage ? Color(0xffEE2724) : Colors.black,
//                       //                     ),
//                       //                   ),
//                       //                 ),
//                       //
//                       //               if (val.currentPage > 3 && val.totalPages > 5)
//                       //                 Padding(
//                       //                   padding: const EdgeInsets.symmetric(horizontal: 4.0),
//                       //                   child: Text("..."),
//                       //                 ),
//                       //
//                       //               // This condition ensures we only show the previous pages relevant to the current page
//                       //               if (val.currentPage > 3)
//                       //                 Padding(
//                       //                   padding: const EdgeInsets.symmetric(horizontal: 4.0),
//                       //                   child: Text(
//                       //                     (val.currentPage - 2).toString(),
//                       //                     style: TextStyle(
//                       //                       fontWeight: (val.currentPage - 2) == val.currentPage ? FontWeight.bold : FontWeight.normal,
//                       //                       color: (val.currentPage - 2) == val.currentPage ? Color(0xffEE2724) : Colors.black,
//                       //                     ),
//                       //                   ),
//                       //                 ),
//                       //
//                       //               if (val.currentPage > 2)
//                       //                 Padding(
//                       //                   padding: const EdgeInsets.symmetric(horizontal: 4.0),
//                       //                   child: Text(
//                       //                     (val.currentPage - 1).toString(),
//                       //                     style: TextStyle(
//                       //                       fontWeight: (val.currentPage - 1) == val.currentPage ? FontWeight.bold : FontWeight.normal,
//                       //                       color: (val.currentPage - 1) == val.currentPage ? Color(0xffEE2724) : Colors.black,
//                       //                     ),
//                       //                   ),
//                       //                 ),
//                       //
//                       //               Padding(
//                       //                 padding: const EdgeInsets.symmetric(horizontal: 4.0),
//                       //                 child: Text(
//                       //                   val.currentPage.toString(),
//                       //                   style: TextStyle(
//                       //                     fontWeight: FontWeight.bold,
//                       //                     color: Color(0xffEE2724),
//                       //                   ),
//                       //                 ),
//                       //               ),
//                       //
//                       //               // Make sure to check totalPages to prevent index out of bounds
//                       //               if (val.currentPage < val.totalPages)
//                       //                 Padding(
//                       //                   padding: const EdgeInsets.symmetric(horizontal: 4.0),
//                       //                   child: Text(
//                       //                     (val.currentPage + 1).toString(),
//                       //                     style: TextStyle(
//                       //                       fontWeight: (val.currentPage + 1) == val.currentPage ? FontWeight.bold : FontWeight.normal,
//                       //                       color: (val.currentPage + 1) == val.currentPage ? Color(0xffEE2724) : Colors.black,
//                       //                     ),
//                       //                   ),
//                       //                 ),
//                       //
//                       //               if (val.currentPage < val.totalPages - 1)
//                       //                 Padding(
//                       //                   padding: const EdgeInsets.symmetric(horizontal: 4.0),
//                       //                   child: Text(
//                       //                     (val.currentPage + 2).toString(),
//                       //                     style: TextStyle(
//                       //                       fontWeight: (val.currentPage + 2) == val.currentPage ? FontWeight.bold : FontWeight.normal,
//                       //                       color: (val.currentPage + 2) == val.currentPage ? Color(0xffEE2724) : Colors.black,
//                       //                     ),
//                       //                   ),
//                       //                 ),
//                       //
//                       //               if (val.currentPage < val.totalPages - 3)
//                       //                 Padding(
//                       //                   padding: const EdgeInsets.symmetric(horizontal: 4.0),
//                       //                   child: Text("..."),
//                       //                 ),
//                       //
//                       //               if (val.totalPages > 5)
//                       //                 Padding(
//                       //                   padding: const EdgeInsets.symmetric(horizontal: 4.0),
//                       //                   child: Text(
//                       //                     val.totalPages.toString(),
//                       //                     style: TextStyle(
//                       //                       fontWeight: val.currentPage == val.totalPages ? FontWeight.bold : FontWeight.normal,
//                       //                       color: val.currentPage == val.totalPages ? Color(0xffEE2724) : Colors.black,
//                       //                     ),
//                       //                   ),
//                       //                 ),
//                       //             ],
//                       //           ),
//                       //
//                       //
//                       //           SizedBox(width: 20),
//                       //
//                       //           InkWell(
//                       //             onTap: () {
//                       //               val.nextPage();
//                       //             },
//                       //             child: Icon(Icons.arrow_forward_ios_outlined,size: 15,),
//                       //           ),
//                       //         ],
//                       //       );
//                       //
//                       //     }
//                       // ),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildHeaderCell(String text, double height) {
//     return TableCell(
//       child: Container(
//         alignment: Alignment.center,
//         height: height / 16,
//         child: Text(
//           text,
//           style: GoogleFonts.poppins(
//             color: red70000,
//             fontWeight: FontWeight.w600,
//             fontSize: height / 60,
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildHeaderCellWithDivider(String text, double height) {
//     return TableCell(
//       child: Row(
//         children: [
//           Expanded(
//             child: Container(
//               alignment: Alignment.center,
//               height: height / 16,
//               child: Text(
//                 text,
//                 style: GoogleFonts.poppins(
//                   color: redD0CA,
//                   fontWeight: FontWeight.w600,
//                   fontSize: height / 60,
//                 ),
//               ),
//             ),
//           ),
//           // VerticalDivider(
//           //   color: Colors.red,
//           //   thickness: 1,
//           //   width: 1,
//           // ),
//         ],
//       ),
//     );
//   }
//
//
//   TableRow _buildDataRow(int index, double height, double width) {
//
//     return TableRow(
//       decoration: const BoxDecoration(color: Colors.white),
//       children: [
//         _buildDataCell("${index + 1}", height, width, black1111),
//
//
//         _buildDataCell("Jane Cooper", height, width, Colors.black),
//         _buildDataCell("(225) 555-0118", height, width, Colors.black),
//         _buildDataCell("Plan ABCD", height, width, Colors.black),
//         _buildDataCell("2", height, width, Colors.black),
//         _buildDataCell("₹ 98,000.00", height, width, Colors.black26),
//
//         // _buildDataCell("12/12", height, width, cl2B2129),
//         _buildDataCell("₹ 985,000.00", height, width,Colors.black38),
//
//       ],
//     );
//   }
//
//   Widget _buildDataCell(String text, double height, double width, Color color) {
//     return TableCell(
//       child: Container(
//         alignment: Alignment.center,
//         height: height / 16,
//         child: Text(
//           text,
//           style: GoogleFonts.poppins(
//             fontSize: height / 60,
//             fontWeight: FontWeight.w500,
//             color: color,
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildDataCelll(String text, double height, double width) {
//     return Container(
//       alignment: Alignment.center,
//       height: height / 16,
//       child: Container(
//         height: height / 25,
//         width: width / 22,
//         decoration: BoxDecoration(
//             borderRadius: BorderRadius.circular(4),
//             color: Colors.white,
//             border: Border.all(color: Colors.lightGreen)),
//         child: Center(
//           child: Text(
//             text,
//             style: GoogleFonts.poppins(
//                 fontSize: height / 60,
//                 fontWeight: FontWeight.w500,
//                 color: violet2E9E),
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../Widgets/calendarBox_Widget.dart';
import '../widgets/widget_for_customer_care_manager.dart';

class NewCustomers extends StatelessWidget {
  final selectedRegionNotifier = ValueNotifier<String?>(null);
  final selectedRouteNotifier = ValueNotifier<String?>(null);
  final selectedStatusNotifier = ValueNotifier<String?>(null);
  NewCustomers({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: whiteF4F4,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            sizedBoxHT10,
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
              decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(30)
              ),
              child: const Padding(
                padding: EdgeInsets.only(left: 15),
                child: Row(
                  children: [
                    Icon(Icons.arrow_back_ios_new, color:grey4F4F,size: 15,),
                    SizedBox(width: 10),
                    Text_Widget(text: "New Customers", fontSize: 14,fontweight: FontWeight.w600,color: black1111,)
                  ],
                ),
              ),
            ),
            sizedBoxHT20,
            Row(
              children: [
                searchBarForWeb("Search Customer Name , Id",450,44),
                buildDateField('Enquiry Date',true,155,41),
                buildDateField('Follow Up Date',false,155,41),
                // Add Dropdowns and Buttons
                // ..._buildFiltersAndButtons(),
                buildDropdownField(
                  'Select Region',
                  ['Region 1', 'Region 2', 'Region 3'],
                  selectedRegionNotifier,
                      (value) {
                  },
                  155,41
                ),
                buildDropdownField(
                  'Select Route',
                  ['Route 1', 'Route 2', 'Route 3'],
                  selectedRouteNotifier,
                      (value) {
                    // Perform actions when value is changed (if necessary)
                    print("Selected route: $value");
                  },
                  155,41
                ),
                buildDropdownField(
                  'Status',
                  ['Status 1', 'Status 2', 'Status 3'],
                  selectedStatusNotifier,
                      (value) {
                    // Perform actions when value is changed (if necessary)
                    print("Selected status: $value");
                  },
                  155,41
                ),
              ],
            ),
            SizedBox(height: 20),

            // Summary Cards
            Row(
              children: [
                _buildSummaryCard("Total Inquiries", "200", Colors.blue.shade50),
                SizedBox(width: 10),
                _buildSummaryCard("Active", "150", Colors.green.shade100),
                SizedBox(width: 10),
                _buildSummaryCard("Pending", "40", Colors.orange.shade100),
                SizedBox(width: 10),
                _buildSummaryCard("Not Active", "10", Colors.red.shade100),
              ],
            ),
            SizedBox(height: 20),

            // Data Table
            Expanded(
              child: PaginatedDataTable(
                header: Text("Customer List", style: TextStyle(fontWeight: FontWeight.bold)),
                columns: _buildTableColumns(),
                source: _CustomerDataSource(),
                rowsPerPage: 5,
                columnSpacing: 16.0,
                horizontalMargin: 16.0,
                showCheckboxColumn: false,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // List<Widget> _buildFiltersAndButtons() {
  //   return [
  //     DropdownButton<String>(
  //       hint: Text("Select Region"),
  //       items: [
  //         DropdownMenuItem(value: "Region 1", child: Text("Region 1")),
  //         DropdownMenuItem(value: "Region 2", child: Text("Region 2")),
  //       ],
  //       onChanged: (value) {},
  //     ),
  //     SizedBox(width: 10),
  //     ElevatedButton.icon(
  //       icon: Icon(Icons.search),
  //       label: Text("Search"),
  //       onPressed: () {},
  //     ),
  //     SizedBox(width: 10),
  //     ElevatedButton.icon(
  //       icon: Icon(Icons.refresh),
  //       label: Text("Reset"),
  //       onPressed: () {},
  //     ),
  //   ];
  // }

  Widget _buildSummaryCard(String title, String number, Color color) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: TextStyle(fontSize: 16)),
            SizedBox(height: 5),
            Text(
              number,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  List<DataColumn> _buildTableColumns() {
    return [
      DataColumn(label: Text("SL.No")),
      DataColumn(label: Text("Region")),
      DataColumn(label: Text("Route")),
      DataColumn(label: Text("Agent Name")),
      DataColumn(label: Text("Customer Name")),
      DataColumn(label: Text("Customer ID")),
      DataColumn(label: Text("Mobile Number")),
    ];
  }
}

class _CustomerDataSource extends DataTableSource {
  final List<Map<String, String>> _data = List.generate(
    50,
        (index) => {
      "SL.No": "${index + 1}",
      "Region": ["Dubai", "Abu Dhabi", "Ajman", "Sharjah"][index % 4],
      "Route": "10${index % 9 + 1}",
      "Agent Name": ["Farhan", "Rahman", "Marwan", "Shajahan"][index % 4],
      "Customer Name": "Customer ${index + 1}",
      "Customer ID": "102${index + 5}",
      "Mobile Number": "+971-2-876543${index % 10}"
    },
  );

  @override
  DataRow? getRow(int index) {
    if (index >= _data.length) return null;
    final row = _data[index];
    return DataRow(cells: [
      DataCell(Text(row["SL.No"]!)),
      DataCell(Text(row["Region"]!)),
      DataCell(Text(row["Route"]!)),
      DataCell(Text(row["Agent Name"]!)),
      DataCell(Text(row["Customer Name"]!)),
      DataCell(Text(row["Customer ID"]!)),
      DataCell(Text(row["Mobile Number"]!)),
    ]);
  }

  @override
  bool get isRowCountApproximate => false;

  @override
  int get rowCount => _data.length;

  @override
  int get selectedRowCount => 0;
}

