import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/SalesManager/controllers/salesManager/salesManagerMainProvider.dart';
import 'package:riviere/Widgets/textWidget/dropDownButton_Widget.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Sales Executive/models/customerDetailsModel.dart';
import '../../modalClass/modalClass.dart';

// ignore: must_be_immutable
class NewCustomersForSalesManager extends StatelessWidget {
  NewCustomersForSalesManager({super.key});

  List<String> generateRoutes() {
    return List.generate(
      55,
      (index) => 'Route-${101 + index}',
    );
  }

  List<String> count() {
    return List.generate(
      15,
      (index) => "${index}",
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
    '2nd Last Week'
  ];

  List<String> weekOptions = ['All', 'This Week', 'Last Week', '2nd Last Week'];
  List<List<String>> allRows = [
    [
      '109',
      'Muhammed Al Waris',
      '08/12/2024',
      'Rahman KP',
      '2',
      '2',
      '2',
      '2',
      '2'
    ],
    ['109', 'Faris KP', '08/12/2024', 'Muhammed RC', '2', '2', '0', '0', '0'],
    ['108', 'Rahman TH', '07/12/2024', 'Mustafa', '2', '2', '2', '2', '2'],
    ['108', 'Mustafa', '06/12/2024', 'Faris KP', '2', '2', '2', '2', '2'],
    ['106', 'Muhammed', '06/12/2024', 'Rahman TH', '2', '2', '2', '2', '2'],
    [
      '122',
      'Muhammed Al Waris',
      '05/12/2024',
      'Rahman KP',
      '2',
      '2',
      '2',
      '2',
      '2'
    ],
    [
      '125',
      'Muhammed Al Waris',
      '05/12/2024',
      'Rahman KP',
      '2',
      '2',
      '2',
      '2',
      '2'
    ],
    [
      '152',
      'Muhammed Al Waris',
      '04/12/2024',
      'Rahman KP',
      '2',
      '2',
      '2',
      '2',
      '2'
    ],
    [
      '125',
      'Muhammed Al Waris',
      '04/12/2024',
      'Rahman KP',
      '2',
      '2',
      '2',
      '2',
      '2'
    ],
    [
      '109',
      'Muhammed Al Waris',
      '03/12/2024',
      'Rahman KP',
      '2',
      '2',
      '2',
      '2',
      '2'
    ],
    [
      '120',
      'Muhammed Al Waris',
      '02/12/2024',
      'Rahman KP',
      '2',
      '2',
      '2',
      '2',
      '2'
    ],
    [
      '109',
      'Muhammed Al Waris',
      '01/12/2024',
      'Rahman KP',
      '2',
      '2',
      '2',
      '2',
      '2'
    ],
    [
      '109',
      'Muhammed Al Waris',
      '01/12/2024',
      'Rahman KP',
      '2',
      '2',
      '2',
      '2',
      '2'
    ],
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: const Appbar_Widget(
        title: 'New Customers',
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Row(
                children: [
                  // week dropdown............
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white, // Fill color white
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: Consumer<SalesManagerMainProvider>(
                          builder: (context, weekProvider, child) {
                            return DropdownButton<String>(
                              value: weekProvider.selectedWeek,
                              items: weekOptions.map((String week) {
                                return DropdownMenuItem<String>(
                                  value: week,
                                  child: Text(
                                    week,
                                    style: TextStyle(
                                      color: grey5454, // Custom text color
                                      fontSize: 14,
                                      fontFamily: 'Poppins',
                                      fontWeight: wt400,
                                    ),
                                  ),
                                );
                              }).toList(),
                              onChanged: (String? newValue) {
                                if (newValue != null) {
                                  weekProvider.setSelectedWeek(newValue);
                                }
                              },
                              icon: Icon(Icons.keyboard_arrow_down,
                                  color: grey5454),
                              dropdownColor: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              elevation: 0, // Remove shadow
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                  sizedBoxWT5,

                  // SalesExecutive dropDown............
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: Consumer<SalesManagerMainProvider>(
                          builder: (context, provider, child) {
                            return DropdownButton<String>(
                              value: provider.salesExecutive,
                              items:
                                  provider.salesExecutives.map((String name) {
                                return DropdownMenuItem<String>(
                                  value: name,
                                  child: Text(
                                    name,
                                    style: TextStyle(
                                      color: grey5454, // Custom text color
                                      fontSize: 14,
                                      fontFamily: 'Poppins',
                                      fontWeight: wt400,
                                    ),
                                  ),
                                );
                              }).toList(),
                              onChanged: (String? newValue) {
                                if (newValue != null) {
                                  provider.setSalesExecutive(newValue);
                                  String? selectedUserId = provider.salesExecutiveMap[newValue];
                                  print("Selected Sales Executive ID $selectedUserId");

                                  if (selectedUserId != null) {
                                    // provider.getSalesExecutiveCustomerDetails(selectedUserId);
                                  }
                                }
                              },

                              icon: Icon(Icons.keyboard_arrow_down,
                                  color: Colors.black),
                              dropdownColor: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              elevation: 0, // Remove shadow
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              sizedBoxHT10,
              SizedBox(
                height: 47,
                child: Row(
                  children: [

                    // Route DropDown...........
                    Expanded(
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: DropdownButtonHideUnderline(
                          child: Consumer<SalesManagerMainProvider>(
                            builder: (context, provider, child) {
                              return DropdownButton<String>(

                                value: provider.routeNumbers.contains(provider.routes)
                                    ? provider.routes
                                    : "All",

                                items: provider.routeNumbers.map((String route) {
                                  return DropdownMenuItem<String>(
                                    value: route,
                                    child: Text(
                                      route,
                                      style: TextStyle(
                                        color: grey5454,
                                        fontSize: 14,
                                        fontFamily: 'Poppins',
                                        fontWeight: wt400,
                                      ),
                                    ),
                                  );
                                }).toList(),

                                onChanged: (String? newValue) {
                                  if (newValue != null) {
                                    provider.setRoutes(newValue);
                                  }
                                },
                                icon: Icon(Icons.keyboard_arrow_down,
                                    color: Colors.black),
                                dropdownColor: Colors.white,
                                borderRadius: BorderRadius.circular(12),
                                elevation: 1, // Remove shadow
                              );
                            },
                          ),
                        ),
                      ),
                    ),

                    // DsrBottles.......
                    sizedBoxWT5,
                    Expanded(
                      child: Container(
                        // padding: EdgeInsets.symmetric(horiz),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: TextField(
                          textAlign: TextAlign.start,
                          decoration: InputDecoration(
                            contentPadding: EdgeInsets.only(left: 12, ),
                            border: const OutlineInputBorder(
                              borderRadius: BorderRadius.all(Radius.circular(8)),
                              borderSide: BorderSide(width: 0.5, color: Colors.transparent),
                            ),
                            focusedBorder: const OutlineInputBorder(
                              borderRadius: BorderRadius.all(Radius.circular(8)),
                              borderSide: BorderSide(width: 0.5, color: Colors.transparent),
                            ),
                            enabledBorder: const OutlineInputBorder(
                              borderRadius: BorderRadius.all(Radius.circular(8)),
                              borderSide: BorderSide(width: 0.5, color: Colors.transparent),
                            ),
                            hintText: "DSR Bottles",
                            hintStyle: TextStyle(
                              color: grey5454,
                              fontSize: 13,
                              fontFamily: 'Poppins',
                              fontWeight: wt400,
                            ),
                          ),
                          style: TextStyle(
                            fontWeight: wt400,
                            fontSize: 14,
                            color: grey5454,
                          ),
                        ),
                      ),
                    ),

                  ],
                ),
              ),
              sizedBoxHT10,
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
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
                      style: TextStyle(
                          fontSize: font16,
                          fontWeight: FontWeight.w500,
                          color: whiteFFFF),
                    ),
                  ],
                ),
              ),
              sizedBoxHT10,
              _buildDataTable(allColumns, allRows.cast<CustomerDetailsModel>()),
            ],
          ),
        ),
      ),
    );
  }

  List<DataRow> buildDataRows(List<CustomerDetailsModel> rowData) {
    return rowData.map((customer) {
      return DataRow(
        cells: [
          DataCell(Text_Widget(text: customer.route, fontSize: font14)),
          DataCell(Text_Widget(text: customer.name, fontSize: font14)),
          DataCell(Text_Widget(text: customer.createdAt.toString(), fontSize: font14)),
          DataCell(Text_Widget(text: customer.addedByName, fontSize: font14)),
          // DataCell(Text_Widget(text: customer.customerDeliveryDate, fontSize: font14)),
        ],
      );
    }).toList();
  }

  List<DataColumn> buildDataColumns(List<String> columnLabels) {
    return columnLabels.map((label) {
      if ([
        'Joined Date',
        'Initial Bottles',
        'DSR Bottles',
        'This Week',
        'Last Week',
        '2nd Last Week'
      ].contains(label)) {
        return DataColumn(
          label: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text_Widget(
                text: label,
                fontSize: font16,
                fontweight: wt500,
                color: whiteFFFF,
              ),
              sizedBoxWT10,
              Image.asset('assets/icons/sortIcon.png', height: 20, width: 20),
            ],
          ),
        );
      } else {
        return DataColumn(
          label: Text_Widget(
            text: label,
            fontSize: font16,
            fontweight: wt500,
            color: whiteFFFF,
          ),
        );
      }
    }).toList();
  }

  Widget _buildDataTable(List<String> columns, List<CustomerDetailsModel> rows) {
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

}
