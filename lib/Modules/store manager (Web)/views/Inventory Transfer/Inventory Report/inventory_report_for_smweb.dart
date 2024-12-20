import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/store_manager_web_controller.dart';
import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../Widgets/calendarWidgets/leftCalendarTextfield_Widget.dart';
import '../../../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';

class InventoryReportForSMWeb extends StatelessWidget {
  InventoryReportForSMWeb({super.key});


  List<String> generateRoutes() {
    return List.generate(
      55,
          (index) => 'Route-${101 + index}',
    );
  }

  List<String> allColumns = [
    'Date',
    'Time',
    'Particulars',
    'Inventory In',
    'Inventory Out',
    'Balance'
  ];
  List<List<String>> allRows = [
    ['30/09/2024', '10:30 AM', 'Production Unit DXB', '100', '', '1485'],
    ['30/09/2024', '10:30 AM', 'Production Unit AUH', '80', '', '1385'],
    ['30/09/2024', '10:30 AM', 'Production Unit AUH', '', '50', '1385'],
    ['30/09/2024', '10:30 AM', 'Production Unit DXB', '100', '', '1485'],
    ['30/09/2024', '10:30 AM', 'Production Unit AUH', '80', '', '1385'],
    ['30/09/2024', '10:30 AM', 'Production Unit AUH', '', '50', '1385'],
  ];
  List<String> inventoryInColumns = [
    'Date',
    'Time',
    'Particulars',
    'Count',
    'Balance'
  ];
  List<List<String>> inventoryInRows = [
    ['30/09/2024', '10:30 AM', 'Production Unit DXB', '100', '1485'],
    ['30/09/2024', '10:30 AM', 'Production Unit AUH', '80', '1385'],
    ['30/09/2024', '10:30 AM', 'Production Unit AUH', '', '1385'],
    ['30/09/2024', '10:30 AM', 'Production Unit DXB', '100', '1485'],
  ];
  List<String> inventoryOutColumns = [
    'Date',
    'Time',
    'Particulars',
    'Count',
    'Balance'
  ];
  List<List<String>> inventoryOutRows = [
    ['30/09/2024', '10:30 AM', 'Production Unit DXB', '50', '753'],
    ['30/09/2024', '10:30 AM', 'Production Unit AUH', '80', '1385'],
    ['30/09/2024', '10:30 AM', 'Production Unit AUH', '', '1385'],
    ['30/09/2024', '10:30 AM', 'Production Unit DXB', '100', '1485'],
  ];
  List<String> routeColumns = [
    'Date',
    'Time',
    'Particulars',
    'Loaded',
    'Unloaded',
    'Balance'
  ];
  List<List<String>> routeRows = [
    ['30/09/2024', '08:00 AM', 'Route-121', '200', '', '2420'],
    ['30/09/2024', '10:30 AM', 'Production Unit AUH', '80', '40', '1385'],
    ['30/09/2024', '10:30 AM', 'Production Unit AUH', '', '20', '1385'],
    ['30/09/2024', '10:30 AM', 'Production Unit DXB', '100', '40', '1485'],
  ];

  List<String> wareHouseColumns = [
    'Date',
    'Time',
    'Particulars',
    'Loaded',
    'Unloaded',
    'Balance'
  ];
  List<List<String>> wareHouseRows = [
    ['30/09/2024', '08:00 AM', 'Dubai', '200', '', '2420'],
    ['30/09/2024', '10:30 AM', 'Sharjah', '80', '40', '1385'],
    ['30/09/2024', '10:30 AM', 'Al Ain', '', '20', '1385'],
    ['30/09/2024', '10:30 AM', 'Al Ain', '100', '40', '1485'],
  ];

