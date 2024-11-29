
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Providers/storeManagerProvider.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Widgets/calendarWidgets/leftCalendarTextfield_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../widgets/search_DropdownWidgets.dart';

// ignore: must_be_immutable
class InventoryReport extends StatelessWidget {
  InventoryReport({super.key});

  List<String> _generateRoutes() {
    return List.generate(
      55, // Routes from 101 to 155
          (index) => 'Route-${101 + index}',
    );
  }

  List<String> allColumns = ['Date', 'Time', 'Particulars', 'Inventory In','Inventory Out','Balance'];
  List<List<String>> allRows = [
    ['30/09/2024', '10:30 AM', 'Production Unit DXB', '100','','1485'],
    ['30/09/2024', '10:30 AM', 'Production Unit AUH', '80','','1385'],
    ['30/09/2024', '10:30 AM', 'Production Unit AUH', '','50','1385'],
    ['30/09/2024', '10:30 AM', 'Production Unit DXB', '100','','1485'],
    ['30/09/2024', '10:30 AM', 'Production Unit AUH', '80','','1385'],
    ['30/09/2024', '10:30 AM', 'Production Unit AUH', '','50','1385'],
  ];
  List<String> inventoryInColumns = ['Date', 'Time', 'Particulars', 'Count','Balance'];
  List<List<String>> inventoryInRows = [
    ['30/09/2024', '10:30 AM', 'Production Unit DXB', '100','1485'],
    ['30/09/2024', '10:30 AM', 'Production Unit AUH', '80','1385'],
    ['30/09/2024', '10:30 AM', 'Production Unit AUH', '','1385'],
    ['30/09/2024', '10:30 AM', 'Production Unit DXB', '100','1485'],
  ];
  List<String> inventoryOutColumns = ['Date', 'Time', 'Particulars', 'Count','Balance'];
  List<List<String>> inventoryOutRows = [
    ['30/09/2024', '10:30 AM', 'Production Unit DXB', '50','753'],
    ['30/09/2024', '10:30 AM', 'Production Unit AUH', '80','1385'],
    ['30/09/2024', '10:30 AM', 'Production Unit AUH', '','1385'],
    ['30/09/2024', '10:30 AM', 'Production Unit DXB', '100','1485'],
  ];
  List<String> routeColumns = ['Date', 'Time', 'Particulars', 'Loaded','Unloaded','Balance'];
  List<List<String>> routeRows = [
    ['30/09/2024', '08:00 AM', 'Route-121', '200','','2420'],
    ['30/09/2024', '10:30 AM', 'Production Unit AUH', '80','40','1385'],
    ['30/09/2024', '10:30 AM', 'Production Unit AUH', '','20','1385'],
    ['30/09/2024', '10:30 AM', 'Production Unit DXB', '100','40','1485'],
  ];

  List<String> wareHouseColumns = ['Date', 'Time', 'Particulars', 'Loaded','Unloaded','Balance'];
  List<List<String>> wareHouseRows = [
    ['30/09/2024', '08:00 AM', 'Dubai', '200','','2420'],
    ['30/09/2024', '10:30 AM', 'Sharjah', '80','40','1385'],
    ['30/09/2024', '10:30 AM', 'Al Ain', '','20','1385'],
    ['30/09/2024', '10:30 AM', 'Al Ain', '100','40','1485'],
  ];

  List<List<String>> _filterRouteRows(String selectedRoute) {
    if (selectedRoute == 'All') return routeRows;
    return routeRows.where((row) => row[2] == selectedRoute).toList();
  }

  List<DataRow> buildDataRows(List<List<String>> rowData) {
    return rowData.map((row) {
      return DataRow(
        cells: row.map((cellData) {
          return DataCell(
            Text_Widget(
              text: cellData,
              fontSize: font14,
            ),
          );
        }).toList(),
      );
    }).toList();
  }

  List<DataColumn> buildDataColumns(List<String> columnLabels) {
    return columnLabels.map((label) {
      return DataColumn(
        label: Text_Widget(
          text: label,
          fontSize: font16,
          fontweight: wt500,
          color: whiteFFFF,
        ),
      );
    }).toList();
  }

