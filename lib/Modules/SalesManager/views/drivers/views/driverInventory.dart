import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Providers/MainProvider.dart';
import '../../../../../Widgets/calendarWidgets/leftCalendarTextfield_Widget.dart';
import '../../../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';



class DriverInventory extends StatelessWidget {
  DriverInventory({super.key});

  List<String> allColumns = ['Date', 'Time', 'Particulars', 'Inventory In','Inventory Out','Balance'];
  List<List<String>> allRows = [
    ['30/09/2024', '10:30 AM', 'Warehouse AUH', '180','','230'],
    ['30/09/2024', '10:30 AM', 'Warehouse AUH', '','180','0'],
    ['30/09/2024', '10:30 AM', 'Route 108', '5','10','200'],
    ['30/09/2024', '10:30 AM', 'Route 106', '10','','105'],
  ];
  List<String> routeColumns = ['Date', 'Time', 'Particulars', 'Loaded','Unloaded','Balance'];
  List<List<String>> routeRows = [
    ['30/09/2024', '10:30 AM', 'Route 102 ', '31','','189'],
    ['30/09/2024', '10:30 AM', 'Route 104', '22','','150'],
    ['30/09/2024', '10:30 AM', 'Route 106 ','','5','160'],
    ['30/09/2024', '10:30 AM', 'Route 108 ', '10','10','200'],
  ];

  List<String> warehouseColumns = ['Date', 'Time', 'Particulars', 'Loaded','Unloaded','Balance'];
  List<List<String>> warehouseRows = [
    ['30/09/2024', '08:00 AM', 'Warehouse AUH', '180','','230'],
    ['30/09/2024', '10:30 AM', 'Warehouse AUH', '','180','0'],
    ['30/09/2024', '10:30 AM', 'Warehouse AUH', '200','','200'],
    ['30/09/2024', '10:30 AM', 'Warehouse AUH', '','180','0'],
  ];

  List<String> salesExecutiveColumns = ['Date', 'Time', 'Particulars', 'Loaded','Unloaded','Balance'];
  List<List<String>> salesExecutiveRows = [
    ['30/09/2024', '08:30 AM', 'Sales Executive Name', '180','','230'],
    ['30/09/2024', '5:30 AM', 'Sales Executive Name', '','180','0'],
    ['30/09/2024', '8:30 AM', 'Sales Executive Name', '200','','200'],
    ['30/09/2024', '5:30 AM', 'Sales Executive Name', '','180','0'],
  ];

