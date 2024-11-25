import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Providers/MainProvider.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../widgets/widget_for_customer_care_manager.dart';

Widget phoneOrdersForAssignedToCallCenterTab(BuildContext context){
  final size = MediaQuery.of(context);
  double screenWidth = MediaQuery.of(context).size.width;
  double screenHeight = MediaQuery.of(context).size.height;
  double baseFontSize = (screenWidth / 1920) * 14;
  double baseIconSize = (screenWidth / 1920) * 20;
  double basePadding = (screenWidth / 1920) * 10;


  return Column(
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // Search Container
          Flexible(
            flex: 5,
            child: Container(
              height: 45,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: grey9B9B),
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
              child: TextField(
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.search, color: grey9B9B, size: baseIconSize),
                  hintText: "Search Customer Name , Id",
                  hintStyle: TextStyle(color: grey9B9B, fontSize: baseFontSize),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
                  alignLabelWithHint: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
          ),
          sizedBoxWT5,

          // Date Fields
          Flexible(
            flex: 3,
            child: Consumer<MainProvider>(
                builder: (context,value,child) {
                  return InkWell(
                    onTap: (){
                      value.selectCusFromDate(context);
                    },
                    child: Container(
                      height: 41,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        color: whiteFFFF,
                        border: Border.all(color: grey9B9B),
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
                          Icon(Icons.calendar_month_outlined, size: baseIconSize, color: grey5454),
                          sizedBoxWT5,
                          Flexible(
                            child: Consumer<MainProvider>(
                                builder: (context,value,child) {
                                  return Text(
                                    value.formattedCusFromDate,
                                    style: TextStyle(fontSize: baseFontSize, color: grey5454),
                                    overflow: TextOverflow.ellipsis,
                                  );
                                }
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }
            ),
          ),
          sizedBoxWT5,

          // Follow Up Date
          Flexible(
            flex: 3,
            child: Consumer<MainProvider>(
                builder: (context,val,child) {
                  return InkWell(
                    onTap: (){
                      val.selectCusToDate(context);
                    },
                    child: Container(
                      height: 41,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        color: whiteFFFF,
                        border: Border.all(color: grey9B9B),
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
                          Icon(Icons.calendar_month_outlined, size: baseIconSize, color: grey5454),
                          sizedBoxWT5,
                          Flexible(
                            child: Text(
                              val.formattedCusToDate,
                              style: TextStyle(fontSize: baseFontSize, color: grey5454),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }
            ),
          ),
          sizedBoxWT5,
          Flexible(
            flex: 3,
            child: Consumer<MainProvider>(
                builder: (context,value,child) {
                  return InkWell(
                    onTap: (){
                      value.selectCusWeekDate(context);
                    },
                    child: Container(
                      height: 41,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        color: whiteFFFF,
                        border: Border.all(color: grey9B9B),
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
                          Icon(Icons.calendar_month_outlined, size: baseIconSize, color: grey5454),
                          sizedBoxWT5,
                          Flexible(
                            child: Consumer<MainProvider>(
                                builder: (context,value,child) {
                                  return Text(
                                    value.formattedCusWeek,
                                    style: TextStyle(fontSize: baseFontSize, color: grey5454),
                                    overflow: TextOverflow.ellipsis,
                                  );
                                }
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }
            ),
          ),
          sizedBoxWT5,
          Flexible(
            flex: 3,
            child: Consumer<MainProvider>(
                builder: (context,value,child) {
                  return InkWell(
                    onTap: (){
                      value.selectCusMonthDate(context);
                    },
                    child: Container(
                      height: 41,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        color: whiteFFFF,
                        border: Border.all(color: grey9B9B),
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
                          Icon(Icons.calendar_month_outlined, size: baseIconSize, color: grey5454),
                          sizedBoxWT5,
                          Flexible(
                            child: Consumer<MainProvider>(
                                builder: (context,value,child) {
                                  return Text(
                                    value.formattedCusMonth,
                                    style: TextStyle(fontSize: baseFontSize, color: grey5454),
                                    overflow: TextOverflow.ellipsis,
                                  );
                                }
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }
            ),
          ),
          sizedBoxWT5,
          // Dropdowns
          Consumer<MainProvider>(
              builder: (context,value1,child) {
                return Flexible(
                  flex: 2,
                  child: buildDropdownField(
                    'Select Region',
                    ['Region 1', 'Region 2', 'Region 3'],
                    value1.selectedRegionNotifier,
                        (value) {},
                    double.infinity,
                    41,
                    baseFontSize,
                    baseIconSize,
                  ),
                );
              }
          ),
          sizedBoxWT5,

          Consumer<MainProvider>(
              builder: (context,value2,child) {
                return Flexible(
                  flex: 2,
                  child: buildDropdownField(
                    'Select Route',
                    ['Route 1', 'Route 2', 'Route 3'],
                    value2.selectedRouteNotifier,
                        (value) {},
                    double.infinity,
                    41,
                    baseFontSize,
                    baseIconSize,
                  ),
                );
              }
          ),
          sizedBoxWT5,
          Consumer<MainProvider>(
              builder: (context,value2,child) {
                return Flexible(
                  flex: 2,
                  child: buildDropdownField(
                    'Select Product',
                    ['Product 1', 'Product 2', 'Product 3'],
                    value2.selectedProductNotifier,
                        (value) {},
                    double.infinity,
                    41,
                    baseFontSize,
                    baseIconSize,
                  ),
                );
              }
          ),
          sizedBoxWT5,

          // Search Button
          Container(
            height: 41,
            padding: const EdgeInsets.symmetric(horizontal: 12),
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
                Icon(Icons.search, color: whiteFFFF, size: baseIconSize),
                sizedBoxWT5,
                Text_Widget(
                  text: "Search",
                  fontSize: baseFontSize,
                  fontweight: FontWeight.w500,
                  color: Colors.white,
                ),
              ],
            ),
          ),
          sizedBoxWT5,

          // Replay Button
          Consumer<MainProvider>(
              builder: (context,value,child) {
                return InkWell(
                  onTap: (){
                    value.rePlayPhone();
                  },
                  child: Container(
                    width: 40,
                    height: 40,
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
                    child: Icon(Icons.replay, color: whiteFFFF, size: baseIconSize),
                  ),
                );
              }
          ),
        ],
      ),
      sizedBoxHT20,
      Flexible(
        fit: FlexFit.tight,
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal, // Enable horizontal scrolling
          child: Consumer<MainProvider>(
            builder: (context, val, _) {
              final headings = [
                "SL.No", "Region", "Route", "Agent Name", "Customer Type","Customer Name",
                "Customer ID", "Mobile Number", "Service Day", "DSR Bottles",
                "Building Name", "Floor Number", "Room Number", "5 Gallon Bottle","Dispenser","Hot&Cool Dispenser",
                "Manual Pump","Manual Rak","Other", "Payment Type","Urgent Order","Date of Order","Time of Order",
                "Customer Message","Assigned To","Date of Delivery","Edit","Delivery Status","Call","CC Team Status","Agent","Date","Time"
              ];

              final rowData = [
                [
                  "1", "Dubai", "106", "Farhan", "Residence Customer",
                  "Aflah Shadil", "10265", "+971 2-8765432", "Monday", "2",
                  "Shadhiya STC", "12", "56", "1","1","------------","----------","-----------","------------",
                  "Cash","Urgent Order", "12/11/2024","10.10 AM", "----------","Sales Manager","15/11/2024","Edit",
                  "Delivered", "Call","Pending","Salman", "08/12/2024", "10.30 AM"
                ],
                [
                  "1", "Dubai", "106", "Farhan", "Residence Customer",
                  "Aflah Shadil", "10265", "+971 2-8765432", "Monday", "2",
                  "Shadhiya STC", "12", "56", "1","1","------------","----------","-----------","------------",
                  "Cash","Urgent Order", "12/11/2024","10.10 AM", "----------","Sales Manager","15/11/2024","Edit",
                  "Cancelled", "Call","Pending","Salman", "08/12/2024", "10.30 AM"
                ],
                [
                  "1", "Dubai", "106", "Farhan", "Residence Customer",
                  "Aflah Shadil", "10265", "+971 2-8765432", "Monday", "2",
                  "Shadhiya STC", "12", "56", "1","1","------------","----------","-----------","------------",
                  "Cash","Urgent Order", "12/11/2024","10.10 AM", "----------","Sales Manager","15/11/2024","Edit",
                  "Pending", "Call","Completed","Salman", "08/12/2024", "10.30 AM"
                ],
                [
                  "1", "Dubai", "106", "Farhan", "Residence Customer",
                  "Aflah Shadil", "10265", "+971 2-8765432", "Monday", "2",
                  "Shadhiya STC", "12", "56", "1","1","------------","----------","-----------","------------",
                  "Cash","Urgent Order", "12/11/2024","10.10 AM", "----------","Sales Manager","15/11/2024","Edit",
                  "Delivered", "Call","Pending","Salman", "08/12/2024", "10.30 AM"
                ],
                [
                  "1", "Dubai", "106", "Farhan", "Residence Customer",
                  "Aflah Shadil", "10265", "+971 2-8765432", "Monday", "2",
                  "Shadhiya STC", "12", "56", "1","1","------------","----------","-----------","------------",
                  "Cash","Urgent Order", "12/11/2024","10.10 AM", "----------","Sales Manager","15/11/2024","Edit",
                  "Delivered", "Call","Completed","Salman", "08/12/2024", "10.30 AM"
                ],
                [
                  "1", "Dubai", "106", "Farhan", "Residence Customer",
                  "Aflah Shadil", "10265", "+971 2-8765432", "Monday", "2",
                  "Shadhiya STC", "12", "56", "1","1","------------","----------","-----------","------------",
                  "Cash","Urgent Order", "12/11/2024","10.10 AM", "----------","Sales Manager","15/11/2024","Edit",
                  "Delivered", "Call","Completed","Salman", "08/12/2024", "10.30 AM"
                ],
                [
                  "1", "Dubai", "106", "Farhan", "Residence Customer",
                  "Aflah Shadil", "10265", "+971 2-8765432", "Monday", "2",
                  "Shadhiya STC", "12", "56", "1","1","------------","----------","-----------","------------",
                  "Cash","Urgent Order", "12/11/2024","10.10 AM", "----------","Sales Manager","15/11/2024","Edit",
                  "Delivered", "Call","Completed","Salman", "08/12/2024", "10.30 AM"
                ],
                [
                  "1", "Dubai", "106", "Farhan", "Residence Customer",
                  "Aflah Shadil", "10265", "+971 2-8765432", "Monday", "2",
                  "Shadhiya STC", "12", "56", "1","1","------------","----------","-----------","------------",
                  "Cash","Urgent Order", "12/11/2024","10.10 AM", "----------","Sales Manager","15/11/2024","Edit",
                  "Delivered", "Call","Pending","Salman", "08/12/2024", "10.30 AM"
                ],

              ];

              final List<TableRow> dataRows = [];
              for (int index = 0; index < rowData.length; index++) {
                dataRows.add(
                  _buildTableRow(
                    rowData[index],
                    isHeading: false,
                    isOddRow: index % 2 == 1,
                  ),
                );
              }

              return SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: Table(
                  border: const TableBorder.symmetric(
                    inside: BorderSide(color: Colors.transparent, width: 1),
                  ),
                  columnWidths: {
                    for (int i = 0; i < headings.length; i++) i: const FixedColumnWidth(150),
                  },
                  children: [
                    _buildTableRow(headings, isHeading: true),
                    ...dataRows, // Data rows
                  ],
                ),
              );
            },
          ),
        ),
      ),
    ],
  );
}
TableRow _buildTableRow(
    List<String> cells, {
      required bool isHeading,
      bool isOddRow = false,
    }) {
  return TableRow(
    decoration: BoxDecoration(
      color: isHeading ? blueDDF3 : (isOddRow ? whiteF4F4 : whiteFFFF),
    ),
    children: cells.map((cell) {
      Widget content;

      if (isHeading) {
        if (cell == "Delivery Status" || cell == "CC Team Status") {
          content = Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                cell,
                style: GoogleFonts.poppins(
                  fontWeight: wt500,
                  fontSize: font12,
                  color: black1111,
                ),
              ),
              const SizedBox(width: 8),
              Image.asset(
                'assets/icons/filtericon.png',
                color: black1111,
                height: 16,
                width: 16,
              ),
            ],
          );
        } else {
          content = Text(
            cell,
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontWeight: wt500,
              fontSize: font12,
              color: black1111,
            ),
          );
        }
      } else {
        // Non-heading row
        if (cell == "Delivery Status" || cell == "CC Team Status") {
          content = Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                cell,
                style: GoogleFonts.poppins(
                  fontWeight: wt500,
                  fontSize: font12,
                  color: black1111,
                ),
              ),
              const SizedBox(width: 8),
              Image.asset(
                'assets/icons/filtericon.png',
                color: Colors.red,
                height: 16,
                width: 16,
              ),
            ],
          );
        } else if (["Pending", "Delivered", "Completed", "Cancelled"]
            .contains(cell)) {
          // Handle status containers
          Color backgroundColor;
          if (cell == "Pending") {
            backgroundColor = blueECFF;
          } else if (cell == "Delivered" || cell == "Completed") {
            backgroundColor = greenFFC7;
          } else {
            backgroundColor = redCBC8;
          }
          content = Container(
            alignment: Alignment.center,
            padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Text(
              cell,
              style: GoogleFonts.poppins(
                fontWeight: wt500,
                fontSize: font12,
                color: black1111,
              ),
            ),
          );
        } else if (cell == "Edit" || cell == "Call") {
          // Action buttons
          content = GestureDetector(
            onTap: () {
              if (cell == "Call") {
                // Handle Call action
              }
            },
            child: Container(
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.blueAccent,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                cell,
                style: GoogleFonts.poppins(
                  fontWeight: wt500,
                  fontSize: font12,
                  color: whiteFFFF,
                ),
              ),
            ),
          );
        } else {
          // Default text for other cells
          content = Text(
            cell,
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontWeight: wt500,
              fontSize: font12,
              color: black1111,
            ),
          );
        }
      }

      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        child: content,
      );
    }).toList(),
  );
}