  Widget _buildSection(String filter) {
    switch (filter) {
      case 'All':
        return Column(
          children: [
            sizedBoxHT20,
            Row(
              children: [
                Expanded(
                  child: _buildCard('Opening Balance', '2,152'),
                ),
                sizedBoxWT20,
                Expanded(
                  child: _buildCard('Closing Balance', '2,000'),
                ),
              ],
            ),
            sizedBoxHT10,
            _buildDataTable(allColumns, allRows),
          ],
        );
      case 'Inventory In':
        return Column(children: [
          sizedBoxHT20,
          Row(
            children: [
              Expanded(
                child: _buildCard('Opening Balance', '2,152'),
              ),
              sizedBoxWT20,
              Expanded(
                child: _buildCard('Closing Balance', '2,000'),
              ),
            ],
          ),
          sizedBoxHT10,
           _buildDataTable(inventoryInColumns, inventoryInRows),
        ]);
      case 'Inventory Out':
        return Column(children: [
          sizedBoxHT20,
          Row(
            children: [
              Expanded(
                child: _buildCard('Opening Balance', '2,152'),
              ),
              sizedBoxWT20,
              Expanded(
                child: _buildCard('Closing Balance', '2,000'),
              ),
            ],
          ),
          sizedBoxHT10,
          _buildDataTable(inventoryOutColumns, inventoryOutRows),
        ]);
      case 'Route':
        return Column(children: [
          sizedBoxHT20,
          Row(
            children: [
              Expanded(
                child: _buildCard('Opening Balance', '2,152'),
              ),
              sizedBoxWT20,
              Expanded(
                child: _buildCard('Closing Balance', '2,000'),
              ),
            ],
          ),
          sizedBoxHT10,
          _buildDataTable(routeColumns, routeRows),
        ]);
      case 'Warehouse':
        return Column(children: [
          sizedBoxHT20,
          Row(
            children: [
              Expanded(
                child: _buildCard('Opening Balance', '2,152'),
              ),
              sizedBoxWT20,
              Expanded(
                child: _buildCard('Closing Balance', '2,000'),
              ),
            ],
          ),
          sizedBoxHT10,
          _buildDataTable(wareHouseColumns, wareHouseRows),
        ]);
      default:
        return const Text('All content');
    }
  }


  Widget _buildCard(String title, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(8)),
        color: blueEDFF,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text_Widget(text: title, fontSize: font10, fontweight: wt500),
          Text_Widget(text: value, fontSize: font14, fontweight: wt500),
        ],
      ),
    );
  }

  Widget _buildDataTable(List<String> columns, List<List<String>> rows) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        dividerThickness: 0,
        border: TableBorder.all(color: whiteF7F7),
        columns: buildDataColumns(columns),
        rows: buildDataRows(rows),
        headingRowColor: WidgetStateProperty.resolveWith((states) => blue8ED0),
        dataRowColor: WidgetStateProperty.resolveWith((states) => whiteFFFF),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: const Appbar_Widget(title: 'Inventory Report'),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: SingleChildScrollView(
          child: Column(
            children: [
              sizedBoxHT10,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: _buildDateField('From Date', true,context),
                  ),
                  sizedBoxWT10,
                  Expanded(
                    child: _buildDateField('To Date', false,context),
                  ),
                ],
              ),
              sizedBoxHT10,
              DropDownButton_Widget(
                label: 'Filled 5 Gallon Bottle',
                textColor: black1111,
                fontSize: font14,
                fontWeight: FontWeight.w500,
                items: const ['Riviere 330 ml', 'Riviere 500 ml', 'Riviere 1.5 Ltr','Dispenser','Cooler','Bottle Rak'],
              ),
              sizedBoxHT10,
              Consumer<MainProvider>(builder: (context, filterProvider, child) {
                return SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: ['All', 'Inventory In', 'Inventory Out', 'Route', 'Warehouse']
                        .map((filter) {
                      return Padding(
                        padding: const EdgeInsets.only(right: 5),
                        child: FilterChip(
                          label: Text(
                            filter,
                            style: TextStyle(
                              fontSize: font12,
                              fontWeight: FontWeight.w500,
                              color: filterProvider.selectedFilter == filter ? whiteFFFF : grey5454,
                            ),
                          ),
                          showCheckmark: false,
                          backgroundColor: whiteFFFF,
                          side: BorderSide.none,
                          selectedColor: blue8ED0,
                          selected: filterProvider.selectedFilter == filter,
                          onSelected: (isSelected) {
                            filterProvider.setSelectedFilter(isSelected ? filter : 'All');
                          },
                          padding: EdgeInsets.zero,
                        ),
                      );
                    }).toList(),
                  ),
                );
              }),
              sizedBoxHT10,
              Consumer<MainProvider>(builder: (context, filterProvider, child) {
                return Column(
                  children: [
                    if (filterProvider.selectedFilter == 'Route')
                      Column(
                        children: [
                          Consumer<StoreManagerProvider>(
                            builder: (context, routeProvider, child) {
                              return SearchableRouteDropdown(
                                routes: SearchableRouteDropdown.generateRoutes(),
                                selectedRoute: routeProvider.selectedRoute,
                                onRouteSelected: (route) {
                                  routeProvider.setSelectedRoute(route ?? 'All');

                                },
                              );
                            },
                          ),
                          sizedBoxHT10,
                        ],
                      ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                      decoration: BoxDecoration(
                        color: blue3F9D,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.search_sharp, color: whiteFFFF),
                          sizedBoxWT5,
                          Text(
                            "Search",
                            style: TextStyle(fontSize: font16, fontWeight: FontWeight.w500, color: whiteFFFF),
                          ),
                        ],
                      ),
                    ),
                    sizedBoxHT20,
                    Container(
                      height: 0.8,
                      color: const Color(0xFFE6E6E6),
                    ),
                    _buildSection(filterProvider.selectedFilter),
                  ],
                );
              }),
            ],
          ),
        ),
      ),
    );
  }



  Widget _buildDateField(String label, bool isFromDate,BuildContext context) {
    return GestureDetector(
      onTap: (){

      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: whiteFFFF,
        ),
        child: LeftCalendarTextFieldWidget(
          label: label,
          iconColor: blue3F9D,
          isFromDate: isFromDate,
        ),
      ),
    );
  }
}



