import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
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
    'DSR Bottles',
  ];

  List<String> weekOptions = ['All', 'This Week', 'Last Week', '2nd Last Week'];

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<SalesManagerMainProvider>(context, listen: false)
          .getSalesManagerCustomerDetails(filterById: false);
    });

    final width = MediaQuery.of(context).size.width;
    return Consumer<SalesManagerMainProvider>(
      builder: (context1, value, child) {
        return Scaffold(
          backgroundColor: whiteF4F4,
          appBar: const Appbar_Widget(
            title: 'Inactive Customers',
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
                                final routeList = provider.routeNumber.toSet().toList();
                                final selectedRoute = routeList.contains(provider.routes)
                                    ? provider.routes
                                    : "Select Route";

                                return DropdownButton<String>(
                                  value: selectedRoute,
                                  items: routeList.map((route) {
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
                                  onChanged: (newValue) {
                                    if (newValue != null) {
                                      provider.setRoutes(newValue);
                                    }
                                  },
                                  icon: Icon(Icons.keyboard_arrow_down, color: Colors.black),
                                  dropdownColor: Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                  elevation: 1,
                                );
                              },
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 5),
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: DropdownButtonHideUnderline(
                            child: Consumer<SalesManagerMainProvider>(
                              builder: (context, provider, child) {
                                final list = provider.salesExecutiveList.toSet().toList();
                                final selected = list.contains(provider.salesExecutivees)
                                    ? provider.salesExecutivees
                                    : "Select Sales Executive";

                                return DropdownButton<String>(
                                  value: selected,
                                  items: list.map((String name) {
                                    return DropdownMenuItem<String>(
                                      value: name,
                                      child: Text(
                                        name,
                                        style: TextStyle(
                                          color: grey5454,
                                          fontSize: 12,
                                          fontFamily: 'Poppins',
                                          fontWeight: wt400,
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                  onChanged: (String? newValue) async {
                                    if (newValue != null) {
                                      await provider.setSalesExecutives(newValue);
                                      String? selectedUserId = provider.salesExecutivesMap[newValue];
                                      print("Selected Sales Executive ID: $selectedUserId");
                                    }
                                  },
                                  icon: const Icon(Icons.keyboard_arrow_down, color: Colors.black),
                                  dropdownColor: Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                  elevation: 0,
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
                        Expanded(
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: TextField(
                              controller: value.dsrBottles,
                              keyboardType: TextInputType.number,
                              textAlign: TextAlign.start,
                              decoration: InputDecoration(
                                contentPadding: EdgeInsets.only(left: 12),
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
                        sizedBoxWT5,
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              int? dsrBottleCount;
                              if (value.dsrBottles.text.isNotEmpty) {
                                dsrBottleCount = int.tryParse(value.dsrBottles.text);
                              }

                              if (value.salesExecutive != "All" ||
                                  value.routes != "All" ||
                                  dsrBottleCount != null ||
                                  value.selectedDateForCustomer != null) {
                                String? salesExecId = value.salesExecutive != "All"
                                    ? value.salesExecutiveMap[value.salesExecutive]
                                    : null;

                                value.getSalesManagerCustomerDetails(
                                  addedById: salesExecId,
                                  filterById: value.salesExecutive != "All",
                                ).then((_) {
                                  var filteredList = value.salesManagerCustomerDetailsList;

                                  if (value.routes != "All") {
                                    filteredList = filteredList
                                        .where((customer) => customer.route == value.routes)
                                        .toList();
                                  }

                                  if (dsrBottleCount != null) {
                                    filteredList = filteredList
                                        .where((customer) {
                                      final int totalCount =
                                      (customer.fiveGallonBottle?.totalCount ?? 0).toInt();
                                      return totalCount == dsrBottleCount;
                                    })
                                        .toList();
                                  }

                                  if (value.selectedDateForCustomer != null) {
                                    final selectedDate = value.selectedDateForCustomer!;
                                    filteredList = filteredList
                                        .where((customer) {
                                      if (customer.createdAt == null) return false;

                                      DateTime customerCreatedDate;
                                      try {
                                        if (customer.createdAt is String) {
                                          customerCreatedDate =
                                              DateTime.parse(customer.createdAt as String);
                                        } else if (customer.createdAt is DateTime) {
                                          customerCreatedDate = customer.createdAt as DateTime;
                                        } else {
                                          return false;
                                        }

                                        return customerCreatedDate.year == selectedDate.year &&
                                            customerCreatedDate.month == selectedDate.month &&
                                            customerCreatedDate.day == selectedDate.day;
                                      } catch (e) {
                                        return false;
                                      }
                                    })
                                        .toList();
                                  }

                                  filteredList.sort((a, b) {
                                    int aCount = (a.fiveGallonBottle?.totalCount ?? 0).toInt();
                                    int bCount = (b.fiveGallonBottle?.totalCount ?? 0).toInt();
                                    return aCount.compareTo(bCount);
                                  });

                                  value.salesManagerCustomerDetailsList = filteredList;
                                  value.notifyListeners();
                                });
                              } else {
                                value.getSalesManagerCustomerDetails(
                                  addedById: null,
                                  filterById: false,
                                ).then((_) {
                                  value.salesManagerCustomerDetailsList.sort((a, b) {
                                    int aCount = (a.fiveGallonBottle?.totalCount ?? 0).toInt();
                                    int bCount = (b.fiveGallonBottle?.totalCount ?? 0).toInt();
                                    return aCount.compareTo(bCount);
                                  });
                                  value.notifyListeners();
                                });
                              }
                            },
                            child: Container(
                              width: width,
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
                                    style: TextStyle(
                                        fontSize: font16,
                                        fontWeight: FontWeight.w500,
                                        color: whiteFFFF),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  sizedBoxHT10,
                  sizedBoxHT10,
                  _buildDataTable(allColumns, value.salesManagerCustomerDetailsList),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  List<DataRow> buildDataRows(List<CustomerDetailsModel> rowData, List<String> columns) {
    return rowData.map((customer) {
      final int totalCount = (customer.fiveGallonBottle?.totalCount ?? 0).toInt();

      // Generate cells dynamically based on the columns list
      final cells = columns.map((column) {
        switch (column) {
          case 'Route':
            return DataCell(Text_Widget(text: customer.route ?? 'N/A', fontSize: font14));
          case 'Customer':
            return DataCell(Text_Widget(text: customer.customerName ?? 'N/A', fontSize: font14));
          case 'Joined Date':
            return DataCell(Text_Widget(
              text: customer.createdAt != null
                  ? DateFormat('dd/MM/yy').format(customer.createdAt is String
                  ? DateTime.parse(customer.createdAt as String)
                  : customer.createdAt as DateTime)
                  : 'N/A',
              fontSize: font14,
            ));
          case 'Sales Executive':
            return DataCell(Text_Widget(text: customer.addedByName ?? 'N/A', fontSize: font14));
          case 'DSR Bottles':
            return DataCell(Text_Widget(text: customer.dsrBottles.toString(), fontSize: font14));


          default:
            return DataCell(Text_Widget(text: 'N/A', fontSize: font14));
        }
      }).toList();

      print('Row cells: ${cells.length}, Columns: ${columns.length}');
      return DataRow(cells: cells);
    }).toList();
  }

  List<DataColumn> buildDataColumns(List<String> columnLabels) {
    print('Building columns: $columnLabels');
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
    print('Number of columns: ${columns.length}');
    if (rows.isEmpty) {
      return Center(
        child: Text(
          "No Report Available",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black),
        ),
      );
    }

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        dividerThickness: 0,
        border: TableBorder.all(color: whiteF7F7),
        columns: buildDataColumns(columns),
        rows: buildDataRows(rows, columns), // Pass columns to buildDataRows
        headingRowColor: WidgetStateProperty.resolveWith((states) => blue8ED0),
        dataRowColor: WidgetStateProperty.resolveWith((states) => whiteFFFF),
      ),
    );
  }
}
