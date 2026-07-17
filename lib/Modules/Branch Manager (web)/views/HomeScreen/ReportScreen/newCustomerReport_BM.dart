import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Providers/MainProvider.dart';
import '../../../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';

class NewCustomerReportBm extends StatelessWidget {
  NewCustomerReportBm({super.key});
  List<String> allColumns = [
    'Region',
    'Route',
    'Customer Name ',
    'Customer ID',
    'Joined Date',
    'Sales Executive ',
    'Initial Bottles',
    'DSR Bottles',
    'This Week',
    'Last Week',
    '2nd Last Week',
  ];

  List<List<String>> allRows = [
    [
      'Dubai ',
      '62',
      'Zayd Al Fadl',
      'j548264',
      '08/12/2024',
      'Rahman KP',
      '2',
      '2',
      '2',
      '2',
      '2',
    ],
    [
      'Abud Abi',
      '40',
      'Zayd Al Fadl',
      'j548264',
      '08/12/2024',
      'Rahman KP',
      '2',
      '2',
      '2',
      '2',
      '2',
    ],
    [
      'Sharjah ',
      '40',
      'Zayd Al Fadl',
      'j548264',
      '08/12/2024',
      'Rahman KP',
      '2',
      '2',
      '2',
      '2',
      '2',
    ],
    [
      'Al Ain',
      '40',
      'Zayd Al Fadl',
      'j548264',
      '08/12/2024',
      'Rahman KP',
      '2',
      '2',
      '2',
      '2',
      '2',
    ],
    [
      'Ajman',
      '40',
      'Zayd Al Fadl',
      'j548264',
      '08/12/2024',
      'Rahman KP',
      '2',
      '2',
      '2',
      '2',
      '2',
    ],
    [
      'Ajman',
      '222',
      'Zayd Al Fadl',
      'j548264',
      '08/12/2024',
      'Rahman KP',
      '2',
      '2',
      '2',
      '2',
      '2',
    ],
    ['Total', '', '', '', '', '400', '652', '', '', '', '', ''],
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              // margin:EdgeInsets.symmetric(horizontal: 30,vertical: 10),
              // padding:   EdgeInsets.all(16),
              // decoration: BoxDecoration(
              //     color: whiteFFFF,
              //     borderRadius: BorderRadius.circular(12),
              //     border: Border.all(color: whiteEBEB)),
              child: Column(
                children: [
                  Row(
                    children: [
                      Consumer<MainProvider>(builder: (context, value, child) {
                        return Expanded(
                          child: Container(
                            height: 37.8,
                            decoration: BoxDecoration(
                                color: whiteFFFF,
                                borderRadius: BorderRadius.circular(25),
                                border: Border.all(color: grey9B9B),
                                boxShadow: [
                                  BoxShadow(
                                    color: grey9B9B.withOpacity(0.3),
                                    spreadRadius: 0,
                                    blurRadius: 1,
                                    offset: const Offset(
                                        1, 3), // Changes position of shadow
                                  ),
                                ]),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                IconButton(
                                    onPressed: () {
                                      value.fromDateReport(context);
                                    },
                                    icon: Icon(Icons.calendar_month,
                                        color: grey5454, size: 20.6)),
                                SizedBox(width: 8),
                                Text_Widget(
                                  text: value.selectedReportFromDate != null
                                      ? "${value.selectedReportFromDate!.day} - ${value.selectedReportFromDate!.month} - ${value.selectedReportFromDate!.year}"
                                      : "From date",
                                  color: grey5454,
                                  fontSize: 14,
                                  fontweight: FontWeight.w500,
                                )
                              ],
                            ),
                          ),
                        );
                      }),
                      sizedBoxWT12,
                      Consumer<MainProvider>(builder: (context, value, child) {
                        return Expanded(
                          child: Container(
                            height: 37.8,
                            decoration: BoxDecoration(
                                color: whiteFFFF,
                                borderRadius: BorderRadius.circular(25),
                                border: Border.all(color: grey9B9B),
                                boxShadow: [
                                  BoxShadow(
                                    color: grey9B9B.withOpacity(0.3),
                                    spreadRadius: 0,
                                    blurRadius: 1,
                                    offset: const Offset(
                                        1, 3), // Changes position of shadow
                                  ),
                                ]),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                IconButton(
                                    onPressed: () {
                                      value.toDateReport(context);
                                    },
                                    icon: Icon(Icons.calendar_month,
                                        color: grey5454, size: 20.6)),
                                SizedBox(width: 8),
                                Text_Widget(
                                  text: value.selectedReportToDate != null
                                      ? "${value.selectedReportToDate!.day} - ${value.selectedReportToDate!.month} - ${value.selectedReportToDate!.year}"
                                      : "To date",
                                  color: grey5454,
                                  fontSize: 14,
                                  fontweight: FontWeight.w500,
                                )
                              ],
                            ),
                          ),
                        );
                      }),
                      sizedBoxWT12,
                      Expanded(
                          child: Container(
                        height: 37.8,
                        decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(25),
                            border: Border.all(color: grey9B9B),
                            boxShadow: [
                              BoxShadow(
                                color: grey9B9B.withOpacity(0.3),
                                spreadRadius: 0,
                                blurRadius: 1,
                                offset: const Offset(
                                    1, 3), // Changes position of shadow
                              ),
                            ]),
                        child: DropDownButton_Widget(
                          height: 35,
                          items: [
                            '102',
                            '104',
                            '106',
                            '206',
                          ],
                          label: 'Select Route',
                          textColor: black0000,
                        ),
                      )),
                      sizedBoxWT12,
                      Expanded(
                          child: Container(
                        height: 37.8,
                        decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(25),
                            border: Border.all(color: grey9B9B),
                            boxShadow: [
                              BoxShadow(
                                color: grey9B9B.withOpacity(0.3),
                                spreadRadius: 0,
                                blurRadius: 1,
                                offset: const Offset(
                                    1, 3), // Changes position of shadow
                              ),
                            ]),
                        child: DropDownButton_Widget(
                          height: 35,
                          items: [
                            'Recidence Customer',
                            'B',
                            'C',
                            'D',
                          ],
                          label: 'Customer Type',
                          textColor: black0000,
                        ),
                      )),
                      Expanded(
                        child: Container(
                          width: 154,
                          padding: EdgeInsets.symmetric(
                            vertical: 8.5,
                          ),
                          margin: EdgeInsets.symmetric(horizontal: 8),
                          decoration: BoxDecoration(
                            color: blue3F9D, // Background color
                            borderRadius:
                                BorderRadius.circular(28), // Rounded corners
                            boxShadow: [
                              BoxShadow(
                                color: greyDADA,
                                blurRadius: 1,
                                offset: Offset(0, 1),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.search_outlined,
                                  color: whiteFFFF), // Location icon
                              SizedBox(width: 8),
                              Text_Widget(
                                text: 'Search',
                                fontSize: font14,
                                color: whiteFFFF,
                              )
                            ],
                          ),
                        ),
                      ),
                      sizedBoxWT12,
                      CircleAvatar(
                        backgroundColor: blue3F9D,
                        radius: 22,
                        child: IconButton(
                            onPressed: () {},
                            icon: Icon(
                              CupertinoIcons.restart,
                              color: whiteFFFF,
                            )),
                      ),
                      sizedBoxWT12,
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: blue3F9D,
                          fixedSize: Size(
                            200,
                            37.9,
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              'assets/web/icons/downloadicon.png',
                              width: 24.0,
                              height: 24.0,
                            ),
                            sizedBoxWT8,
                            Text_Widget(
                              text: 'Download',
                              fontSize: font16,
                              fontweight: wt500,
                              color: whiteFFFF,
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                  sizedBoxHT18,
                  Padding(
                    padding: const EdgeInsets.only(top: 16),
                    child: _buildDataTable(allColumns, allRows, context),
                  ),
                  // Pagination
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: _buildPagination(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDataTable(
      List<String> columns, List<List<String>> rows, BuildContext context) {
    final double tableWidth = MediaQuery.of(context).size.width - 32;

    return SizedBox(
      width: double.infinity,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: ConstrainedBox(
          constraints: BoxConstraints(minWidth: tableWidth),
          child: Theme(
            data: Theme.of(context).copyWith(
              dataTableTheme: DataTableThemeData(
                headingTextStyle: TextStyle(
                  fontSize: font16,
                  fontWeight: wt500,
                  // color: Colors.white,
                ),
                dataTextStyle: const TextStyle(fontSize: 14),
                horizontalMargin: 12,
                columnSpacing: 20,
                dividerThickness: 0.5,
                headingRowColor: MaterialStateProperty.all(blueF3FF),
              ),
            ),
            child: DataTable(
              border: TableBorder.all(
                color: Colors.white,
                width: 1.5,
              ),
              decoration: const BoxDecoration(
                color: Colors.white,
              ),
              columns: [
                DataColumn(
                  label: Text_Widget(
                    text: 'SL',
                    color: black0000,
                    fontSize: font16,
                    fontweight: wt500,
                  ),
                ),
                ...columns.map((column) {
                  if (column == 'Joined Date' ||
                      column == 'DSR Bottles' ||
                      column == 'Initial Bottles' ||
                      column == 'This Week' ||
                      column == 'Last Week' ||
                      column == '2nd Last Week') {
                    return DataColumn(
                      label: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(column,
                              style: GoogleFonts.poppins(
                                textStyle: TextStyle(
                                    color: black0000,
                                    fontSize: font16,
                                    fontWeight: wt500),
                              )),
                          IconButton(
                            icon: Icon(
                              CupertinoIcons.sort_down,
                              color: black0000,
                              size: 20,
                            ),
                            onPressed: () {
                              // Add your filter action here
                              print('Filter for $column');
                            },
                          ),
                        ],
                      ),
                    );
                  } else {
                    return DataColumn(
                      label: Text_Widget(
                        text: column,
                        color: black0000,
                        fontSize: 16,
                        fontweight: wt500,
                      ),
                    );
                  }
                }).toList(),
              ],
              rows: List.generate(
                rows.length,
                (index) {
                  // Check if the first cell is "Total"
                  if (rows[index][0] == 'Total') {
                    return DataRow(
                      color: MaterialStateProperty.all(whiteFFFF),
                      cells: [
                        DataCell(Text_Widget(
                          text: 'Total',
                          color: black0000,
                          fontSize: font16,
                        )),
                        ...rows[index].sublist(1).asMap().entries.map((entry) {
                          final cell = entry.value;
                          final columnIndex = entry.key + 1;
                          return DataCell(
                            Text_Widget(
                              text: cell,
                              color: black0000,
                              fontSize: font16,
                            ),
                          );
                        }).toList(),
                      ],
                    );
                  }

                  // Normal rows with SL number
                  return DataRow(
                    color: MaterialStateProperty.all(whiteFFFF),
                    cells: [
                      DataCell(Text_Widget(
                        text: '${index + 1}',
                        color: black0000,
                        fontSize: font16,
                      )),
                      ...rows[index].asMap().entries.map((entry) {
                        final cell = entry.value;
                        final columnIndex = entry.key;
                        return DataCell(
                          Text_Widget(
                            text: cell,
                            color: black0000,
                            fontSize: font16,
                          ),
                        );
                      }).toList(),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPagination() {
    return Container(
      decoration: const BoxDecoration(
        color: whiteFFFF,
        boxShadow: [
          BoxShadow(
            color: Color(0x1F000000),
            offset: Offset(0, -1),
            blurRadius: 16.6,
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton(
            icon: const Icon(Icons.chevron_left),
            onPressed: () {},
            color: Colors.grey,
          ),
          for (int i = 1; i <= 5; i++)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: TextButton(
                onPressed: () {},
                child: Text(
                  '$i',
                  style: TextStyle(
                    color: i == 1 ? const Color(0xFF3F9DE0) : Colors.grey,
                  ),
                ),
              ),
            ),
          const Text('...', style: TextStyle(color: Colors.grey)),
          TextButton(
            onPressed: () {},
            child: const Text('35', style: TextStyle(color: Colors.grey)),
          ),
          IconButton(
            icon: const Icon(Icons.chevron_right),
            onPressed: () {},
            color: Colors.grey,
          ),
        ],
      ),
    );
  }
}
