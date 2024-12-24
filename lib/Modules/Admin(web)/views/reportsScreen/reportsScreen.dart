import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_web_controller.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/homePage.dart/widgets/customDropDouwnButton.dart';
import 'package:riviere/Modules/SalesManager/Widgets/custom_autocomplete_search.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class ReportsScreen extends StatelessWidget {
  ReportsScreen({super.key});

  List<String> generateRoutes() {
    return List.generate(
      55,
      (index) => 'Route-${101 + index}',
    );
  }

  List<String> allColumns = [
    'Region Routs',
    'Completed Orders',
    'Cancelled Orders',
    'Phone Orders',
    'Customers'
  ];
  List<List<String>> allRows = [
    ['10:30 AM', 'Production Unit DXB', '100', '', '1485'],
    ['10:30 AM', 'Production Unit AUH', '80', '', '1385'],
    ['10:30 AM', 'Production Unit AUH', '', '50', '1385'],
    ['10:30 AM', 'Production Unit DXB', '100', '', '1485'],
    ['10:30 AM', 'Production Unit AUH', '80', '', '1385'],
    ['10:30 AM', 'Production Unit AUH', '', '50', '1385'],
    ['10:30 AM', 'Production Unit AUH', '', '50', '1385'],
    ['10:30 AM', 'Production Unit AUH', '', '50', '1385'],
    ['10:30 AM', 'Production Unit AUH', '', '50', '1385'],
  ];
  List<String> inventoryInColumns = [
    'Region',
    'Route',
    'Customer Name',
    'Customer ID',
    'Joined Date',
    'Sales Executive',
    'Initial Bottle',
    'DSR Bottle',
    'This Week',
    'Last Week',
    '2nd Last Week',
  ];
  List<List<String>> inventoryInRows = [
    [
      '30/09/2024',
      '10:30 AM',
      'Production Unit DXB',
      '100',
      '1485',
      '',
      '',
      '',
      '',
      '',
      ''
    ],
    [
      '30/09/2024',
      '10:30 AM',
      'Production Unit AUH',
      '80',
      '1385',
      '',
      '',
      '',
      '',
      '',
      ''
    ],
    [
      '30/09/2024',
      '10:30 AM',
      'Production Unit AUH',
      '',
      '1385',
      '',
      '',
      '',
      '',
      '',
      ''
    ],
    [
      '30/09/2024',
      '10:30 AM',
      'Production Unit DXB',
      '100',
      '1485',
      '',
      '',
      '',
      '',
      '',
      ''
    ],
    [
      '30/09/2024',
      '10:30 AM',
      'Production Unit DXB',
      '100',
      '1485',
      '',
      '',
      '',
      '',
      '',
      ''
    ],
    [
      '30/09/2024',
      '10:30 AM',
      'Production Unit DXB',
      '100',
      '1485',
      '',
      '',
      '',
      '',
      '',
      ''
    ],
    [
      '30/09/2024',
      '10:30 AM',
      'Production Unit DXB',
      '100',
      '1485',
      '',
      '',
      '',
      '',
      '',
      ''
    ],
    [
      '30/09/2024',
      '10:30 AM',
      'Production Unit DXB',
      '100',
      '1485',
      '',
      '',
      '',
      '',
      '',
      ''
    ],
    [
      '30/09/2024',
      '10:30 AM',
      'Production Unit DXB',
      '100',
      '1485',
      '',
      '',
      '',
      '',
      '',
      ''
    ],
  ];
  List<String> inventoryOutColumns = [
    'Product',
    'Product Type',
    'Complaints',
    'Complaint Brief',
    'Customer Type',
    'Customer',
    'Customer ID',
    'Region',
    'Route',
    'Salesman',
    'Picked Up Date',
    'Pending Date',
    'In Progressed Date',
    'Postponed Date',
    'Serviced Date',
    'Remark',
    'Service Charge',
    'Returned Date',
    'Completed Date'
  ];
  List<List<String>> inventoryOutRows = [
    [
      '30/09/2024',
      '10:30 AM',
      'Production Unit DXB',
      '50',
      '753',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      ''
    ],
    [
      '30/09/2024',
      '10:30 AM',
      'Production Unit AUH',
      '80',
      '1385',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      ''
    ],
    [
      '30/09/2024',
      '10:30 AM',
      'Production Unit AUH',
      '',
      '1385',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      ''
    ],
    [
      '30/09/2024',
      '10:30 AM',
      'Production Unit DXB',
      '100',
      '1485',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      ''
    ],
    [
      '30/09/2024',
      '10:30 AM',
      'Production Unit DXB',
      '100',
      '1485',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      ''
    ],
    [
      '30/09/2024',
      '10:30 AM',
      'Production Unit DXB',
      '100',
      '1485',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      ''
    ],
    [
      '30/09/2024',
      '10:30 AM',
      'Production Unit DXB',
      '100',
      '1485',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      ''
    ],
    [
      '30/09/2024',
      '10:30 AM',
      'Production Unit DXB',
      '100',
      '1485',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      ''
    ],
    [
      '30/09/2024',
      '10:30 AM',
      'Production Unit DXB',
      '100',
      '1485',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      ''
    ],
    [
      '30/09/2024',
      '10:30 AM',
      'Production Unit DXB',
      '100',
      '1485',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      ''
    ],
    [
      '30/09/2024',
      '10:30 AM',
      'Production Unit DXB',
      '100',
      '1485',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      '',
      ''
    ],
  ];
  List<String> routeColumns = [
    'Region',
    'Routs',
    'Customer Type',
    'Customer Name',
    'Customer ID',
    'Mobile Number',
    'Ticket Raised Date',
    'Complaint Category',
    'Complaints',
    'Status',
  ];
  List<List<String>> routeRows = [
    ['30/09/2024', '08:00 AM', 'Route-121', '200', '', '2420', '', '', '', ''],
    [
      '30/09/2024',
      '10:30 AM',
      'Production Unit AUH',
      '80',
      '40',
      '1385',
      '',
      '',
      '',
      ''
    ],
    [
      '30/09/2024',
      '10:30 AM',
      'Production Unit AUH',
      '',
      '20',
      '1385',
      '',
      '',
      '',
      ''
    ],
    [
      '30/09/2024',
      '10:30 AM',
      'Production Unit DXB',
      '100',
      '40',
      '1485',
      '',
      '',
      '',
      ''
    ],
    [
      '30/09/2024',
      '10:30 AM',
      'Production Unit DXB',
      '100',
      '40',
      '1485',
      '',
      '',
      '',
      ''
    ],
    [
      '30/09/2024',
      '10:30 AM',
      'Production Unit DXB',
      '100',
      '40',
      '1485',
      '',
      '',
      '',
      ''
    ],
    [
      '30/09/2024',
      '10:30 AM',
      'Production Unit DXB',
      '100',
      '40',
      '1485',
      '',
      '',
      '',
      ''
    ],
    [
      '30/09/2024',
      '10:30 AM',
      'Production Unit DXB',
      '100',
      '40',
      '1485',
      '',
      '',
      '',
      ''
    ],
    [
      '30/09/2024',
      '10:30 AM',
      'Production Unit DXB',
      '100',
      '40',
      '1485',
      '',
      '',
      '',
      ''
    ],
  ];

  List<String> wareHouseColumns = [
    'Product',
    'Serial Number',
    'Region',
    'Route',
    'Customer Type',
    'Customer',
    'Customer ID',
    'Phone Number',
    'Delivered Date'
  ];
  List<List<String>> wareHouseRows = [
    ['30/09/2024', '08:00 AM', 'Dubai', '200', '', '2420', '', '', ''],
    ['30/09/2024', '10:30 AM', 'Sharjah', '80', '40', '1385', '', '', ''],
    ['30/09/2024', '10:30 AM', 'Al Ain', '', '20', '1385', '', '', ''],
    ['30/09/2024', '10:30 AM', 'Al Ain', '', '20', '1385', '', '', ''],
    ['30/09/2024', '10:30 AM', 'Al Ain', '', '20', '1385', '', '', ''],
    ['30/09/2024', '10:30 AM', 'Al Ain', '', '20', '1385', '', '', ''],
    ['30/09/2024', '10:30 AM', 'Al Ain', '', '20', '1385', '', '', ''],
    ['30/09/2024', '10:30 AM', 'Al Ain', '', '20', '1385', '', '', ''],
    ['30/09/2024', '10:30 AM', 'Al Ain', '100', '40', '1485', '', '', ''],
  ];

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
                headingTextStyle: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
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
                const DataColumn(
                  label: Text(
                    'SL',
                    style: TextStyle(
                        color: black1111,
                        fontSize: 14,
                        fontWeight: FontWeight.w600),
                  ),
                ),
                ...columns.map((column) => DataColumn(
                      label: Text(
                        column,
                        style: const TextStyle(
                            color: black1111,
                            fontSize: 14,
                            fontWeight: FontWeight.w600),
                      ),
                    )),
              ],
              rows: List.generate(
                rows.length,
                (index) => DataRow(
                  color: MaterialStateProperty.all(
                    index.isEven ? Colors.white : whiteF5F5,
                  ),
                  cells: [
                    DataCell(Text(
                      '${index + 1}',
                      style: const TextStyle(
                          color: Color(0xFF545454),
                          fontSize: 14,
                          fontWeight: FontWeight.w600),
                    )),
                    ...rows[index].map((cell) => DataCell(Text(
                          cell,
                          style: const TextStyle(
                              color: Color(0xFF545454),
                              fontSize: 14,
                              fontWeight: FontWeight.w600),
                        ))),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _getTableForFilter(String filter, BuildContext context) {
    switch (filter) {
      case 'Sales':
        return _buildDataTable(allColumns, allRows, context);
      case 'New Customer':
        return _buildDataTable(inventoryInColumns, inventoryInRows, context);
      case 'Service':
        return _buildDataTable(inventoryOutColumns, inventoryOutRows, context);
      case 'Complaints':
        return _buildDataTable(routeColumns, routeRows, context);
      case 'Product Tracking':
        return _buildDataTable(wareHouseColumns, wareHouseRows, context);
      default:
        return _buildDataTable(allColumns, allRows, context);
    }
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
    final homeProvider = Provider.of<AdminControllerTwo>(context);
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
            child: Consumer<AdminWebController>(
              builder: (context, filterProvider, child) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      padding:
                          EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.1),
                            spreadRadius: 1,
                            blurRadius: 2,
                            offset: const Offset(
                                0, 4), // changes position of shadow
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text_Widget(
                            text: "Coupon",
                            fontSize: 22,
                            fontweight: wt500,
                          ),
                        ],
                      ),
                    ),
                    sizedBoxHT10,
                    // Filter Chips
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        width: MediaQuery.of(context).size.width - 32,
                        child: Row(
                          children: [
                            'Sales',
                            'New Customer',
                            'Service',
                            'Complaints',
                            'Product Tracking'
                          ].map((filter) {
                            return Expanded(
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 4),
                                child: InkWell(
                                  onTap: () {
                                    filterProvider.setSelectedFilter(filter);
                                  },
                                  child: Container(
                                    height: 45,
                                    padding: const EdgeInsets.only(
                                        top: 8, bottom: 8, left: 16, right: 16),
                                    decoration: BoxDecoration(
                                      color: filterProvider.selectedFilter ==
                                              filter
                                          ? const Color(0xFF3F9DE0)
                                          : Colors.white,
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withOpacity(0.2),
                                          blurRadius: 6,
                                          spreadRadius: -0.25,
                                          offset: const Offset(0, 4),
                                        ),
                                      ],
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Text(
                                          filter,
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            color:
                                                filterProvider.selectedFilter ==
                                                        filter
                                                    ? Colors.white
                                                    : Colors.black,
                                            fontSize: 14,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Row(
                        children: [
                          Expanded(
                            flex: 14,
                            child: Row(
                              children: [
                                Expanded(
                                  flex: 1,
                                  child: InkWell(
                                    onTap: () {
                                      homeProvider.selectFromDate(context);
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 12),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(30),
                                        color: Colors
                                            .white, // Replace with your actual color
                                        border: Border.all(
                                            color: Colors
                                                .grey), // Replace with your actual color
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Icon(
                                            Icons.calendar_month,
                                            color: grey5454,
                                            size: 24,
                                          ),
                                          SizedBox(width: 5),
                                          Text(
                                            homeProvider
                                                .formattedSelectedFromDate,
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
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 12),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(30),
                                        color: Colors
                                            .white, // Replace with your actual color
                                        border: Border.all(
                                            color: Colors
                                                .grey), // Replace with your actual color
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Icon(
                                            Icons.calendar_month,
                                            color: grey5454,
                                            size: 24,
                                          ),
                                          SizedBox(width: 5),
                                          Text(
                                            homeProvider
                                                .formattedSelectedToDate,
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
                                    child: CustomAutocomplete(
                                      showTitle: false,
                                      title: "",
                                      hintText: "Select Route",
                                      options: const [
                                        '101',
                                        '102',
                                        '103',
                                        '104',
                                        '105',
                                        '106'
                                      ],
                                      onSelected: (String selection) {},
                                      borderRadius: 30,
                                      borderColor: grey,
                                    )),
                                SizedBox(width: 16.0),
                                Expanded(
                                    flex: 1,
                                    child: DropdownButtonExample(
                                      options: [
                                        'Selected Product',
                                        'All',
                                        'Pet Bottles',
                                        'Five Gallon',
                                        'Hot & Cool Dispenser',
                                        'Bottle Rack',
                                        'Manual Pump',
                                        'Tissue',
                                        'Mini Water Dispenser'
                                      ],
                                      initialValue: 'Selected Product',
                                    )),
                              ],
                            ),
                          ),

                          SizedBox(width: 10.0),
                          // Expanded(flex: 2, child: SizedBox()),
                          Expanded(
                            flex: 2,
                            child: Row(
                              children: [
                                Expanded(
                                  flex: 3,
                                  child: Container(
                                    padding: EdgeInsets.symmetric(vertical: 12),
                                    decoration: BoxDecoration(
                                        color: blue3F9D,
                                        borderRadius:
                                            BorderRadius.circular(27)),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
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
                                const SizedBox(width: 10.0),
                                Container(
                                    height: 50,
                                    width: 50,
                                    padding: EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                      border: Border.all(color: grey),
                                      shape: BoxShape.circle,
                                    ),
                                    child: Center(
                                      child: Icon(
                                        Icons.replay,
                                        size: 30,
                                        color: black0000,
                                      ),
                                    )),
                              ],
                            ),
                          ),
                          sizedBoxWT10,
                          Expanded(
                            flex: 2,
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                  vertical: 12, horizontal: 30),
                              decoration: BoxDecoration(
                                  color: blue3F9D,
                                  borderRadius: BorderRadius.circular(27)),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.search,
                                    color: whiteFFFF,
                                  ),
                                  sizedBoxWT5,
                                  Text_Widget(
                                    text: 'Download',
                                    fontSize: 15,
                                    fontweight: FontWeight.w500,
                                    color: whiteF4F4,
                                  )
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    sizedBoxHT10,

                    // Data Table
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: _getTableForFilter(
                          filterProvider.selectedFilter, context),
                    ),
                    // Pagination
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: _buildPagination(),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDateField(String label, bool isFromDate, BuildContext context) {
    return GestureDetector(
      onTap: () async {
        DateTime? selectedDate = await showDatePicker(
          context: context,
          initialDate: DateTime.now(),
          firstDate: DateTime(2000),
          lastDate: DateTime(2100),
        );

        if (selectedDate != null) {
          final dateProvider =
              Provider.of<AdminWebController>(context, listen: false);
          if (isFromDate) {
            dateProvider.setFromDate(selectedDate);
          } else {
            dateProvider.setToDate(selectedDate);
          }
        }
      },
      child: Consumer<AdminWebController>(
        builder: (context, dateProvider, child) {
          String displayText = label;
          final dateFormatter = DateFormat('MM/dd/yyyy');
          if (isFromDate && dateProvider.fromDate != null) {
            displayText = dateFormatter.format(dateProvider.fromDate!);
          } else if (!isFromDate && dateProvider.toDate != null) {
            displayText = dateFormatter.format(dateProvider.toDate!);
          }

          return Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(40, 12, 12, 12),
                  child: Text(
                    displayText,
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontSize: 14,
                    ),
                  ),
                ),
                const Positioned(
                  left: 12,
                  top: 12,
                  child: Icon(Icons.calendar_month_outlined,
                      size: 20, color: Colors.black),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildDropdown(String hint) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          hint: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              hint,
              style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: 14,
              ),
            ),
          ),
          items: [],
          onChanged: (value) {},
          isExpanded: true,
          icon: const Padding(
            padding: EdgeInsets.only(right: 12),
            child: Icon(Icons.keyboard_arrow_down, color: Colors.grey),
          ),
        ),
      ),
    );
  }

  Widget _buildBalanceCard(String title, String value) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: blueEDFF,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: GoogleFonts.poppins(
                textStyle: TextStyle(
                  fontSize: 14,
                  fontWeight: wt600,
                  color: black1111,
                ),
              )),
          sizedBoxHT3,
          Text(value,
              style: GoogleFonts.poppins(
                textStyle: TextStyle(
                  fontSize: 16,
                  fontWeight: wt600,
                  color: black2129,
                ),
              )),
        ],
      ),
    );
  }
}