  Widget _buildDataTable(List<String> columns, List<List<String>> rows,BuildContext context) {

    return SizedBox(
      width: double.infinity,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minWidth: MediaQuery.of(context).size.width - 32, // Full width minus padding
          ),
          child: DataTable(
            columnSpacing: 20,  // Adjust spacing between columns
            horizontalMargin: 12, // Adjust margin
            dividerThickness: 0.5,
            border: TableBorder.all(
              color: const Color(0xFFE6E6E6),
              width: 0.5,
            ),
            columns: [
              const DataColumn(
                label: Expanded(
                  child: Text(
                    'SL',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF545454),
                    ),
                  ),
                ),
              ),
              ...columns.map((column) {
                return DataColumn(
                  label: Expanded(
                    child: Text(
                      column,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF545454),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ],
            rows: List.generate(rows.length, (index) {
              return DataRow(
                cells: [
                  DataCell(Text('${index + 1}')), // SL number
                  ...rows[index].map((cell) => DataCell(Expanded(
                    child: Text(cell),
                  ))).toList(),
                ],
              );
            }),
          ),
        ),
      ),
    );
  }
  Widget _getTableForFilter(String filter,BuildContext context) {
    switch (filter) {
      case 'All':
        return _buildDataTable(allColumns, allRows,context);
      case 'Inventory In':
        return _buildDataTable(inventoryInColumns, inventoryInRows,context);
      case 'Inventory Out':
        return _buildDataTable(inventoryOutColumns, inventoryOutRows,context);
      case 'Route':
        return _buildDataTable(routeColumns, routeRows,context);
      case 'WareHouse':
        return Text('fkjgf');
      default:
        return _buildDataTable(allColumns, allRows,context);
    }
  }

  Widget _buildPagination() {
    return Row(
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
    );
  }

  @override
  Widget build(BuildContext context) {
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
            child: Consumer<StoreManagerWebController>(
              builder: (context, filterProvider, child) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Filter Chips
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        width: MediaQuery.of(context).size.width - 32,
                        child: Row(
                          children: [
                            'All',
                            'Inventory In',
                            'Inventory Out',
                            'Route',
                            'WareHouse'
                          ].map((filter) {
                            return Expanded(
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 4),
                                child: InkWell(
                                  onTap: () {
                                    filterProvider.setSelectedFilter(filter);
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.only(top: 8,bottom: 8,left: 16,right: 16),
                                    decoration: BoxDecoration(
                                      color: filterProvider.selectedFilter == filter
                                          ? const Color(0xFF3F9DE0)
                                          : Colors.white,
                                      boxShadow: const [
                                        BoxShadow(
                                          color: Color(0x0F000000),
                                          offset: Offset(0, 2),
                                          blurRadius: 2,
                                        ),
                                      ],
                                      borderRadius: BorderRadius.circular(16),
                                      border: Border.all(
                                        color: filterProvider.selectedFilter == filter
                                            ? Colors.transparent
                                            : Colors.grey.shade300,
                                      ),
                                    ),
                                    child: Text(
                                      filter,
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: filterProvider.selectedFilter == filter
                                            ? Colors.white
                                            : const Color(0xFF545454),
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                      ),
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
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        children: [
                          Row(
                            children: [

                              SizedBox(
                                  width: 164,
                                  child: _buildDropdown('Route 109')),
                              sizedBoxWT10,
                              SizedBox(
                                width: 164,
                                child: _buildDateField('From Date', true, context),
                              ),
                              sizedBoxWT10,
                              SizedBox(
                                width: 164,
                                child: _buildDateField('To Date', false, context),
                              ),
                              sizedBoxWT30,
                              Expanded(child: _buildDropdown('Filled 5 Gallon Bottle')),
                            ],
                          ),
                        ],
                      ),
                    ),
                    sizedBoxHT20,
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          SizedBox(
                            width:254,
                            child: _buildBalanceCard('Opening Balance', '2,152'),
                          ),
                          sizedBoxWT10,
                          SizedBox(
                            width: 254,
                            child: _buildBalanceCard('Closing Balance', '2,000'),
                          ),
                        ],
                      ),
                    ),

                    // Data Table
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: _getTableForFilter(filterProvider.selectedFilter,context),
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
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Stack(
        children: [
          TextField(
            decoration: InputDecoration(
              hintText: label,
              border: InputBorder.none,
              contentPadding: const EdgeInsets.fromLTRB(40, 12, 12, 12),
              hintStyle: TextStyle(
                color: Colors.grey.shade600,
                fontSize: 14,
              ),
            ),
          ),
          Positioned(
            left: 12,
            top: 12,
            child: Icon(
              Icons.calendar_today,
              size: 20,
              color: const Color(0xFF3F9DE0),
            ),
          ),
        ],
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
          Text(
            title,
            style: GoogleFonts.poppins(
              textStyle: TextStyle(
                fontSize: 14,
                fontWeight: wt600,
                color: black1111,
              ),
            )
          ),
          sizedBoxHT3,
          Text(
            value,
            style: GoogleFonts.poppins(
              textStyle: TextStyle(
                fontSize: 16,
                fontWeight: wt600,
                color: black2129,
              ),
            )
          ),
        ],
      ),
    );
  }
}