// TableRow _buildTableRow(
//     List<String> cells, {
//       required bool isHeading,
//       bool isOddRow = false,
//     }) {
//   return TableRow(
//     decoration: BoxDecoration(
//       color: isHeading
//           ? blueDDF3
//           : (isOddRow ? whiteF4F4 : whiteFFFF),
//     ),
//     children: cells.map((cell) {
//       Widget content;
//
//       if (isHeading) {
//         // Special case for Delivery Status and CC Team Status in headings
//         if (cell == "Delivery Status" || cell == "CC Team Status") {
//           content = _buildIconWithText(
//             iconPath: 'assets/icons/filtericon.png',
//             text: cell,
//             iconColor: Colors.red,
//             textColor: black1111,
//           );
//         } else {
//           content = _buildDefaultText(cell, black1111, isHeading: true);
//         }
//       } else {
//         // Non-heading row cells
//         if (cell == "Delivery Status" || cell == "CC Team Status") {
//           content = _buildIconWithText(
//             iconPath: 'assets/icons/filtericon.png',
//             text: cell,
//             iconColor: Colors.red,
//             textColor: black1111,
//           );
//         } else if (cell == "Pending") {
//           content = _buildStatusContainer(cell, blueECFF, black1111);
//         } else if (cell == "Delivered" || cell == "Completed") {
//           content = _buildStatusContainer(cell, greenFFC7, black1111);
//         } else if (cell == "Cancelled") {
//           content = _buildStatusContainer(cell, redCBC8, black1111);
//         } else if (cell == "Edit") {
//           content = _buildActionButton(cell, Colors.blueAccent, whiteFFFF);
//         } else if (cell == "Call") {
//           content = _buildActionButton(
//             "Call",
//             Colors.blueAccent,
//             whiteFFFF,
//             onTap: () {
//               // Handle Call action
//             },
//           );
//         } else {
//           content = _buildDefaultText(cell, black1111);
//         }
//       }
//
//       return _buildTableCell(content);
//     }).toList(),
//   );
// }
//
// // Helper Methods (same as previous example)
// Widget _buildTableCell(Widget content) {
//   return Padding(
//     padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
//     child: content,
//   );
// }
//
// Widget _buildDefaultText(String text, Color textColor, {bool isHeading = false}) {
//   return Text(
//     text,
//     textAlign: TextAlign.center,
//     softWrap: false,
//     overflow: TextOverflow.ellipsis,
//     style: GoogleFonts.poppins(
//       fontWeight: isHeading ? wt600 : wt500,
//       fontSize: font12,
//       color: textColor,
//     ),
//   );
// }
//
// Widget _buildStatusContainer(String text, Color backgroundColor, Color textColor) {
//   return Container(
//     alignment: Alignment.center,
//     padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
//     decoration: BoxDecoration(
//       color: backgroundColor,
//       borderRadius: BorderRadius.circular(18),
//     ),
//     child: Text(
//       text,
//       style: GoogleFonts.poppins(
//         fontWeight: wt500,
//         fontSize: font12,
//         color: textColor,
//       ),
//     ),
//   );
// }
//
// Widget _buildIconWithText({
//   required String iconPath,
//   required String text,
//   required Color iconColor,
//   required Color textColor,
// }) {
//   return Row(
//     mainAxisAlignment: MainAxisAlignment.center,
//     children: [
//       Image.asset(
//         iconPath,
//         color: iconColor,
//         height: 16, // Adjust icon size if needed
//         width: 16,
//       ),
//       const SizedBox(width: 8),
//       Text(
//         text,
//         style: GoogleFonts.poppins(
//           fontWeight: wt500,
//           fontSize: font12,
//           color: textColor,
//         ),
//       ),
//     ],
//   );
// }
//
// Widget _buildActionButton(String label, Color backgroundColor, Color textColor,
//     {Function()? onTap}) {
//   return GestureDetector(
//     onTap: onTap,
//     child: Container(
//       alignment: Alignment.center,
//       padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
//       decoration: BoxDecoration(
//         color: backgroundColor,
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: Text(
//         label,
//         style: GoogleFonts.poppins(
//           fontWeight: wt500,
//           fontSize: font12,
//           color: textColor,
//         ),
//       ),
//     ),
//   );
// }
