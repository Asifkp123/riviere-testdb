
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Driver/Provider/Driver_provider.dart';
import 'package:riviere/Modules/SalesManager/Widgets/custom_autocomplete_search.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../SalesManager/controllers/salesManager/salesManagerMainProvider.dart';
import '../../../Store Operator/modals/class.dart';


class InventoryReport_driver extends StatelessWidget {
  String? routeId;
  String? staffId;
  InventoryReport_driver({super.key, this.routeId,this.staffId});

  List<String> allColumns = [
    'Date',
    'Time',
    'Particular',
    'Loaded',
    'Unloaded',
    'Balance'
  ];

  List<String> routeColumns = [
    'Date',
    'Time',
    'Particular',
    'Loaded',
    'Unloaded',
    'Balance'
  ];

  List<String> wareHouseColumns = [
    'Date',
    'Time',
    'Particular',
    'Loaded',
    'Unloaded',
    'Balance'
  ];

  List<String> inventoryInColumns = [
    'Date',
    'Time',
    'Particular',
    'Loaded',
    'Unloaded',
    'Balance'
  ];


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

  Widget _buildSection(String filter, SalesManagerMainProvider provider, BuildContext context) {
    var height = MediaQuery.of(context).size.height;

    return Consumer<SalesManagerMainProvider>(
        builder: (context, providerState, child) {
          provider.selectedFilter = filter;
          // if (provider.selectedFilter != filter) {
          //   provider.selectedFilter = filter;
          // }
          final stockTransfersFuture = provider.fetchStockTransferDriver(routeId!,staffId!);

          return FutureBuilder<List<StockTransferClass>>(
              future: stockTransfersFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Container(
                      height: height/1.8,
                      alignment: Alignment.center,
                      child: CircularProgressIndicator());
                }

                if (snapshot.hasError) {
                  return Container(
                      height: height/1.8,
                      alignment: Alignment.center,
                      child: Text('Error: ${snapshot.error}'));
                }

                if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return Container(
                      height: height/1.8,
                      alignment: Alignment.center,
                      child: Text('No data available'));
                }

                List<StockTransferClass> transfers = snapshot.data!;
                late List<List<String>> rowData;

                switch (filter) {
                  case 'All':
                    List<List<String>> routeRows = provider.prepareAllData(transfers);
                    rowData = [...routeRows];
                    if (rowData.isEmpty) {
                      return Container(
                          height: height/1.8,
                          alignment: Alignment.center,
                          child: Text('No data available'));
                    }

                    return Column(
                      children: [
                        sizedBoxHT15,
                        sizedBoxHT10,
                        _buildDataTable(allColumns, rowData),
                      ],
                    );

                  case 'Route':
                    rowData = provider.prepareRouteData(transfers);

                    if (rowData.isEmpty) {
                      return Container(
                          height: height/1.8,
                          alignment: Alignment.center,
                          child: Text('No data available'));
                    }

                    return Column(children: [
                      sizedBoxHT15,
                      sizedBoxHT10,
                      _buildDataTable(routeColumns, rowData),
                    ]);

                  case 'Warehouse':
                    rowData = provider.warehouseReportManager(transfers);

                    if (rowData.isEmpty) {
                      return Container(
                          height: height/1.8,
                          alignment: Alignment.center,
                          child: Text('No data available'));
                    }

                    return Column(children: [
                      sizedBoxHT15,
                      sizedBoxHT10,
                      _buildDataTable(allColumns, rowData),
                    ]);

                  case 'Sales Executive':
                    rowData = provider.prepareExecutiveData(transfers);
                    if (rowData.isEmpty) {
                      return Container(
                          height: height / 1.8,
                          alignment: Alignment.center,
                          child: Text('No data available'));
                    }
                    return Column(children: [
                      sizedBoxHT15,
                      sizedBoxHT10,
                      _buildDataTable(routeColumns, rowData), // Can use routeColumns
                    ]);

                  default:
                    return const Text('All content');
                }
              }
          );
        }
    );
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
    if (rows.isEmpty) {
      return const Center(child: Text('No matching data found. Check filter settings.'));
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

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Consumer<SalesManagerMainProvider>(
        builder: (context1,value1,child) {
          return Scaffold(
            backgroundColor: whiteF4F4,
            // appBar: Appbar_Widget(
            //   title: "Transfer Report",
            //   fontSize: 16,
            //   fontWeight: wt600,
            // ),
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
                          child: _buildDatePickerForReport(
                            context,
                            value1.fromDateForReport,
                                (date) => value1.setFromDateForReport(date),
                          ),
                        ),
                        const SizedBox(width: 16.0),
                        Expanded(
                          child: _buildDatePickerForReport(
                            context,
                            value1.toDateForReport,
                                (date) => value1.setToDateForReport(date),
                          ),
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
                              children: ['All',  'Warehouse','Route','Sales Executive',]
                                  .map((filter) {
                                return Padding(
                                  padding: const EdgeInsets.only(right: 5),
                                  child: FilterChip(
                                    label: Text(
                                      filter,
                                      style: TextStyle(
                                        fontSize: font12,
                                        fontWeight: FontWeight.w500,
                                        color: filterProvider.selectedFilter == filter
                                            ? whiteFFFF
                                            : grey5454,
                                      ),
                                    ),
                                    showCheckmark: false,
                                    backgroundColor: whiteFFFF,
                                    side: BorderSide.none,
                                    selectedColor: blue8ED0,
                                    selected: filterProvider.selectedFilter == filter,
                                    onSelected: (isSelected) {
                                      filterProvider.setSelectedFilter(
                                          isSelected ? filter : 'All');
                                      value1.setSelectedFilterAndResetProduct(filter);
                                    },
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 34, vertical: 15),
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
                      builder: (context1, filterProvider, child) {
                        final height = MediaQuery.of(context).size.height;
                        final width = MediaQuery.of(context).size.width;
                        final isWeb=width>600;
                        return Column(
                          children: [
                            if (filterProvider.selectedFilter == 'Route') ...[
                              // Row with dropdowns for 'Route'
                              Row(
                                children: [
                                  ///commented on 21/07/2025
                                  // Expanded(
                                  //   child: RouteSelectionWidget(width: width, staffId: addedById, regionId: regionId,),
                                  //   flex: 2,
                                  // ),
                                  // sizedBoxWT10,

                                  // Product Dropdown..........
                                  Expanded(
                                    child: Consumer<SalesManagerMainProvider>(
                                      builder: (context, productProvider, _) {

                                        String? currentValue = productProvider.productNamesListForReport.contains(productProvider.productController.text)
                                            ? productProvider.productController.text
                                            : null;

                                        return Container(
                                          height:isWeb?60: 46,
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(8),
                                          ),
                                          child: DropdownButtonHideUnderline(
                                            child: DropdownButton<String>(
                                              isExpanded: true,
                                              value: currentValue,
                                              hint: Text("Select Product",style: TextStyle(color: black1111,),),
                                              icon: Icon(Icons.keyboard_arrow_down, color: Colors.black),
                                              style: const TextStyle(fontSize: 14, color: Colors.black),
                                              padding: const EdgeInsets.symmetric(horizontal: 20),
                                              borderRadius: BorderRadius.circular(8),
                                              items: productProvider.productNamesListForReport
                                                  .map<DropdownMenuItem<String>>((String value) {
                                                return DropdownMenuItem<String>(
                                                  value: value,
                                                  child: Text(
                                                    value,
                                                    style: TextStyle(fontSize: 14, color: Colors.black),
                                                  ),
                                                );
                                              }).toList(),
                                              onChanged: (String? newValue) {
                                                if (newValue != null) {
                                                  productProvider.setSelectedProductFilter(newValue);
                                                  productProvider.setSelectedProduct(newValue);
                                                }
                                              },
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                ],
                              ),
                              _buildSection(filterProvider.selectedFilter,value1,context),
                            ],
                            if (filterProvider.selectedFilter != 'Route') ...[
                              SizedBox(
                                height: isWeb?60:46,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [

                                    // Product Dropdown..........
                                    Expanded(
                                      flex: 3,
                                      child: Consumer<SalesManagerMainProvider>(
                                        builder: (context, productProvider, _) {
                                          String? currentValue = productProvider.productNamesListForReport.contains(productProvider.productController.text)
                                              ? productProvider.productController.text
                                              : null;

                                          return Container(
                                            height:isWeb?60: 46,
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius: BorderRadius.circular(8),
                                            ),
                                            child: DropdownButtonHideUnderline(
                                              child: DropdownButton<String>(
                                                isExpanded: true,
                                                value: currentValue,
                                                hint: Text("Select Product",style: TextStyle(color: black1111,),),
                                                icon: Icon(Icons.keyboard_arrow_down, color: Colors.black),
                                                style: const TextStyle(fontSize: 14, color: Colors.black),
                                                padding: const EdgeInsets.symmetric(horizontal: 20),
                                                borderRadius: BorderRadius.circular(8),
                                                items: productProvider.productNamesListForReport
                                                    .map<DropdownMenuItem<String>>((String value) {
                                                  return DropdownMenuItem<String>(
                                                    value: value,
                                                    child: Text(
                                                      value,
                                                      style: TextStyle(fontSize: 14, color: Colors.black),
                                                    ),
                                                  );
                                                }).toList(),
                                                onChanged: (String? newValue) {
                                                  if (newValue != null) {
                                                    productProvider.setSelectedProductFilter(newValue);
                                                    productProvider.setSelectedProduct(newValue);
                                                  }
                                                },
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                    ),


                                    SizedBox(width: 10),
                                    // Container(
                                    //   height: 45,
                                    //   padding: const EdgeInsets.symmetric(
                                    //       horizontal: 10, vertical: 10),
                                    //   decoration: BoxDecoration(
                                    //     color: blue3F9D,
                                    //     borderRadius: BorderRadius.circular(8),
                                    //   ),
                                    //   child: Row(
                                    //     mainAxisAlignment: MainAxisAlignment.center,
                                    //     children: [
                                    //       const Icon(Icons.search_sharp,
                                    //           color: whiteFFFF),
                                    //       sizedBoxWT5,
                                    //       Text(
                                    //         "Search",
                                    //         style: TextStyle(
                                    //           fontSize: font16,
                                    //           fontWeight: FontWeight.w500,
                                    //           color: whiteFFFF,
                                    //         ),
                                    //       ),
                                    //     ],
                                    //   ),
                                    // ),
                                  ],
                                ),
                              ),
                              // sizedBoxHT20,
                              // Table below the row
                              Container(
                                height: 0.8,
                                color: const Color(0xFFE6E6E6),
                              ),
                              // sizedBoxHT10,
                              _buildSection(filterProvider.selectedFilter,value1,context),
                            ],
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          );
        }
    );
  }


}




class RouteSelectionWidget extends StatefulWidget {
  final double width;

  const RouteSelectionWidget({Key? key, required this.width}) : super(key: key);

  @override
  State<RouteSelectionWidget> createState() => _RouteSelectionWidgetState();
}

class _RouteSelectionWidgetState extends State<RouteSelectionWidget> {
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Consumer<DriverProvider>(
        builder: (context, provider, child) {
          String userRegion = provider.currentStaffDetails?.staffRegionId ?? "";
          if (userRegion.isEmpty) {
            userRegion = provider.currentStaffDetails?.staffRegion ?? "";
          }
          if (userRegion.isNotEmpty && provider.assignedRoutesForReport.isEmpty && !_isLoading) {
            _isLoading = true;
            WidgetsBinding.instance.addPostFrameCallback((_) async {
              try {
                await provider.loadRoutesForRegionForReport(userRegion);
              } finally {
                if (mounted) {
                  setState(() {
                    _isLoading = false;
                  });
                }
              }
            });
          }
          return Autocomplete<String>(
            optionsBuilder: (TextEditingValue textEditingValue) {
              if (provider.assignedRoutesForReport.isEmpty) {
                return ['No assigned routes'];
              }
              return provider.assignedRoutesForReport
                  .where((String route) => route
                  .toLowerCase()
                  .contains(textEditingValue.text.toLowerCase()))
                  .toList();
            },
            displayStringForOption: (String option) => option,
            fieldViewBuilder: (BuildContext context,
                TextEditingController fieldTextEditingController,
                FocusNode fieldFocusNode,
                VoidCallback onFieldSubmitted) {
              // Get the parent Consumer's value
              final parentValue = Provider.of<DriverProvider>(context, listen: false);
              parentValue.routeController = fieldTextEditingController;

              return TextField(
                textAlign: TextAlign.left,
                focusNode: fieldFocusNode,
                controller: fieldTextEditingController,
                onTap: () {
                  if (fieldTextEditingController.text.isEmpty) {
                    fieldFocusNode.requestFocus();
                  }
                },
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 0),
                  border: const OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                    borderSide: BorderSide.none,
                  ),
                  hintText: "Select Routes",
                  hintStyle: TextStyle(
                    color: Colors.black,
                    fontSize: 13,
                    fontFamily: 'Poppins',
                    fontWeight: wt400,
                    height: 0,
                  ),
                  suffixIcon: provider.selectedForStock.isEmpty
                      ? GestureDetector(
                    onTap: () => fieldFocusNode.requestFocus(),
                    child: const Icon(
                        Icons.keyboard_arrow_down,
                        color: grey5454),
                  )
                      : GestureDetector(
                    onTap: () {
                      provider.selectType('');
                      fieldTextEditingController.clear();
                    },
                    child: const Icon(Icons.clear,
                        size: 19, color: grey5454),
                  ),
                ),
                style: TextStyle(fontWeight: wt400, fontSize: 14),
              );
            },
            onSelected: (String selection) {
              provider.selectType(selection);
              provider.setSelectedRouteForReport(selection);
              FocusScope.of(context).unfocus();
            },
            optionsViewBuilder: (BuildContext context,
                AutocompleteOnSelected<String> onSelected,
                Iterable<String> options) {
              return Align(
                alignment: Alignment.topLeft,
                child: Material(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      color: Colors.white,
                    ),
                    width: widget.width - 20,
                    height: 200,
                    child: ListView.builder(
                      padding: const EdgeInsets.all(10.0),
                      itemCount: options.length,
                      itemBuilder: (BuildContext context, int index) {
                        final String option = options.elementAt(index);
                        return GestureDetector(
                          onTap: () {
                            onSelected(option);
                          },
                          child: Container(
                            color: Colors.white,
                            height: 50,
                            width: widget.width - 30,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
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
          );
        },
      ),
    );
  }
}





Widget _buildDatePickerForReport(
    BuildContext context,
    DateTime selectedDate,
    Function(DateTime) onDateSelected,
    ) {
  return Container(
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12.0),
      // border: Border.all(color: Colors.grey.shade300),
    ),
    child: Consumer<SalesManagerMainProvider>(
        builder: (context1,value,child) {
          return InkWell(
            borderRadius: BorderRadius.circular(12.0),
            onTap: () => value.selectDateForReport(context, selectedDate, onDateSelected),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
              child: Row(
                children: [
                  Icon(
                    Icons.calendar_month,
                    color: Color(0xff2C3F9D),
                    size: 24.0,
                  ),
                  const SizedBox(width: 12.0),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [

                      const SizedBox(height: 4.0),
                      Text(
                        DateFormat('dd MMM yyyy').format(selectedDate),
                        style: TextStyle(
                          fontSize: 14.0,
                          color: Colors.black87,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        }
    ),
  );}
