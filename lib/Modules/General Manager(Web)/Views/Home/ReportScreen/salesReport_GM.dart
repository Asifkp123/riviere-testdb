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

class SalesReportGM extends StatelessWidget {
  SalesReportGM({super.key});
  List<String> allColumns = [
    'Region',
    'Route',
    'Completed Orders ',
    'Cancelled Orders',
    'Phone Orders',
    'Customers',
  ];

  List<List<String>> allRows = [
    ['Dubai ', '62', '10,000', '200', '1,000', '2,500'],
    ['Abud Abi', '40', '5,000', '150', '1,000', '2,500'],
    ['Sharjah ', '40', '5,000', '150', '1,000', '2,500'],
    ['Al Ain', '40', '5,000', '150', '1,000', '2,500'],
    ['Ajman', '40', '5,000', '150', '1,000', '2,500'],
    [
      'Total',
      '',
      '222',
      '25,000',
      '800',
      '6000',
      '15,000',
    ],
    // ['Ajman', '222', '25,000', '800', '1,000', '15,000'],
  ];
  @override
  Widget build(BuildContext context) {
    return Column(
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
                  Expanded(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          Consumer<MainProvider>(
                              builder: (context, value, child) {
                            return InkWell(
                              onTap: () {
                                value.fromDateSalesGM(context);
                              },
                              child: Container(
                                width: 170,
                                height: 45,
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
                                            0, 1), // Changes position of shadow
                                      ),
                                    ]),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.calendar_month,
                                        color: grey5454, size: 20.6),
                                    SizedBox(width: 8),
                                    Text_Widget(
                                      text: value.selectedSalesFromDateGM !=
                                              null
                                          ? "${value.selectedSalesFromDateGM!.day} - ${value.selectedSalesFromDateGM!.month} - ${value.selectedSalesFromDateGM!.year}"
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
                          Consumer<MainProvider>(
                              builder: (context, value, child) {
                            return InkWell(
                              onTap: () {
                                value.toDateSalesGM(context);
                              },
                              child: Container(
                                height: 45,
                                width: 170,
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
                                            0, 1), // Changes position of shadow
                                      ),
                                    ]),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.calendar_month,
                                        color: grey5454, size: 20.6),
                                    SizedBox(width: 8),
                                    Text_Widget(
                                      text: value.selectedSalesToDateGM != null
                                          ? "${value.selectedSalesToDateGM!.day} - ${value.selectedSalesToDateGM!.month} - ${value.selectedSalesToDateGM!.year}"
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
                          Container(
                            width: 170,
                            height: 45,
                            decoration: BoxDecoration(
                                color: whiteFFFF,
                                borderRadius: BorderRadius.circular(30),
                                // border: Border.all(color: grey9B9B),
                                boxShadow: [
                                  BoxShadow(
                                    color: grey9B9B.withOpacity(0.3),
                                    spreadRadius: 0,
                                    blurRadius: 1,
                                    offset: const Offset(
                                        0, 1), // Changes position of shadow
                                  ),
                                ]),
                            child: Center(
                              child: DropDownButton_Widget(
                                borderRadius: 30,
                                borderColor: grey9B9B,
                                height: 45,
                                items: [
                                  '102',
                                  '104',
                                  '106',
                                  '206',
                                ],
                                label: 'Select Route',
                                textColor: black0000,
                              ),
                            ),
                          ),
                          sizedBoxWT12,
                          Container(
                            width: 170,
                            //   height: 45,
                            decoration: BoxDecoration(
                                color: whiteFFFF,
                                borderRadius: BorderRadius.circular(25),
                                // border: Border.all(color: grey9B9B),
                                boxShadow: [
                                  BoxShadow(
                                    color: grey9B9B.withOpacity(0.3),
                                    spreadRadius: 0,
                                    blurRadius: 1,
                                    offset: const Offset(
                                        0, 1), // Changes position of shadow
                                  ),
                                ]),
                            child: Center(
                              child: DropDownButton_Widget(
                                borderColor: grey9B9B,
                                borderRadius: 30,
                                height: 45,
                                items: [
                                  'Five Gallon Bottle',
                                  '200 ml x 1 Carton',
                                  '330 ml x 24 Pcs',
                                  '500 ml x 24 Pcs',
                                  '1.5 Ltr x 12 Pcs',
                                  'Hot & Cool Dispenser',
                                  'Mini Water Dispenser',
                                  'Manual Pump',
                                  'Bottle Rank',
                                  'Tissue 1*5 150 double ply',
                                ],
                                label: 'Select Product',
                                textColor: black0000,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  sizedBoxWT12,
                  Container(
                    height: 45,
                    width: 154,
                    padding: EdgeInsets.symmetric(
                      vertical: 9.5,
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
                  sizedBoxWT12,
                  Container(
                    height: 45,
                    width: 45,
                    decoration: BoxDecoration(
                      border: Border.all(color: grey9B9B),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: greyDADA,
                          blurRadius: 1,
                          offset: Offset(0, 1),
                        ),
                      ],
                    ),
                    child: CircleAvatar(
                      backgroundColor: whiteFFFF,
                      radius: 23,
                      child: IconButton(
                          onPressed: () {},
                          icon: Icon(
                            CupertinoIcons.restart,
                            color: black0000,
                          )),
                    ),
                  ),
                  sizedBoxWT12,
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: blue3F9D,
                      fixedSize: Size(
                        200,
                        45,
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
                  fontSize: 16,
                  fontWeight: wt600,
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
                      text: 'SL', fontSize: font14, fontweight: wt600),
                ),
                ...columns.map((column) {
                  return DataColumn(
                    label: Text_Widget(
                        text: column, fontSize: font14, fontweight: wt600),
                  );
                }),
              ],
              rows: List.generate(
                rows.length,
                (index) {
                  // Check if the first cell is "Total"
                  if (rows[index][0] == 'Total') {
                    return DataRow(
                      color: MaterialStateProperty.all(
                        const Color(0xffEBEBEB), // Fixed color for "Total" row
                      ),
                      cells: [
                        DataCell(Text_Widget(
                          text: 'Total',
                          fontSize: font14,
                        )),
                        ...rows[index].sublist(1).asMap().entries.map((entry) {
                          final cell = entry.value;
                          final columnIndex = entry.key + 1;
                          return DataCell(
                            Text_Widget(
                              text: cell,
                              fontSize: font14,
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
                        fontSize: font14,
                      )),
                      ...rows[index].asMap().entries.map((entry) {
                        final cell = entry.value;
                        final columnIndex = entry.key;
                        return DataCell(
                          Text_Widget(
                            text: cell,
                            fontSize: font14,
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
