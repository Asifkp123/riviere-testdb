import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/Controllers/home_screen_controller.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/widgets/customDropDouwnButton.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../Controllers/CustomerCareWebMainProvider.dart';
import '../../../modalClass/modals.dart';

// class ExtraServiceAgreementScreen extends StatelessWidget {
//   const ExtraServiceAgreementScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final homeProvider = Provider.of<HomeScreenProvider>(context);
//     double screenWidth = MediaQuery.of(context).size.width;
//     double screenHeight = MediaQuery.of(context).size.height;
//     double baseFontSize = (screenWidth / 1920) * 15;
//     double baseIconSize = (screenWidth / 1920) * 20;
//     double basePadding = (screenWidth / 1920) * 10;
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Row(
//           children: [
//             Expanded(
//               flex: 14,
//               child: Row(
//                 children: [
//                   Expanded(
//                     flex: 3,
//                     child: Container(
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(26.0),
//                         color: whiteFFFF,
//                         boxShadow: [
//                           BoxShadow(
//                             color: Colors.black.withOpacity(0.1),
//                             blurRadius: 10,
//                             spreadRadius: 2,
//                             offset: Offset(0, 1),
//                           ),
//                         ],
//                       ),
//                       child: TextField(
//                         decoration: InputDecoration(
//                           contentPadding: EdgeInsets.symmetric(
//                               horizontal: 27, vertical: 12),
//                           prefixIcon: const Icon(
//                             Icons.search,
//                             color: grey9B9B,
//                           ),
//                           hintText: 'Search Staff Name, Employee ID',
//                           hintStyle: TextStyle(
//                               color: grey9B9B,
//                               fontSize: 15,
//                               fontWeight: FontWeight.w400),
//                           focusedBorder: OutlineInputBorder(
//                             borderSide: BorderSide(color: grey9B9B),
//                             borderRadius: BorderRadius.circular(26.0),
//                           ),
//                           enabledBorder: OutlineInputBorder(
//                             borderSide: BorderSide(color: grey9B9B),
//                             borderRadius: BorderRadius.circular(26.0),
//                           ),
//                           border: OutlineInputBorder(
//                             borderSide: BorderSide(color: grey9B9B),
//                             borderRadius: BorderRadius.circular(26.0),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(width: 16.0),
//                   Expanded(
//                     flex: 6,
//                     child: SingleChildScrollView(
//                       scrollDirection: Axis.horizontal,
//                       child: Row(
//                         children: [
//                           InkWell(
//                             onTap: () {
//                               homeProvider.selectFromDate(context);
//                             },
//                             child: Container(
//                               width: 160,
//                               padding: const EdgeInsets.symmetric(vertical: 12),
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(30),
//                                 color: Colors
//                                     .white, // Replace with your actual color
//                                 border: Border.all(
//                                     color: Colors
//                                         .grey), // Replace with your actual color
//                               ),
//                               child: Row(
//                                 mainAxisAlignment: MainAxisAlignment.center,
//                                 children: [
//                                   Icon(
//                                     Icons.calendar_month,
//                                     color: grey5454,
//                                     size: 24,
//                                   ),
//                                   SizedBox(width: 5),
//                                   Text(
//                                     homeProvider.formattedSelectedFromDate,
//                                     style: TextStyle(
//                                       fontSize: 15,
//                                     ),
//                                     overflow: TextOverflow.ellipsis,
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                           SizedBox(width: 16.0),
//                           InkWell(
//                             onTap: () {
//                               homeProvider.selectToDate(context);
//                             },
//                             child: Container(
//                               width: 160,
//                               padding: const EdgeInsets.symmetric(vertical: 12),
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(30),
//                                 color: Colors
//                                     .white, // Replace with your actual color
//                                 border: Border.all(
//                                     color: Colors
//                                         .grey), // Replace with your actual color
//                               ),
//                               child: Row(
//                                 mainAxisAlignment: MainAxisAlignment.center,
//                                 children: [
//                                   Icon(
//                                     Icons.calendar_month,
//                                     color: grey5454,
//                                     size: 24,
//                                   ),
//                                   SizedBox(width: 5),
//                                   Text(
//                                     homeProvider.formattedSelectedToDate,
//                                     style: TextStyle(
//                                       fontSize: 15,
//                                     ),
//                                     overflow: TextOverflow.ellipsis,
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                           SizedBox(width: 16.0),
//                           InkWell(
//                             onTap: () {
//                               homeProvider.selectWeek(context);
//                             },
//                             child: Container(
//                               width: 160,
//                               padding: const EdgeInsets.symmetric(vertical: 12),
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(30),
//                                 color: whiteFFFF,
//                                 border: Border.all(color: grey9B9B),
//                               ),
//                               child: Row(
//                                 mainAxisAlignment: MainAxisAlignment.center,
//                                 children: [
//                                   Icon(
//                                     Icons.calendar_month,
//                                     color: grey5454,
//                                     size: 24,
//                                   ),
//                                   SizedBox(width: 5),
//                                   Text(
//                                     homeProvider.formattedSelectedWeek,
//                                     style: TextStyle(fontSize: 15),
//                                     overflow: TextOverflow.ellipsis,
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                           SizedBox(width: 16.0),
//                           // Expanded(flex: 3, child: SizedBox()),
//                           InkWell(
//                             onTap: () {
//                               homeProvider.selectMonth(context);
//                             },
//                             child: Container(
//                               width: 160,
//                               padding: const EdgeInsets.symmetric(vertical: 12),
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(30),
//                                 color: Colors
//                                     .white, // Replace with your actual color
//                                 border: Border.all(
//                                     color: Colors
//                                         .grey), // Replace with your actual color
//                               ),
//                               child: Row(
//                                 mainAxisAlignment: MainAxisAlignment.center,
//                                 children: [
//                                   Icon(
//                                     Icons.calendar_month,
//                                     color: grey5454,
//                                     size: 24,
//                                   ),
//                                   SizedBox(width: 5),
//                                   Text(
//                                     homeProvider.formattedSelectedMonth,
//                                     style: TextStyle(
//                                       fontSize: 15,
//                                     ),
//                                     overflow: TextOverflow.ellipsis,
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                           SizedBox(width: 16.0),
//                           SizedBox(
//                             width: 160,
//                             child: DropdownButtonExample(
//                               options: [
//                                 'Selected Region',
//                                 'All',
//                                 'Dubai',
//                                 'Sharjah',
//                                 'Al Ain',
//                                 'Ajman',
//                                 'Abu Dhabi'
//                               ],
//                               initialValue: 'Selected Region',
//                             ),
//                           ),
//                           SizedBox(width: 16.0),
//                           SizedBox(
//                             width: 160,
//                             child: DropdownButtonExample(
//                               options: [
//                                 'Selected Rout',
//                                 'All',
//                                 'Rout 1',
//                                 'Rout 2',
//                                 'Rout 3'
//                               ],
//                               initialValue: 'Selected Rout',
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//
//             SizedBox(width: 16.0),
//             // Expanded(flex: 2, child: SizedBox()),
//             Row(
//               children: [
//                 Container(
//                   width: 160,
//                   padding: EdgeInsets.symmetric(vertical: 12),
//                   decoration: BoxDecoration(
//                       color: blue3F9D, borderRadius: BorderRadius.circular(27)),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Icon(
//                         Icons.search,
//                         color: whiteFFFF,
//                       ),
//                       sizedBoxWT5,
//                       Text_Widget(
//                         text: 'Search',
//                         fontSize: 15,
//                         fontweight: FontWeight.w500,
//                         color: whiteF4F4,
//                       )
//                     ],
//                   ),
//                 ),
//                 const SizedBox(width: 16.0),
//                 Container(
//                     width: 50,
//                     padding: EdgeInsets.all(10),
//                     decoration: BoxDecoration(
//                       shape: BoxShape.circle,
//                       color: blue3F9D,
//                     ),
//                     child: Icon(
//                       Icons.replay,
//                       size: 30,
//                       color: whiteFFFF,
//                     )),
//               ],
//             ),
//           ],
//         ),
//         SizedBox(
//           height: 30,
//         ),
//         Flexible(
//           fit: FlexFit.tight,
//           child: SingleChildScrollView(
//             scrollDirection: Axis.horizontal, // Enable horizontal scrolling
//             child: Consumer<MainProvider>(
//               builder: (context, val, _) {
//                 final headings = [
//                   "SL.No",
//                   "Emirates",
//                   "Route",
//                   "Date",
//                   "Time",
//                   "Customer Type",
//                   "Customer Name",
//                   "Customer ID",
//                   "Mobile Number",
//                   "DSR",
//                   "Product Type",
//                   "Extra",
//                   "SalesMan",
//                   "Sale Type",
//                   "Amount",
//                   "Remarks",
//                   "Pdf"
//                 ];
//
//                 final rowData = [
//                   [
//                     "1",
//                     "Dubai",
//                     "102",
//                     "08/12/2024",
//                     "10:30 AM",
//                     "Residence Customer",
//                     "Salman",
//                     "125482",
//                     "5",
//                     "9801584562",
//                     "5 Gallon Bottle",
//                     "2",
//                     "Abdul Azeez",
//                     "Deposit",
//                     "13 AED",
//                     "---------------",
//                     "Download",
//                   ],
//                   [
//                     "2",
//                     "Dubai",
//                     "102",
//                     "08/12/2024",
//                     "10:30 AM",
//                     "Residence Customer",
//                     "Salman",
//                     "125482",
//                     "5",
//                     "9801584562",
//                     "5 Gallon Bottle",
//                     "2",
//                     "Abdul Azeez",
//                     "Deposit",
//                     "13 AED",
//                     "---------------",
//                     "Download",
//                   ],
//                   [
//                     "3",
//                     "Dubai",
//                     "102",
//                     "08/12/2024",
//                     "10:30 AM",
//                     "Residence Customer",
//                     "Salman",
//                     "125482",
//                     "5",
//                     "9801584562",
//                     "5 Gallon Bottle",
//                     "2",
//                     "Abdul Azeez",
//                     "Deposit",
//                     "13 AED",
//                     "---------------",
//                     "Download",
//                   ],
//                   [
//                     "4",
//                     "Dubai",
//                     "102",
//                     "08/12/2024",
//                     "10:30 AM",
//                     "Residence Customer",
//                     "Salman",
//                     "125482",
//                     "5",
//                     "9801584562",
//                     "5 Gallon Bottle",
//                     "2",
//                     "Abdul Azeez",
//                     "Deposit",
//                     "13 AED",
//                     "---------------",
//                     "Download",
//                   ],
//                   [
//                     "5",
//                     "Dubai",
//                     "102",
//                     "08/12/2024",
//                     "10:30 AM",
//                     "Residence Customer",
//                     "Salman",
//                     "125482",
//                     "5",
//                     "9801584562",
//                     "5 Gallon Bottle",
//                     "2",
//                     "Abdul Azeez",
//                     "Deposit",
//                     "13 AED",
//                     "---------------",
//                     "Download",
//                   ],
//                   [
//                     "6",
//                     "Dubai",
//                     "102",
//                     "08/12/2024",
//                     "10:30 AM",
//                     "Residence Customer",
//                     "Salman",
//                     "125482",
//                     "5",
//                     "9801584562",
//                     "5 Gallon Bottle",
//                     "2",
//                     "Abdul Azeez",
//                     "Deposit",
//                     "13 AED",
//                     "---------------",
//                     "Download",
//                   ],
//                   [
//                     "7",
//                     "Dubai",
//                     "102",
//                     "08/12/2024",
//                     "10:30 AM",
//                     "Residence Customer",
//                     "Salman",
//                     "125482",
//                     "5",
//                     "9801584562",
//                     "5 Gallon Bottle",
//                     "2",
//                     "Abdul Azeez",
//                     "Deposit",
//                     "13 AED",
//                     "---------------",
//                     "Download",
//                   ],
//                   [
//                     "8",
//                     "Dubai",
//                     "102",
//                     "08/12/2024",
//                     "10:30 AM",
//                     "Residence Customer",
//                     "Salman",
//                     "125482",
//                     "5",
//                     "9801584562",
//                     "5 Gallon Bottle",
//                     "2",
//                     "Abdul Azeez",
//                     "Deposit",
//                     "13 AED",
//                     "---------------",
//                     "Download",
//                   ],
//                   [
//                     "9",
//                     "Dubai",
//                     "102",
//                     "08/12/2024",
//                     "10:30 AM",
//                     "Residence Customer",
//                     "Salman",
//                     "125482",
//                     "5",
//                     "9801584562",
//                     "5 Gallon Bottle",
//                     "2",
//                     "Abdul Azeez",
//                     "Deposit",
//                     "13 AED",
//                     "---------------",
//                     "Download",
//                   ],
//                   [
//                     "10",
//                     "Dubai",
//                     "102",
//                     "08/12/2024",
//                     "10:30 AM",
//                     "Residence Customer",
//                     "Salman",
//                     "125482",
//                     "5",
//                     "9801584562",
//                     "5 Gallon Bottle",
//                     "2",
//                     "Abdul Azeez",
//                     "Deposit",
//                     "13 AED",
//                     "---------------",
//                     "Download",
//                   ],
//                   [
//                     "11",
//                     "Dubai",
//                     "102",
//                     "08/12/2024",
//                     "10:30 AM",
//                     "Residence Customer",
//                     "Salman",
//                     "125482",
//                     "5",
//                     "9801584562",
//                     "5 Gallon Bottle",
//                     "2",
//                     "Abdul Azeez",
//                     "Deposit",
//                     "13 AED",
//                     "---------------",
//                     "Download",
//                   ],
//                 ];
//
//                 final List<TableRow> dataRows = [];
//                 for (int index = 0; index < rowData.length; index++) {
//                   dataRows.add(
//                     _buildTableRow(
//                       context,
//                       rowData[index],
//                       isHeading: false,
//                       isOddRow: index % 2 == 1,
//                     ),
//                   );
//                 }
//
//                 return SingleChildScrollView(
//                   scrollDirection: Axis.vertical,
//                   child: Table(
//                     border: const TableBorder.symmetric(
//                       borderRadius: BorderRadius.only(
//                           topLeft: Radius.circular(10),
//                           topRight: Radius.circular(10)),
//                       inside: BorderSide(color: Colors.transparent, width: 1),
//                     ),
//                     columnWidths: {
//                       for (int i = 0; i < headings.length; i++)
//                         i: const FixedColumnWidth(150),
//                     },
//                     children: [
//                       _buildTableRow(context, headings, isHeading: true),
//                       ...dataRows, // Data rows
//                     ],
//                   ),
//                 );
//               },
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }
//
// TableRow _buildTableRow(
//   context,
//   List<String> cells, {
//   required bool isHeading,
//   bool isOddRow = false,
// }) {
//   return TableRow(
//     decoration: BoxDecoration(
//       borderRadius: BorderRadius.only(
//           topLeft: isHeading ? Radius.circular(10) : Radius.circular(0),
//           topRight: isHeading ? Radius.circular(10) : Radius.circular(0)),
//       color: isHeading ? blueDDF3 : (isOddRow ? whiteF4F4 : whiteFFFF),
//     ),
//     children: cells.map((cell) {
//       Widget content;
//       cell == 'Download'
//           ? content = Align(
//               alignment: Alignment.centerLeft,
//               child: Container(
//                 decoration: BoxDecoration(
//                     color: blue8ED0, borderRadius: BorderRadius.circular(10)),
//                 alignment: Alignment.center,
//                 padding:
//                     const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
//                 child: Text(
//                   'Download',
//                   textAlign: TextAlign.center,
//                   softWrap: false,
//                   overflow: TextOverflow.ellipsis,
//                   style: GoogleFonts.poppins(
//                     fontWeight: wt500,
//                     fontSize: font12,
//                     color: whiteFFFF,
//                   ),
//                 ),
//               ),
//             )
//           : content = Container(
//               alignment: Alignment.center,
//               padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
//               child: Text(
//                 cell,
//                 textAlign: TextAlign.center,
//                 softWrap: false,
//                 overflow: TextOverflow.ellipsis,
//                 style: GoogleFonts.poppins(
//                   fontWeight: wt500,
//                   fontSize: font12,
//                   color: black1111,
//                 ),
//               ),
//             );
//
//       return Padding(
//         padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
//         child: content,
//       );
//     }).toList(),
//   );
// }

