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
    'Initial Bottles',
    'DSR Bottles',
    'This Week',
    'Last Week',
    '2nd Last Week'
  ];

  List<String> weekOptions = ['All', 'This Week', 'Last Week', '2nd Last Week'];


  @override
  Widget build(BuildContext context) {

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<SalesManagerMainProvider>(context, listen: false)
          .getSalesExecutiveCustomerDetails(filterById: false);
    });

    final width = MediaQuery.of(context).size.width;
    return Consumer<SalesManagerMainProvider>(
      builder: (context1,value,child) {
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
                          padding: EdgeInsets.symmetric(horizontal: 12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Consumer<SalesManagerMainProvider>(
                            builder: (context, provider, child) {
                              return TextField(
                                readOnly: true,
                                controller: TextEditingController(
                                  text: provider.selectedDateForCustomer != null
                                      ? DateFormat('dd/MM/yyyy').format(provider.selectedDateForCustomer!)
                                      : "",
                                ),
                                style: TextStyle(
                                  color: grey5454, // Custom text color
                                  fontSize: 14,
                                  fontFamily: 'Poppins',
                                  fontWeight: wt400,
                                ),
                                decoration: InputDecoration(
                                  hintText: "Select Date",
                                  hintStyle: TextStyle(
                                    color: grey5454,
                                    fontSize: 14,
                                    fontFamily: 'Poppins',
                                    fontWeight: wt400,
                                  ),
                                  border: InputBorder.none,
                                  suffixIcon: Icon(Icons.calendar_month_outlined, color: Colors.black,size: 26,),
                                  contentPadding: EdgeInsets.only(top: 13, ),
                                ),
                                onTap: () async {
                                  DateTime? pickedDate = await showDatePicker(
                                    context: context,
                                    initialDate: provider.selectedDateForCustomer ?? DateTime.now(),
                                    firstDate: DateTime(2000),
                                    lastDate: DateTime(2100),
                                  );
                                  if (pickedDate != null) {
                                    provider.setSelectedDateCustomer(pickedDate);
                                  }
                                },

                              );
                            },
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
                                        // provider.getSalesExecutiveCustomerDetails(addedById: selectedUserId,filterById: true);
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
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: TextField(
                              controller: value.dsrBottles, // Use the controller from your provider
                              keyboardType: TextInputType.number, // Set keyboard type to number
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

                  Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            // Get entered DSR bottle count (if any)
                            int? dsrBottleCount;
                            if (value.dsrBottles.text.isNotEmpty) {
                              dsrBottleCount = int.tryParse(value.dsrBottles.text);
                            }
                        
                            if (value.salesExecutive != "All" || value.routes != "All" || dsrBottleCount != null || value.selectedDateForCustomer != null) {
                              // Get salesExecutive id.........
                              String? salesExecId = value.salesExecutive != "All"
                                  ? value.salesExecutiveMap[value.salesExecutive]
                                  : null;
                        
                              // Get data by sales executive......
                              value.getSalesExecutiveCustomerDetails(
                                addedById: salesExecId,
                                filterById: value.salesExecutive != "All",
                              ).then((_) {
                                // Apply filters......
                                var filteredList = value.salesExecutiveCustomerDetailsList;
                        
                                // Route filter.....
                                if (value.routes != "All") {
                                  filteredList = filteredList
                                      .where((customer) => customer.route == value.routes)
                                      .toList();
                                }
                        
                                // DSR Bottles filter.....
                                if (dsrBottleCount != null) {
                                  filteredList = filteredList
                                      .where((customer) {
                                    // Get the total count of bottles
                                    final int totalCount = (customer.fiveGallonBottle?.totalCount ?? 0).toInt();
                                    // Check if it matches the specified count
                                    return totalCount == dsrBottleCount;
                                  })
                                      .toList();
                                }
                        
                                // Date filter - fixed type handling
                                if (value.selectedDateForCustomer != null) {
                                  final selectedDate = value.selectedDateForCustomer!; // Non-null assertion
                                  filteredList = filteredList
                                      .where((customer) {
                                    // Check if customer has a createdAt date
                                    if (customer.createdAt == null) return false;
                        
                                    // Parse the customer's creation date
                                    DateTime customerCreatedDate;
                                    try {
                                      if (customer.createdAt is String) {
                                        customerCreatedDate = DateTime.parse(customer.createdAt as String);
                                      } else if (customer.createdAt is DateTime) {
                                        customerCreatedDate = customer.createdAt as DateTime;
                                      } else {
                                        return false;
                                      }
                        
                                      // Compare only year, month, and day
                                      return customerCreatedDate.year == selectedDate.year &&
                                          customerCreatedDate.month == selectedDate.month &&
                                          customerCreatedDate.day == selectedDate.day;
                                    } catch (e) {
                                      // Handle parsing errors
                                      return false;
                                    }
                                  })
                                      .toList();
                                }
                        
                                // Sort the list by DSR bottle count in ascending order
                                filteredList.sort((a, b) {
                                  int aCount = (a.fiveGallonBottle?.totalCount ?? 0).toInt();
                                  int bCount = (b.fiveGallonBottle?.totalCount ?? 0).toInt();
                                  return aCount.compareTo(bCount); // This sorts in ascending order (0,1,2,3...)
                                });
                        
                                // Update the list with all applied filters and sorting
                                value.salesExecutiveCustomerDetailsList = filteredList;
                                value.notifyListeners();
                              });
                            } else {
                              // If all select all details see...
                              value.getSalesExecutiveCustomerDetails(
                                addedById: null,
                                filterById: false,
                              ).then((_) {
                                // Sort the complete list by DSR bottle count
                                value.salesExecutiveCustomerDetailsList.sort((a, b) {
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
                      sizedBoxWT10,
                      InkWell(
                        onTap: () {
                          value.clearSearchCustomer();
                        },
                        child: Container(
                            height: 45,
                            padding: EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              border: Border.all(color: grey),
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: Icon(
                                Icons.replay,
                                size: 25,
                                color: black0000,
                              ),
                            )),
                      ),
                    ],
                  ),


                  sizedBoxHT10,
                  _buildDataTable(allColumns, value.salesExecutiveCustomerDetailsList),
                ],
              ),
            ),
          ),
        );
      }
    );
  }

  List<DataRow> buildDataRows(List<CustomerDetailsModel> rowData) {
    return rowData.map((customer) {
      final int totalCount = (customer.fiveGallonBottle?.totalCount ?? 0).toInt();

      return DataRow(
        cells: [
          DataCell(Text_Widget(text: customer.route, fontSize: font14)),
          DataCell(Text_Widget(text: customer.customerName, fontSize: font14)),
          DataCell(
            Text_Widget(
              text: customer.createdAt != null
                  ? DateFormat('dd/MM/yy').format(customer.createdAt!)
                  : 'N/A',
              fontSize: font14,),),
          DataCell(Text_Widget(text: customer.addedByName, fontSize: font14)),
          DataCell(Text_Widget(text: totalCount.toString(), fontSize: font14)),
          DataCell(Text_Widget(text: totalCount.toString(), fontSize: font14)),
          DataCell(Text_Widget(text: "12", fontSize: font14)),
          DataCell(Text_Widget(text: "10", fontSize: font14)),
          DataCell(Text_Widget(text: "14", fontSize: font14)),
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
        rows: buildDataRows(rows),
        headingRowColor: WidgetStateProperty.resolveWith((states) => blue8ED0),
        dataRowColor: WidgetStateProperty.resolveWith((states) => whiteFFFF),
      ),
    );
  }

}
