import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:flutter/cupertino.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Controllers/generalcontroller.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../SalesManager/Widgets/custom_autocomplete_search.dart';
import 'CustomAutoComplete_GM.dart';
import 'RegionWidget.dart';

class NewCustomerScreen_Gm extends StatelessWidget {
  NewCustomerScreen_Gm({super.key});
  List<String> generateRoutes() {
    return List.generate(
      55,
      (index) => 'Route-${101 + index}',
    );
  }

  List<String> allColumns = [
    'Route',
    'Customer',
    'Joined Date',
    'Sales Executive',
    'Initial Bottles',
    'DSR Bottles',
    'This Week',
    'Last Week',
    '2nd Last week'
  ];
  List<List<String>> allRows = [
    [
      '109',
      'Muhammed AI Waris',
      '08/12/2024',
      'Rahman KP',
      '2',
      '2',
      '2',
      '2',
      '2',
    ],
    ['109', 'Faris KP', '08/12/2024/', 'Muhammed RC', '2', '2', '2', '2', '2'],
    ['108', 'Rahman TH', '07/12/2024', 'Mustafa', '2', '2', '2', '2', '2'],
    ['108', 'Mustafa', '07/12/2024', 'Faris KP', '2', '2', '2', '2', '2'],
    [
      '109',
      'Muhammed AI Waris',
      '08/12/2024',
      'Rahman KP',
      '2',
      '2',
      '2',
      '2',
      '2'
    ],
    ['109', 'Faris KP', '08/12/2024/', 'Muhammed RC', '2', '2', '2', '2', '2'],
    ['108', 'Rahman TH', '07/12/2024', 'Mustafa', '2', '2', '2', '2', '2'],
    ['108', 'Mustafa', '07/12/2024', 'Faris KP', '2', '2', '2', '2', '2'],
    [
      '109',
      'Muhammed AI Waris',
      '08/12/2024',
      'Rahman KP',
      '2',
      '2',
      '2',
      '2',
      '2'
    ],
    [
      '109',
      'Faris KP',
      '08/12/2024/',
      'Muhammed RC',
      '2',
      '2',
      '2',
      '2',
      '2',
    ],
    ['108', 'Rahman TH', '07/12/2024', 'Mustafa', '2', '2', '2', '2', '2'],
    ['108', 'Mustafa', '07/12/2024', 'Faris KP', '2', '2', '2', '2', '2'],
    ['108', 'Mustafa', '07/12/2024', 'Faris KP', '2', '2', '2', '2', '2'],
  ];