class ExtraServiceAgreementScreen extends StatelessWidget {
  const ExtraServiceAgreementScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return ChangeNotifierProvider(
      create: (_) => CustomerCareWebMainProvider(),
      child: _ExtraServiceAgreementContent(),
    );
  }
}

class _ExtraServiceAgreementContent extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final homeProvider = Provider.of<HomeScreenProvider>(context);
    final extraProvider = Provider.of<CustomerCareWebMainProvider>(context);

    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    double baseFontSize = (screenWidth / 1920) * 15;
    double baseIconSize = (screenWidth / 1920) * 20;
    double basePadding = (screenWidth / 1920) * 10;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              flex: 14,
              child: Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(26.0),
                        color: whiteFFFF,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 10,
                            spreadRadius: 2,
                            offset: Offset(0, 1),
                          ),
                        ],
                      ),
                      child: TextField(
                        onChanged: (value) {
                           extraProvider.setSearchQuery(value);
                        },
                        decoration: InputDecoration(
                          contentPadding: EdgeInsets.symmetric(
                              horizontal: 27, vertical: 12),
                          prefixIcon: const Icon(
                            Icons.search,
                            color: grey9B9B,
                          ),
                          hintText: 'Search Staff Name, Employee ID',
                          hintStyle: TextStyle(
                              color: grey9B9B,
                              fontSize: 15,
                              fontWeight: FontWeight.w400),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: grey9B9B),
                            borderRadius: BorderRadius.circular(26.0),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: grey9B9B),
                            borderRadius: BorderRadius.circular(26.0),
                          ),
                          border: OutlineInputBorder(
                            borderSide: BorderSide(color: grey9B9B),
                            borderRadius: BorderRadius.circular(26.0),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16.0),
                  Expanded(
                    flex: 6,
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          InkWell(
                            onTap: () {
                              homeProvider.selectFromDate(context);
                            },
                            child: Container(
                              width: 160,
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(30),
                                color: Colors.white,
                                border: Border.all(color: Colors.grey),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.calendar_month,
                                    color: grey5454,
                                    size: 24,
                                  ),
                                  SizedBox(width: 5),
                                  Text(
                                    homeProvider.formattedSelectedFromDate,
                                    style: TextStyle(
                                      fontSize: 15,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(width: 16.0),
                          InkWell(
                            onTap: () {
                              homeProvider.selectToDate(context);
                            },
                            child: Container(
                              width: 160,
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(30),
                                color: Colors.white,
                                border: Border.all(color: Colors.grey),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.calendar_month,
                                    color: grey5454,
                                    size: 24,
                                  ),
                                  SizedBox(width: 5),
                                  Text(
                                    homeProvider.formattedSelectedToDate,
                                    style: TextStyle(
                                      fontSize: 15,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(width: 16.0),
                          InkWell(
                            onTap: () {
                              homeProvider.selectWeek(context);
                            },
                            child: Container(
                              width: 160,
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(30),
                                color: whiteFFFF,
                                border: Border.all(color: grey9B9B),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.calendar_month,
                                    color: grey5454,
                                    size: 24,
                                  ),
                                  SizedBox(width: 5),
                                  Text(
                                    homeProvider.formattedSelectedWeek,
                                    style: TextStyle(fontSize: 15),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(width: 16.0),
                          InkWell(
                            onTap: () {
                              homeProvider.selectMonth(context);
                            },
                            child: Container(
                              width: 160,
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(30),
                                color: Colors.white,
                                border: Border.all(color: Colors.grey),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Icon(
                                    Icons.calendar_month,
                                    color: grey5454,
                                    size: 24,
                                  ),
                                  const SizedBox(width: 5),
                                  Text(
                                    homeProvider.formattedSelectedMonth,
                                    style: const TextStyle(
                                      fontSize: 15,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 16.0),
                          SizedBox(
                            width: 160,
                            child: DropdownButtonExample(
                              options: const [
                                'Selected Region',
                                'All',
                                'Dubai',
                                'Sharjah',
                                'Al Ain',
                                'Ajman',
                                'Abu Dhabi'
                              ],
                               initialValue: extraProvider.selectedRegion ?? 'Selected Region',
                              onChanged: (value) {
                                extraProvider.setSelectedRegion(value);
                              },
                            ),
                          ),
                          SizedBox(width: 16.0),
                          SizedBox(
                            width: 160,
                            child: DropdownButtonExample(
                              options: const [
                                'Selected Rout',
                                'All',
                                'Rout 1',
                                'Rout 2',
                                'Rout 3'
                              ],
                               initialValue: extraProvider.selectedRoute ?? 'Selected Rout',
                              onChanged: (value) {
                                extraProvider.setSelectedRoute(value);
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(width: 16.0),
            Row(
              children: [
                InkWell(
                   onTap: () => extraProvider.searchAgreements(),
                  child: Container(
                    width: 160,
                    padding: EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                        color: blue3F9D, borderRadius: BorderRadius.circular(27)),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.search,
                          color: whiteFFFF,
                        ),
                        sizedBoxWT5,
                        Text_Widget(
                          text: 'Search',
                          fontSize: 15,
                          fontweight: FontWeight.w500,
                          color: whiteF4F4,
                        )
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 16.0),
                InkWell(
                   onTap: () => extraProvider.resetFilters(),
                  child: Container(
                    width: 50,
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: blue3F9D,
                    ),
                    child: Icon(
                      Icons.replay,
                      size: 30,
                      color: whiteFFFF,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
        SizedBox(height: 30),
        Flexible(
          fit: FlexFit.tight,
          // child: extraProvider.isLoading
          //     ? Center(child: CircularProgressIndicator())
          //     : extraProvider.extraAgreements.isEmpty
          //     ? Center(child: Text("No extra service agreements found"))
             child : _buildAgreementsTable(extraProvider.extraAgreements),
        ),
      ],
    );
  }

  Widget _buildAgreementsTable(List<ServiceAgreementModel> agreements) {


    final headings = [
      "SL.No",
      "Emirates",
      "Route",
      "Date",
      "Time",
      "Customer Type",
      "Customer Name",
      "Customer ID",
      "Mobile Number",
      "DSR",
      "Product Type",
      "Extra",
      "SalesMan",
      "Sale Type",
      "Amount",
      "Remarks",
      "Pdf"
    ];

    return WillPopScope(
      onWillPop: () async => false,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Table(
            border: const TableBorder.symmetric(
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(10),
                  topRight: Radius.circular(10)),
              inside: BorderSide(color: Colors.transparent, width: 1),
            ),
            columnWidths: {
              for (int i = 0; i < headings.length; i++)
                i: const FixedColumnWidth(150),
            },
            children: [
              _buildTableRow(headings, isHeading: true),
              ...List.generate(agreements.length, (index) {
                final agreement = agreements[index];


                final DateTime dateTime = DateTime.fromMicrosecondsSinceEpoch(agreement.addedByDateMillis);


                final String formattedDate = "${dateTime.day.toString().padLeft(2, '0')}/${dateTime.month.toString().padLeft(2, '0')}/${dateTime.year}";
                String formattedTime = "";
                int hour = dateTime.hour;
                String period = hour >= 12 ? "PM" : "AM";
                hour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
                formattedTime = "$hour:${dateTime.minute.toString().padLeft(2, '0')} $period";


                String productType = "";
                String extraQuantity = "";

                if (agreement.fiveGallonBottle != null) {
                  productType = "5 Gallon Bottle";
                  extraQuantity = agreement.fiveGallonBottle!["QUANTITY"]?.toString() ?? "";
                } else if (agreement.products != null && agreement.products!.isNotEmpty) {

                  final firstProductKey = agreement.products!.keys.first;
                  productType = firstProductKey;
                  extraQuantity = agreement.products![firstProductKey]["QUANTITY"]?.toString() ?? "";
                }

                final saleType = agreement.derivedSaleType.isNotEmpty
                    ? agreement.derivedSaleType
                    : "";

                final List<String> rowData = [
                  (index + 1).toString(),
                  agreement.region,
                  agreement.route,
                  formattedDate,
                  formattedTime,
                 agreement.customerType,
                  agreement.customerName,
                  agreement.customerId,
                  agreement.customerPhone,
                  agreement.dsrBottle.toString(), // DSR field
                  productType,
                  extraQuantity,
                  agreement.addedByName,
                  saleType, // Sale Type
                  "${agreement.totalPrice} AED",
                  "", // Remarks field
                  "Download"
                ];

                return _buildTableRow(rowData, isHeading: false, isOddRow: index % 2 == 1);
              }),
            ],
          ),
        ),
      ),
    );
  }


  TableRow _buildTableRow(
      List<String> cells, {
        required bool isHeading,
        bool isOddRow = false,
      }) {
    return TableRow(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
            topLeft: isHeading ? Radius.circular(10) : Radius.circular(0),
            topRight: isHeading ? Radius.circular(10) : Radius.circular(0)),
        color: isHeading ? blueDDF3 : (isOddRow ? whiteF4F4 : whiteFFFF),
      ),
      children: cells.map((cell) {
        Widget content;
        cell == 'Download'
            ? content = Align(
          alignment: Alignment.centerLeft,
          child: Container(
            decoration: BoxDecoration(
                color: blue8ED0, borderRadius: BorderRadius.circular(10)),
            alignment: Alignment.center,
            padding:
            const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
            child: Text(
              'Download',
              textAlign: TextAlign.center,
              softWrap: false,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.poppins(
                fontWeight: wt500,
                fontSize: font12,
                color: whiteFFFF,
              ),
            ),
          ),
        )
            : content = Container(
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
          child: Text(
            cell,
            textAlign: TextAlign.center,
            softWrap: false,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.poppins(
              fontWeight: wt500,
              fontSize: font12,
              color: black1111,
            ),
          ),
        );

        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
          child: content,
        );
      }).toList(),
    );
  }
}