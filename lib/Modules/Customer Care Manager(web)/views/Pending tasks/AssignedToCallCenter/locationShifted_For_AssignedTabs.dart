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

Widget locationShiftedForAssignedTabs(BuildContext context){

  final size = MediaQuery.of(context);
  double screenWidth = size.size.width;

  double calculateFontSize(double screenWidth) {
    if (screenWidth > 1200) return 14;
    if (screenWidth > 800) return 12;
    if (screenWidth > 600) return 11;
    return 10;
  }
  double calculateIconSize(double screenWidth) {
    if (screenWidth > 1200) return 18;
    if (screenWidth > 800) return 10;
    if (screenWidth > 600) return 8;
    return 10;
  }
  return Column(
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                  prefixIcon: Icon(Icons.search, color: grey9B9B, size: calculateIconSize(screenWidth)),
                  hintText: "Search Customer Name , Id",
                  hintStyle: TextStyle(color: grey9B9B, fontSize: calculateFontSize(screenWidth)),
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
                          Icon(Icons.calendar_month_outlined, size: calculateIconSize(screenWidth), color: grey5454),
                          sizedBoxWT5,
                          Flexible(
                            child: Consumer<MainProvider>(
                                builder: (context,value,child) {
                                  return Text(
                                    value.formattedCusFromDate,
                                    style: TextStyle(fontSize: calculateFontSize(screenWidth), color: grey5454),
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
                          Icon(Icons.calendar_month_outlined, size: calculateIconSize(screenWidth), color: grey5454),
                          sizedBoxWT5,
                          Flexible(
                            child: Text(
                              val.formattedCusToDate,
                              style: TextStyle(fontSize: calculateFontSize(screenWidth), color: grey5454),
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
                          Icon(Icons.calendar_month_outlined, size: calculateIconSize(screenWidth), color: grey5454),
                          sizedBoxWT5,
                          Flexible(
                            child: Consumer<MainProvider>(
                                builder: (context,value,child) {
                                  return Text(
                                    value.formattedCusWeek,
                                    style: TextStyle(fontSize: calculateFontSize(screenWidth), color: grey5454),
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
                          Icon(Icons.calendar_month_outlined, size: calculateIconSize(screenWidth), color: grey5454),
                          sizedBoxWT5,
                          Flexible(
                            child: Consumer<MainProvider>(
                                builder: (context,value,child) {
                                  return Text(
                                    value.formattedCusMonth,
                                    style: TextStyle(fontSize: calculateFontSize(screenWidth), color: grey5454),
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
                    calculateFontSize(screenWidth),
                    calculateIconSize(screenWidth),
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
                    calculateFontSize(screenWidth),
                    calculateIconSize(screenWidth),
                  ),
                );
              }
          ),
          sizedBoxWT5,

          // Search Button
          Container(
            height: 41,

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
                Icon(Icons.search, color: whiteFFFF, size: calculateIconSize(screenWidth)),
                sizedBoxWT5,
                Text_Widget(
                  text: "Search",
                  fontSize: calculateFontSize(screenWidth),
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
                    value.rePlayCus();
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
                    child: Icon(Icons.replay, color: whiteFFFF, size: calculateIconSize(screenWidth)),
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
          scrollDirection: Axis.horizontal,
          child: Consumer<MainProvider>(
            builder: (context, val, _) {
              final headings = [
                "SL.No", "Agent Name","Customer Type", "Customer Name", "Customer ID", "Mobile Number",
                "Service Day", "DSR Bottles","Previous Region","Previous Route","Previous Building", "Previous Floor",
                "Previous Room","Date", "Time", "Shifted Region", "Shifted Route","Address","Location","Shifted Building", "Shifted Floor",
                "Shifted Room","Remarks","Assigned to","Edit","Status","CC Team Status","Agent","Date","Time"
              ];

              final rowData = [
                [
                  "1", "Aflah Shadil", "Residence Customer", "Aflah Shadil", "10265", "+971 2-8765432", "Monday", "2",
                  "Dubai", "106","Shadhiya STC","8","52", "08/12/2024", "10.30 AM","Dubai","104","26 Al Nahda St","11'02'12.7 N 13'02'12.7'E",
                  "Al Waza Tower","8","52","----------","Salman","Edit","Pending","Pending","Salman" ,"08/12/2024", "10.30 AM"
                ],
                [
                  "1", "Aflah Shadil", "Residence Customer", "Aflah Shadil", "10265", "+971 2-8765432", "Monday", "2",
                  "Dubai", "106","Shadhiya STC","8","52", "08/12/2024", "10.30 AM","Dubai","104","26 Al Nahda St","11'02'12.7 N 13'02'12.7'E",
                  "Al Waza Tower","8","52","----------","Salman","Edit","Pending","Completed", "Salman","08/12/2024", "10.30 AM"
                ],
                [
                  "1", "Aflah Shadil", "Residence Customer", "Aflah Shadil", "10265", "+971 2-8765432", "Monday", "2",
                  "Dubai", "106","Shadhiya STC","8","52", "08/12/2024", "10.30 AM","Dubai","104","26 Al Nahda St","11'02'12.7 N 13'02'12.7'E",
                  "Al Waza Tower","8","52","----------","Salman","Edit","Pending","Pending","Salman", "08/12/2024", "10.30 AM"
                ],
                [
                  "1", "Aflah Shadil", "Residence Customer", "Aflah Shadil", "10265", "+971 2-8765432", "Monday", "2",
                  "Dubai", "106","Shadhiya STC","8","52", "08/12/2024", "10.30 AM","Dubai","104","26 Al Nahda St","11'02'12.7 N 13'02'12.7'E",
                  "Al Waza Tower","8","52","----------","Salman","Edit","Verified","Completed", "Salman","08/12/2024", "10.30 AM"
                ],
                [
                  "1", "Aflah Shadil", "Residence Customer", "Aflah Shadil", "10265", "+971 2-8765432", "Monday", "2",
                  "Dubai", "106","Shadhiya STC","8","52", "08/12/2024", "10.30 AM","Dubai","104","26 Al Nahda St","11'02'12.7 N 13'02'12.7'E",
                  "Al Waza Tower","8","52","----------","Salman","Edit","Verified","Pending", "Salman","08/12/2024", "10.30 AM"
                ],
                [
                  "1", "Aflah Shadil", "Residence Customer", "Aflah Shadil", "10265", "+971 2-8765432", "Monday", "2",
                  "Dubai", "106","Shadhiya STC","8","52", "08/12/2024", "10.30 AM","Dubai","104","26 Al Nahda St","11'02'12.7 N 13'02'12.7'E",
                  "Al Waza Tower","8","52","----------","Salman","Edit","Verified","Completed","Salman", "08/12/2024", "10.30 AM"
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
                scrollDirection: Axis.vertical, // Enable vertical scrolling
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

      // Handle headings
      if (isHeading) {
        if (cell == "CC Team Status") {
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
                'assets/web/icons/filtericon.png',
                color: black1111,
                width: 16,height: 16,
              ),
            ],
          );
        } else {
          content = Text(
            cell,
            textAlign: TextAlign.center,
            softWrap: false,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.poppins(
              fontWeight: wt500,
              fontSize: font12,
              color: black1111,
            ),
          );
        }
      } else {

        if (cell == "Pending") {
          content = Container(
            alignment: Alignment.center,
            padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
            decoration: BoxDecoration(
              color: redD0CA,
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
        } else if (cell == "Completed") {
          content = Container(
            alignment: Alignment.center,
            padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
            decoration: BoxDecoration(
              color: greenFFC7,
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
        } else if (cell == "Verified") {
          content = Container(
            alignment: Alignment.center,
            padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
            decoration: BoxDecoration(
              color: greenFFC7,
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
        }
        else if (cell == "Edit") {
          content = Container(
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
          );
        } else if (cell == "CC Team Status") {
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
                'assets/web/icons/filtericon.png',
                color: black1111,
                width: 16,
                height: 16,
              ),
            ],
          );
        } else {
          content = Text(
            cell,
            textAlign: TextAlign.center,
            softWrap: false,
            overflow: TextOverflow.ellipsis,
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