  Widget _buildDataTableForGm(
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
                headingTextStyle: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
                dataTextStyle: const TextStyle(fontSize: 14),
                horizontalMargin: 12,
                columnSpacing: 20,
                dividerThickness: 0.5,
                headingRowColor: MaterialStateProperty.all(blue8ED0),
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
                ...columns.map((column) {
                  Widget label = Text(
                    column,
                    style: const TextStyle(
                      color: whiteFFFF,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  );

                  // Check if we need to add the sort icon
                  if ([
                    'Joined Date',
                    'Initial Bottles',
                    'DSR Bottles',
                    'This Week',
                    'Last Week',
                    '2nd Last week'
                  ].contains(column)) {
                    label = Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        label,
                        sizedBoxWT10, // Add spacing between text and icon
                        Image.asset(
                          'assets/icons/sortIcon.png',
                          height: 16, // Adjust icon size as needed
                          width: 16,
                        ),
                      ],
                    );
                  }

                  return DataColumn(
                    label: label,
                  );
                }),
              ],
              rows: List.generate(
                rows.length,
                (index) {
                  return DataRow(
                    color: MaterialStateProperty.all(
                      index.isEven ? Colors.white : whiteF5F5,
                    ),
                    cells: [
                      ...rows[index].asMap().entries.map((entry) {
                        final cell = entry.value;
                        final columnIndex = entry.key;
                        return DataCell(
                          Text(
                            cell,
                            textAlign: _isAlignedRight(columnIndex, columns)
                                ? TextAlign.end
                                : TextAlign.start,
                            style: const TextStyle(
                              color: black2129,
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                            ),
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

  bool _isAlignedRight(int columnIndex, List<String> columns) {
    // Define the columns to align to the right
    final alignedColumns = [
      'Initial Bottles',
      'DSR Bottles',
      'This Week',
      'Last Week',
      '2nd Last week'
    ];
    if (columnIndex < columns.length) {
      return alignedColumns.contains(columns[columnIndex]);
    }
    return false;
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

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
            child: Consumer<GeneralProvider>(
              builder: (context, salesPro, child) {
                return Padding(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      sizedBoxHT10,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Expanded(
                              child: RegionSelectionForNewCustomerGM("All", 0)),
                          Expanded(
                              child:
                                  RegionSelectionForNewCustomerGM("Dubai", 1)),
                          Expanded(
                              child: RegionSelectionForNewCustomerGM(
                                  "Abu Dhabi", 2)),
                          Expanded(
                              child:
                                  RegionSelectionForNewCustomerGM("Al Ain", 3)),
                          Expanded(
                              child: RegionSelectionForNewCustomerGM(
                                  "Sharjah", 4)),
                          Expanded(
                              child:
                                  RegionSelectionForNewCustomerGM("Ajman", 5)),
                        ],
                      ),
                      sizedBoxHT20,
                      Row(
                        children: [
                          Expanded(
                            child: InkWell(
                              onTap: () {
                                salesPro.selectFromDatee(context);
                              },
                              child: Container(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 12),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: Colors.white,
                                  border: Border.all(color: Colors.grey),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.calendar_month,
                                      color: black5454,
                                      size: 24,
                                    ),
                                    SizedBox(width: 5),
                                    Text(
                                      "From Date",
                                      style: TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w600,
                                          color: black5454),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: 16.0),
                          Expanded(
                            child: InkWell(
                              onTap: () {
                                salesPro.selectToDatee(context);
                              },
                              child: Container(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 12),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: Colors.white,
                                  border: Border.all(color: Colors.grey),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.calendar_month,
                                      color: black5454,
                                      size: 24,
                                    ),
                                    SizedBox(width: 5),
                                    Text(
                                      "To Date",
                                      style: TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w600,
                                          color: black5454),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: 16.0),
                          Expanded(
                            child: CustomAutocomplete_GM(
                              showTitle: false,
                              title: "",
                              hintText: "Route 109",
                              hintTextWeight: FontWeight.w600,
                              hintTextSize: 16,
                              hintTextColor: black5454,
                              options: const [
                                '101',
                                '102',
                                '103',
                                '104',
                                '105',
                                '106',
                                '109'
                              ],
                              onSelected: (String selection) {},
                              borderRadius: 12,
                              borderColor: grey,
                            ),
                          ),
                          SizedBox(width: 16.0),
                          Expanded(
                            child: CustomAutocomplete_GM(
                              showTitle: false,
                              title: "",
                              hintText: "Sales Executive",
                              hintTextWeight: FontWeight.w600,
                              hintTextSize: 16,
                              hintTextColor: black5454,
                              options: const [
                                "Sales Executive",
                                "Sales Men",
                                "Sales Driver"
                              ],
                              onSelected: (String selection) {},
                              borderRadius: 12,
                              borderColor: grey,
                            ),
                          ),
                          SizedBox(
                              width:
                                  16.0), // Added spacing between Sales Executive and Search
                          Expanded(
                            child: Container(
                              height: 50,
                              decoration: BoxDecoration(
                                color: const Color(0xFF2C3F9D),
                                borderRadius: BorderRadius.circular(8.0),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.1),
                                    blurRadius: 4.0,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: Row(
                                children: [
                                  const Padding(
                                    padding: EdgeInsets.only(left: 16.0),
                                    child: Icon(
                                      Icons.search,
                                      color: Colors.white,
                                      size: 24.0,
                                    ),
                                  ),
                                  Expanded(
                                    child: TextField(
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 16.0,
                                      ),
                                      decoration: InputDecoration(
                                        hintText: 'Search',
                                        hintStyle: TextStyle(
                                          color: Colors.white.withOpacity(0.7),
                                          fontSize: 16.0,
                                        ),
                                        border: InputBorder.none,
                                        contentPadding: EdgeInsets.symmetric(
                                            horizontal: 12.0),
                                      ),
                                      onChanged: (value) {
                                        // Add your search logic here
                                        // print('Search query: $value');
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          )
                        ],
                      ),

                      sizedBoxHT20,
                      // Data Table
                      _buildDataTableForGm(allColumns, allRows, context),
                      // Pagination
                      Padding(
                        padding: EdgeInsets.all(16),
                        child: _buildPagination(),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class RegionWidget {}