  List<DataRow> buildDataRows(List<List<String>> rowData) {
    return rowData.map((row){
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
                  child: _buildCard('Opening Balance', '150'),
                ),
                sizedBoxWT20,
                Expanded(
                  child: _buildCard('Closing Balance', '80'),
                ),
              ],
            ),
            sizedBoxHT10,
            _buildDataTable(allColumns, allRows),
          ],
        );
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
        ]
        );
      case 'Warehouse':
        return Column (children: [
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
          _buildDataTable(warehouseColumns, warehouseRows),
        ]);
      case 'Sales Executive':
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
          _buildDataTable(salesExecutiveColumns, salesExecutiveRows),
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
    var width=MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: Appbar_Widget(title: 'Inventory',fontSize: 16,),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 10),
        child: SingleChildScrollView(
          child: Column(
            children: [
              sizedBoxHT10,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: _buildDateField('From Date', true),
                  ),
                  sizedBoxWT10,
                  Expanded(
                    child: _buildDateField('To Date', false),
                  ),
                ],
              ),
              sizedBoxHT10,
              Consumer<MainProvider>(
                builder: (context, filterProvider, child) {
                  return Align(
                    alignment: Alignment.centerLeft,
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.start,

                        children: ['All', 'Route', 'Warehouse', 'Sales Executive']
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
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  );
                },
              ),

            sizedBoxHT10,
              Consumer<MainProvider>(
                builder: (context,filterProvider,child) {
                  if (filterProvider.selectedFilter != 'Route') {
                    return DropDownButton_Widget(
                      label: 'Filled 5 Gallon Bottle',
                      textColor: black1111,
                      fontSize: font14,
                      fontWeight: FontWeight.w500,
                      items: const ['220ml x 1 Carton','330 ml x 24 Pcs','500 ml x 24 Pcs','1.5 Ltr x 12 Pcs',
                        '5 Gallon Bottle', 'Bottle Rak', 'Mini Water Dispenser','Manual Pump','Tissue 1x5 150 Double Ply'],

                    );
                  }
                  // Return a placeholder widget if the condition is false
                  return SizedBox.shrink(); // An empty widget
                },
              ),
              sizedBoxHT10,
              Consumer<MainProvider>(builder: (context, filterProvider, child) {
                return Column(
                  children: [
                    if (filterProvider.selectedFilter == 'Route')
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              decoration: BoxDecoration(
                                  color: whiteFFFF,
                                  borderRadius: BorderRadius.circular(14)),
                              child:
                              Autocomplete<String>(
                                optionsBuilder: (TextEditingValue textEditingValue) {
                                  List<String> routeList=["All","Route 102","Route 103","Route 104","Route 105"];
                                  return routeList
                                      .where((String route) => route
                                      .toLowerCase()
                                      .contains(
                                      textEditingValue.text.toLowerCase()))
                                      .toList();
                                },
                                displayStringForOption: (String option) => option,
                                fieldViewBuilder: (BuildContext context,
                                    TextEditingController fieldTextEditingController,
                                    FocusNode fieldFocusNode,
                                    VoidCallback onFieldSubmitted) {
                                  return TextField(
                                    textAlign: TextAlign.left,
                                    focusNode: fieldFocusNode,
                                    controller: fieldTextEditingController,
                                    decoration: InputDecoration(
                                      contentPadding: const EdgeInsets.symmetric(
                                        horizontal: 20,
                                      ),
                                      border: const OutlineInputBorder(
                                        borderRadius:
                                        BorderRadius.all(Radius.circular(8)),
                                        borderSide: BorderSide(
                                            width: 0.5,
                                            color: Colors.transparent), // grey5454
                                      ),
                                      focusedBorder: const OutlineInputBorder(
                                        borderRadius:
                                        BorderRadius.all(Radius.circular(8)),
                                        borderSide: BorderSide(
                                            width: 0.5, color: Colors.transparent),
                                      ),
                                      enabledBorder: const OutlineInputBorder(
                                        borderRadius:
                                        BorderRadius.all(Radius.circular(8)),
                                        borderSide: BorderSide(
                                            width: 0.5, color: Colors.transparent),
                                      ),
                                      hintText: "Select Routes",
                                      hintStyle: TextStyle(
                                        color: grey5454,
                                        fontSize: 14,
                                        fontFamily: 'Poppins',
                                        fontWeight: wt400,
                                        height: 0,
                                      ),
                                      suffixIcon: GestureDetector(
                                        onTap: () {
                                          fieldFocusNode.requestFocus();
                                        },
                                        child: const Icon(Icons.keyboard_arrow_down,
                                            color: grey5454),
                                      ),
                                    ),
                                    style: TextStyle(
                                        fontWeight: wt400,
                                        fontSize: 14,
                                        color: grey5454),
                                  );
                                },
                                onSelected: (String selection) {},
                                optionsViewBuilder: (BuildContext context,
                                    AutocompleteOnSelected<String> onSelected,
                                    Iterable<String> options) {
                                  return Align(
                                    alignment: Alignment.topLeft,
                                    child: Material(
                                      child: Container(
                                        width: width - 30,
                                        height: 200,
                                        color: Colors.white,
                                        child: ListView.builder(
                                          padding: const EdgeInsets.all(10.0),
                                          itemCount: options.length,
                                          itemBuilder:
                                              (BuildContext context, int index) {
                                            final String option =
                                            options.elementAt(index);

                                            return GestureDetector(
                                              onTap: () {
                                                onSelected(option);
                                              },
                                              child: Container(
                                                color: Colors.white,
                                                height: 40,
                                                width: width - 30,
                                                child: Column(
                                                  crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                                  children: [
                                                    Text(option,
                                                        style: TextStyle(
                                                            fontWeight: wt500,
                                                            color: grey5454)),
                                                    const SizedBox(height: 10),
                                                  ],
                                                ),
                                              ),
                                            );
                                          },
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                          // Expanded(
                          //   child: DropDownButton_Widget(
                          //     label: 'All',
                          //     textColor: black1111,
                          //     fontSize: font14,
                          //     fontWeight: FontWeight.w500,
                          //     items: const ['All','Route 102', 'Route 103', 'Route 104'],
                          //   ),
                          // ),
                          sizedBoxWT10,
                          Expanded(
                            child: DropDownButton_Widget(
                              label: 'Filled 5 Gallon Bottle',
                              textColor: black1111,
                              fontSize: font14,
                              fontWeight: FontWeight.w500,
                              items: const ['220ml x 1 Carton','330 ml x 24 Pcs','500 ml x 24 Pcs','1.5 Ltr x 12 Pcs',
                                '5 Gallon Bottle', 'Bottle Rak', 'Mini Water Dispenser','Manual Pump','Tissue 1x5 150 Double Ply'],
                            ),
                          )
                        ],
                      ),
                    sizedBoxHT10,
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
                    sizedBoxHT10,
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


  // Reusable date field widget
  Widget _buildDateField(String label, bool isFromDate) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: whiteFFFF,
      ),
      child: LeftCalendarTextFieldWidget(
        label: label,
        iconColor: blue3F9D,
        isFromDate: isFromDate,
      ),
    );
  }
}
