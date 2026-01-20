import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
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
import '../../modalClass/modalClass.dart';

class NewCustomersForSalesManager extends StatelessWidget {
  String addedRegion;
  NewCustomersForSalesManager({super.key, required this.addedRegion});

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
    // Fetch inactive customers for a specific region (e.g., 'DefaultRegion')
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<SalesManagerMainProvider>(context, listen: false)
          .getCustomersDetailsSalesManagerInactive(addedRegion);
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
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Consumer<SalesManagerMainProvider>(
                              builder: (context, provider, child) {
                                final list =
                                provider.salesExecutiveList.toSet().toList();
                                final selected = list.contains(provider.salesExecutivees) ? provider.salesExecutivees : "";

                                return Autocomplete<String>(
                                  initialValue: TextEditingValue(),
                                  optionsBuilder:
                                      (TextEditingValue textEditingValue) {
                                    if (textEditingValue.text.isEmpty) {
                                      return list;
                                    }
                                    return list.where((String option) {
                                      return option.toLowerCase().contains(
                                            textEditingValue.text.toLowerCase(),
                                          );
                                    });
                                  },
                                  onSelected: (String newValue) async {
                                    if (newValue != null) {
                                      await provider.setSalesExecutives(newValue);
                                      String? selectedUserId =
                                          provider.salesExecutivesMap[newValue];
                                      print(
                                          "Selected Sales Executive ID: $selectedUserId");
                                    }
                                  },
                                  fieldViewBuilder: (
                                    BuildContext context,
                                    TextEditingController textEditingController,
                                    FocusNode focusNode,
                                    VoidCallback onFieldSubmitted,
                                  ) {
                                    return TextField(
                                      controller: textEditingController,
                                      focusNode: focusNode,
                                      style: GoogleFonts.poppins(
                                        color: grey5454,
                                        fontSize: 12,
                                        fontWeight: wt400,
                                      ),
                                      decoration: InputDecoration(
                                        hintText: "Select Sales Executive",
                                        hintStyle: GoogleFonts.poppins(
                                          color: Colors.grey,
                                          fontSize: 12,
                                          fontWeight: wt400,
                                        ),
                                        suffixIconConstraints: BoxConstraints(
                                            maxHeight: 50, maxWidth: 20),
                                        suffixIcon: Icon(
                                            Icons.keyboard_arrow_down,
                                            color: Colors.black),
                                        border: InputBorder.none,
                                      ),
                                    );
                                  },
                                  optionsViewBuilder: (
                                    BuildContext context,
                                    AutocompleteOnSelected<String> onSelected,
                                    Iterable<String> options,
                                  ) {
                                    return Align(
                                      alignment: Alignment.topLeft,
                                      child: Material(
                                        elevation: 2,
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(12),
                                        child: Container(
                                          // width: 200,
                                          height:
                                              200, // Fixed height for the options list
                                          child: SingleChildScrollView(
                                            child: ListView.builder(
                                              padding: EdgeInsets.zero,
                                              shrinkWrap: true,
                                              physics:
                                                  const NeverScrollableScrollPhysics(),
                                              itemCount: options.length,
                                              itemBuilder: (BuildContext context,
                                                  int index) {
                                                final String option =
                                                    options.elementAt(index);
                                                return GestureDetector(
                                                  onTap: () {
                                                    onSelected(option);
                                                  },
                                                  child: ListTile(
                                                    title: Text(
                                                      option,
                                                      style: GoogleFonts.poppins(
                                                        color: grey5454,
                                                        fontSize: 11,
                                                        fontWeight: wt400,
                                                      ),
                                                    ),
                                                  ),
                                                );
                                              },
                                            ),
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                );
                              },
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
                            child: Consumer<SalesManagerMainProvider>(
                              builder: (context, provider, child) {
                                final routeList =
                                    provider.routeNumber.toSet().toList();
                                final selectedRoute =
                                    routeList.contains(provider.routes)
                                        ? provider.routes
                                        : "";

                                return Autocomplete<String>(
                                  initialValue:
                                      TextEditingValue(),
                                  optionsBuilder:
                                      (TextEditingValue textEditingValue) {
                                    if (textEditingValue.text.isEmpty) {
                                      return routeList;
                                    }
                                    return routeList.where((String route) {
                                      return route.toLowerCase().contains(
                                            textEditingValue.text.toLowerCase(),
                                          );
                                    });
                                  },
                                  onSelected: (String newValue) {
                                    if (newValue != null) {
                                      provider.setRoutes(newValue);
                                    }
                                  },
                                  fieldViewBuilder: (
                                    BuildContext context,
                                    TextEditingController textEditingController,
                                    FocusNode focusNode,
                                    VoidCallback onFieldSubmitted,
                                  ) {
                                    return TextField(
                                      controller: textEditingController,
                                      focusNode: focusNode,
                                      style: GoogleFonts.poppins(
                                        color: grey5454,
                                        fontSize: 12,
                                        fontWeight: wt400,
                                      ),
                                      decoration: InputDecoration(
                                        hintText: "Select Route",
                                        hintStyle: GoogleFonts.poppins(
                                          color: Colors.grey,
                                          fontSize: 12,
                                          fontWeight: wt400,
                                        ),
                                        border: InputBorder.none,
                                        suffixIconConstraints: BoxConstraints(
                                            maxHeight: 50, maxWidth: 20),
                                        suffixIcon: Icon(
                                            Icons.keyboard_arrow_down,
                                            color: Colors.black),
                                      ),
                                    );
                                  },
                                  optionsViewBuilder: (
                                    BuildContext context,
                                    AutocompleteOnSelected<String> onSelected,
                                    Iterable<String> options,
                                  ) {
                                    return Align(
                                      alignment: Alignment.topLeft,
                                      child: Material(
                                        elevation: 1,
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(12),
                                        child: Container(
                                          width: 200,
                                          height: 200,
                                          child: SingleChildScrollView(
                                            child: ListView.builder(
                                              padding: EdgeInsets.zero,
                                              shrinkWrap: true,
                                              physics:
                                                  const NeverScrollableScrollPhysics(),
                                              itemCount: options.length,
                                              itemBuilder: (BuildContext context,
                                                  int index) {
                                                final String route =
                                                    options.elementAt(index);
                                                return GestureDetector(
                                                  onTap: () {
                                                    onSelected(route);
                                                  },
                                                  child: ListTile(
                                                    title: Text(
                                                      route,
                                                      style: GoogleFonts.poppins(
                                                        color: grey5454,
                                                        fontSize: 14,
                                                        fontWeight: wt400,
                                                      ),
                                                    ),
                                                  ),
                                                );
                                              },
                                            ),
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                );
                              },
                            ),
                          ),
                        )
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
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(8)),
                                    borderSide: BorderSide(
                                        width: 0.5, color: Colors.transparent),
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
                                  hintText: "DSR Bottles",
                                  hintStyle: TextStyle(
                                    color: grey5454,
                                    fontSize: 13,
                                    fontFamily: 'Poppins_LARGE',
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
                              // onTap: () {
                              //   int? dsrBottleCount;
                              //   if (value.dsrBottles.text.isNotEmpty) {
                              //     dsrBottleCount =
                              //         int.tryParse(value.dsrBottles.text);
                              //   }
                              //
                              //   var filteredList =
                              //       value.customersListSalesManagerInactive;
                              //
                              //   // Route filter
                              //   if (value.routes != "" &&
                              //       value.routes != "") {
                              //     filteredList = filteredList
                              //         .where((customer) =>
                              //             customer.customerRoute == value.routes)
                              //         .toList();
                              //   }
                              //
                              //   // Sales Executive filter
                              //   if (value.salesExecutive != "" &&
                              //       value.salesExecutive !=
                              //           "") {
                              //     filteredList = filteredList
                              //         .where((customer) =>
                              //             customer.authorityName ==
                              //             value.salesExecutive)
                              //         .toList();
                              //   }
                              //
                              //   // DSR Bottles filter
                              //   if (dsrBottleCount != null) {
                              //     filteredList = filteredList
                              //         .where((customer) =>
                              //             customer.customerCategoryId ==
                              //             value.dsrBottles)
                              //         .toList();
                              //   }
                              //
                              //   // Date filter
                              //   if (value.selectedDateForCustomer != null) {
                              //     final selectedDate =
                              //         value.selectedDateForCustomer!;
                              //     filteredList = filteredList.where((customer) {
                              //       if (customer.customerDeliveryDate == null)
                              //         return false;
                              //       try {
                              //         final customerDate = DateTime.parse(
                              //             customer.customerDeliveryDate!);
                              //         return customerDate.year ==
                              //                 selectedDate.year &&
                              //             customerDate.month ==
                              //                 selectedDate.month &&
                              //             customerDate.day == selectedDate.day;
                              //       } catch (_) {
                              //         return false;
                              //       }
                              //     }).toList();
                              //   }
                              //   // Optional sort
                              //   filteredList.sort((a, b) => (b.customerId ?? '')
                              //       .compareTo(a.customerId ?? ''));
                              //   value.customersListSalesManagerInactive = filteredList;
                              //   value.notifyListeners();
                              // },
                              onTap: (){
                                value.filterCustomerListSalesManagerInactive();
                              },
                              child: Container(
                                width: width,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 10),
                                decoration: BoxDecoration(
                                  color: blue3F9D,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const Icon(Icons.search_sharp,
                                        color: whiteFFFF),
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
                          sizedBoxWT5,
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                value.resetCustomerFiltersAndRefresh(addedRegion);
                                // value.setRoutes("Select Route");
                                // value.setSalesExecutives("Select Sales Executive");
                                // value.dsrBottles.clear();
                                // value.selectedDateForCustomer = null;
                                // value.getCustomersDetailsSalesManagerInactive(
                                //     addedRegion);
                              },
                              child: Container(
                                width: width,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 10),
                                decoration: BoxDecoration(
                                  color: blue3F9D,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const Icon(Icons.refresh, color: whiteFFFF),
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
                    _buildDataTable(
                        allColumns, value.customersListSalesManagerInactive),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  List<DataRow> buildDataRows(
      List<CustomerDetailsSalesManager> rowData, List<String> columns) {
    return rowData.map((customer) {
      final cells = columns.map((column) {
        switch (column) {
          case 'Route':
            return DataCell(Text_Widget(
              text: customer.customerRoute ?? 'N/A',
              fontSize: font14,
            ));
          case 'Customer':
            return DataCell(Text_Widget(
              text: customer.customerName ?? 'N/A',
              fontSize: font14,
            ));
          case 'Joined Date':
            return DataCell(Text_Widget(
              text: customer.customerDeliveryDate != null
                  ? DateFormat('dd/MM/yy')
                      .format(DateTime.parse(customer.customerDeliveryDate!))
                  : 'N/A',
              fontSize: font14,
            ));
          case 'Sales Executive':
            return DataCell(Text_Widget(
              text: customer.authorityName ?? 'N/A',
              fontSize: font14,
            ));
          case 'DSR Bottles':
            return DataCell(Text_Widget(
              text: customer.customerCategoryId ??
                  ' 0', // Placeholder: Adjust based on actual DSR Bottles data
              fontSize: font14,
            ));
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
              // Image.asset('assets/icons/sortIcon.png', height: 20, width: 20),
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

  Widget _buildDataTable(
      List<String> columns, List<CustomerDetailsSalesManager> rows) {
    print('Number of columns: ${columns.length}');
    if (rows.isEmpty) {
      return Center(
        child: Text(
          "No Inactive Customers Available",
          style: TextStyle(
              fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black),
        ),
      );
    }

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        dividerThickness: 0,
        border: TableBorder.all(color: whiteF7F7),
        columns: buildDataColumns(columns),
        rows: buildDataRows(rows, columns),
        headingRowColor: WidgetStateProperty.resolveWith((states) => blue8ED0),
        dataRowColor: WidgetStateProperty.resolveWith((states) => whiteFFFF),
      ),
    );
  }
}
