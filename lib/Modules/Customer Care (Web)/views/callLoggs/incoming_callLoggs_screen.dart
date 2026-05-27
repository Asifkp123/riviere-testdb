import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/Controllers/home_screen_controller.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/widgets/countCategoryContainer.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/widgets/customDropDouwnButton.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class IncomingCallLoggsScreen extends StatelessWidget {
  const IncomingCallLoggsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    //final paginationProvider = Provider.of<PaginationScreenController>(context);
    final homeProvider = Provider.of<HomeScreenProvider>(context);
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    double baseFontSize = (screenWidth / 1920) * 15;
    double baseIconSize = (screenWidth / 1920) * 20;
    double basePadding = (screenWidth / 1920) * 10;
    return Stack(
      children: [
        Column(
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
                            decoration: InputDecoration(
                              contentPadding: EdgeInsets.symmetric(
                                  horizontal: 27, vertical: 12),
                              prefixIcon: const Icon(
                                Icons.search,
                                color: grey9B9B,
                              ),
                              hintText: 'Search Customer Name,ID',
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
                        flex: 1,
                        child: InkWell(
                          onTap: () {
                            homeProvider.selectFromDate(context);
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30),
                              color: Colors
                                  .white, // Replace with your actual color
                              border: Border.all(
                                  color: Colors
                                      .grey), // Replace with your actual color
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
                      ),
                      SizedBox(width: 16.0),
                      Expanded(
                        flex: 1,
                        child: InkWell(
                          onTap: () {
                            homeProvider.selectToDate(context);
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30),
                              color: Colors
                                  .white, // Replace with your actual color
                              border: Border.all(
                                  color: Colors
                                      .grey), // Replace with your actual color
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
                      ),
                      SizedBox(width: 16.0),
                      Expanded(
                          flex: 1,
                          child: DropdownButtonExample(
                            options: [
                              'Selected Region',
                              'All',
                              'Dubai',
                              'Sharjah',
                              'Al Ain',
                              'Ajman',
                              'Abu Dhabi'
                            ],
                            initialValue: 'Selected Region',
                          )),
                      SizedBox(width: 16.0),
                      Expanded(
                          flex: 1,
                          child: DropdownButtonExample(
                            options: [
                              'Status',
                              'Attended',
                              'MissedCall',
                            ],
                            initialValue: 'Status',
                          )),
                      SizedBox(width: 16.0),
                      Expanded(
                        flex: 1,
                        child: Row(
                          children: [
                            Expanded(
                              flex: 5,
                              child: Container(
                                padding: EdgeInsets.symmetric(vertical: 12),
                                decoration: BoxDecoration(
                                    color: blue3F9D,
                                    borderRadius: BorderRadius.circular(27)),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    // Icon(
                                    //   Icons.search,
                                    //   color: whiteFFFF,
                                    // ),
                                    // sizedBoxWT5,
                                    Text_Widget(
                                      text: 'Apply',
                                      fontSize: 15,
                                      fontweight: FontWeight.w500,
                                      color: whiteF4F4,
                                    )
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(width: 16.0),
                            Expanded(
                              flex: 2,
                              child: Container(
                                width: 180,
                                  // height: 180,
                                  // padding: EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: blue3F9D,
                                  ),
                                  alignment: Alignment.center,
                                  child: Icon(
                                    Icons.replay,
                                    size: 25,
                                    color: whiteFFFF,
                                  )),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(flex: 2, child: SizedBox()),
              ],
            ),
            SizedBox(
              height: 30,
            ),
            Row(
              children: [
                Expanded(
                    child: CountCategoryContainer(
                  categoryTitle: 'Total Calls',
                  count: 232,
                )),
                sizedBoxWT15,
                Expanded(
                    child: const CountCategoryContainer(
                  categoryTitle: 'Pending Calls',
                  count: 232,
                )),
                sizedBoxWT15,
                Expanded(
                    child: CountCategoryContainer(
                  categoryTitle: 'Attended Calls',
                  count: 232,
                )),
              ],
            ),
            SizedBox(
              height: 30,
            ),
            Flexible(
              fit: FlexFit.tight,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal, // Enable horizontal scrolling
                child: Consumer<MainProvider>(
                  builder: (context, val, _) {
                    final headings = [
                      "SL No",
                      "Customer Name",
                      "Region",
                      "Mobile Number",
                      "Customer ID",
                      // "Call Type",
                      // "Customer Message",
                      "Date",
                      "Time",
                      "Call Status",
                      "       ",
                      "         ",
                      "       ",
                      "         "
                    ];

                    final rowData = [
                      [
                        "1",
                        "Afia Shadil",
                        "Dubai",
                        "+971-2 8765432",
                        "10265",
                        // "Phone Order",
                        // "---------------------------------",
                        "21/10/2024",
                        "10:30 PM",
                        "Attended",
                        "       ",
                        "         ",
                        "       ",
                        "         "
                      ],
                      [
                        "2",
                        "Afia Shadil",
                        "Dubai",
                        "+971-2 8765432",
                        "10265",
                        // "Phone Order",
                        // "----------------------------------",
                        "21/10/2024",
                        "10:30 PM",
                        "Attended",
                        "       ",
                        "         ",
                        "       ",
                        "         "
                      ],
                      [
                        "3",
                        "Afia Shadil",
                        "Dubai",
                        "+971-2 8765432",
                        "10265",
                        // "Phone Order",
                        // "-----------------------------------",
                        "21/10/2024",
                        "10:30 PM",
                        "Attended",
                        "       ",
                        "         ",
                        "       ",
                        "         "
                      ],
                      [
                        "4",
                        "Afia Shadil",
                        "Dubai",
                        "+971-2 8765432",
                        "10265",
                        // "Phone Order",
                        // "------------------------------------",
                        "21/10/2024",
                        "10:30 PM",
                        "MissedCall",
                        "       ",
                        "         ",
                        "       ",
                        "         "
                      ],
                      [
                        "5",
                        "Afia Shadil",
                        "Dubai",
                        "+971-2 8765432",
                        "10265",
                        // "Phone Order",
                        // "-------------------------------------",
                        "21/10/2024",
                        "10:30 PM",
                        "Attended",
                        "       ",
                        "         ",
                        "       ",
                        "         "
                      ],
                      [
                        "6",
                        "Afia Shadil",
                        "Dubai",
                        "+971-2 8765432",
                        "10265",
                        // "Phone Order",
                        // "-----------------------------------",
                        "21/10/2024",
                        "10:30 PM",
                        "Attended",
                        "       ",
                        "         ",
                        "       ",
                        "         "
                      ],
                      [
                        "7",
                        "Afia Shadil",
                        "Dubai",
                        "+971-2 8765432",
                        "10265",
                        // "Phone Order",
                        // "------------------------------------",
                        "21/10/2024",
                        "10:30 PM",
                        "Attended",
                        "                                 ",
                        "                                     ",
                        "       ",
                        "         "
                      ],
                      [
                        "8",
                        "Afia Shadil",
                        "Dubai",
                        "+971-2 8765432",
                        "10265",
                        // "Phone Order",
                        // "--------------------------------------",
                        "21/10/2024",
                        "10:30 PM",
                        "MissedCall",
                        "                            ",
                        "                              ",
                        "       ",
                        "         "
                      ],
                      [
                        "9",
                        "Afia Shadil",
                        "Dubai",
                        "+971-2 8765432",
                        "10265",
                        // "Phone Order",
                        // "-------------------------------------",
                        "21/10/2024",
                        "10:30 PM",
                        "Attended",
                        "                                ",
                        "                                ",
                        "       ",
                        "         "
                      ],
                      [
                        "10",
                        "Afia Shadil",
                        "Dubai",
                        "+971-2 8765432",
                        "10265",
                        // "Phone Order",
                        // "------------------------------------",
                        "21/10/2024",
                        "10:30 PM",
                        "Attended",
                        "       ",
                        "         ",
                        "       ",
                        "         "
                      ],
                      [
                        "11",
                        "Afia Shadil",
                        "Dubai",
                        "+971-2 8765432",
                        "10265",
                        // "Phone Order",
                        // "--------------------------------------",
                        "21/10/2024",
                        "10:30 PM",
                        "Attended",
                        "                           ",
                        "                           ",
                        "       ",
                        "         "
                      ],
                    ];

                    final List<TableRow> dataRows = [];
                    for (int index = 0; index < rowData.length; index++) {
                      dataRows.add(
                        _buildTableRow(
                          context,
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
                          borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(10),
                              topRight: Radius.circular(10)),
                          inside:
                              BorderSide(color: Colors.transparent, width: 1),
                        ),
                        columnWidths: {
                          for (int i = 0; i < headings.length; i++)
                            i: const FixedColumnWidth(150),
                        },
                        children: [
                          _buildTableRow(context, headings, isHeading: true),
                          ...dataRows, // Data rows
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
        // Positioned(
        //   bottom: 1,
        //   right: 1,
        //   left: 1,
        //   child: Container(
        //     padding: EdgeInsets.symmetric(vertical: 8.0),
        //     color: Colors.blueGrey[50],
        //     child: Row(
        //       mainAxisAlignment: MainAxisAlignment.center,
        //       children: [
        //         // First Page Button
        //         // ElevatedButton(
        //         //   onPressed: paginationProvider.currentPage > 1
        //         //       ? () => paginationProvider.firstPage()
        //         //       : null,
        //         //   child: Text("First"),
        //         // ),

        //         // Previous Page Button
        //         IconButton(
        //           onPressed: paginationProvider.currentPage > 1
        //               ? () => paginationProvider.previousPage()
        //               : null,
        //           icon: Icon(Icons.keyboard_arrow_left),
        //         ),

        //         // Current Page Indicator
        //         Text(
        //           "Page ${paginationProvider.currentPage} / ${paginationProvider.totalPages}",
        //           style: TextStyle(fontSize: 16),
        //         ),

        //         // Next Page Button
        //         IconButton(
        //           onPressed: paginationProvider.currentPage <
        //                   paginationProvider.totalPages
        //               ? () => paginationProvider.nextPage()
        //               : null,
        //           icon: Icon(Icons.keyboard_arrow_right),
        //         ),

        //         // Last Page Button
        //         // ElevatedButton(
        //         //   onPressed:
        //         //       paginationProvider.currentPage < paginationProvider.totalPages
        //         //           ? () => paginationProvider.lastPage()
        //         //           : null,
        //         //   child: Text("Last"),
        //         // ),
        //       ],
        //     ),
        //   ),
        // ),
      ],
    );
  }
}

TableRow _buildTableRow(
  context,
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
      cell == 'MissedCall'
          ? content = Align(
              alignment: Alignment.centerLeft,
              child: Container(
                decoration: BoxDecoration(
                    color: Color.fromARGB(255, 195, 236, 255),
                    borderRadius: BorderRadius.circular(20)),
                alignment: Alignment.center,
                padding:
                    const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
                child: Text(
                  'MissedCall',
                  textAlign: TextAlign.center,
                  softWrap: false,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.poppins(
                    fontWeight: wt600,
                    fontSize: font12,
                    color: black0000,
                  ),
                ),
              ),
            )
          : cell == 'Attended'
              ? content = Align(
                  alignment: Alignment.centerLeft,
                  child: Container(
                    decoration: BoxDecoration(
                        color: Color.fromARGB(255, 180, 255, 199),
                        borderRadius: BorderRadius.circular(20)),
                    alignment: Alignment.center,
                    padding:
                        const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
                    child: Text(
                      'Attended',
                      textAlign: TextAlign.center,
                      softWrap: false,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.poppins(
                        fontWeight: wt600,
                        fontSize: font12,
                        color: black0000,
                      ),
                    ),
                  ),
                )
              : content = Container(
                  alignment: Alignment.center,
                  padding:
                      const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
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
