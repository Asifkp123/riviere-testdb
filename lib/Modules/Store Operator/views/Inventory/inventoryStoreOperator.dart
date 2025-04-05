import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Store%20Operator/Provider/DbProviderForStoreOperator.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/calendarWidgets/leftCalendarTextfield_Widget.dart';
import '../../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Admin(web)/models/adminModels.dart';
import '../../../store manager (Web)/Controllers/store_manager_web_controller.dart';
import '../../../store manager (Web)/views/Stock Transfer/transfer_storeweb.dart';

class InventoryStoreOperator extends StatelessWidget {
  InventoryStoreOperator({super.key});
  TextEditingController routeController = TextEditingController();
  bool isInitialized = false;

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!isInitialized) {
        final provider =
            Provider.of<DbProviderForStoreOperator>(context, listen: false);

        final DateTime today = DateTime.now();
        provider.fromDate = today;
        provider.toDate = today;
        isInitialized = true;
      }
    });
    final width = MediaQuery.of(context).size.width;
    return Consumer<DbProviderForStoreOperator>(
        builder: (context1, value1, child) {
      List<String> allColumns = [
        'Date',
        'Time',
        if (value1.selectedOptionForReport == 'Sales Executive')
          "Sales Executive",
        'Loaded',
        'Unloaded',
      ];
      return Scaffold(
        backgroundColor: whiteF4F4,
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
                      child: buildDateField('From Date', true, context),
                    ),
                    sizedBoxWT10,
                    Expanded(
                      child: buildDateField('To Date', false, context),
                    ),
                  ],
                ),
                sizedBoxHT10,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Products DropDown ..............

                    Expanded(
                      flex: 3,
                      child: Consumer<DbProviderForStoreOperator>(
                        builder: (context, productProvider, _) {
                          return Container(
                            height: 46,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: DropdownButtonHideUnderline(
                              child: Theme(
                                data: Theme.of(context).copyWith(
                                  canvasColor: Colors.white,
                                ),
                                child: DropdownButton<String>(
                                  isExpanded: true,
                                  value: productProvider.productController.text.isEmpty
                                      ? (productProvider.productNamesListForReport.isNotEmpty
                                      ? productProvider.productNamesListForReport.first
                                      : null)
                                      : productProvider.productController.text,
                                  hint: Padding(
                                    padding: const EdgeInsets.only(left: 20),
                                    child: Text("Select Product"),
                                  ),
                                  icon: Icon(
                                    Icons.keyboard_arrow_down,
                                    color: Colors.grey,
                                  ),
                                  style: const TextStyle(fontSize: 14, color: Colors.black),
                                  padding: const EdgeInsets.symmetric(horizontal: 20),
                                  borderRadius: BorderRadius.circular(8),
                                  dropdownColor: Colors.white,
                                  items: productProvider.productNamesListForReport
                                      .map<DropdownMenuItem<String>>((String value) {
                                    return DropdownMenuItem<String>(
                                      value: value,
                                      child: Container(
                                        width: double.infinity,
                                        padding: EdgeInsets.symmetric(vertical: 6),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(8),
                                        ),
                                        child: Text(
                                          value,
                                          style: TextStyle(fontSize: 14, color: Colors.black),
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                  onChanged: (String? newValue) {
                                    if (newValue != null) {
                                      productProvider.setSelectedProduct(newValue);
                                    }
                                  },
                                ),

                              ),
                            ),
                          );
                        },
                      ),
                    ),

                    // Route or Executive ......
                    sizedBoxWT10,
                    Expanded(
                        flex: 2,
                        child: Container(
                          height: 46,
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: DropdownButtonHideUnderline(
                            child: Theme(
                              data: Theme.of(context).copyWith(
                                canvasColor: Colors.white,
                              ),
                              child: DropdownButton<String>(
                                isExpanded: true,
                                value: value1.selectedOptionForReport.isEmpty
                                    ? null
                                    : value1.selectedOptionForReport,
                                hint: Padding(
                                  padding: const EdgeInsets.only(left: 20),
                                  child: Text(
                                    "Select Item",
                                    style: TextStyle(
                                      color: grey5454,
                                      fontSize: 14,
                                      fontFamily: 'Poppins',
                                      fontWeight: wt500,
                                      height: 0,
                                    ),
                                  ),
                                ),
                                icon: Icon(
                                  Icons.keyboard_arrow_down,
                                  color: Colors.grey,
                                ),
                                style: TextStyle(
                                    fontSize: 14, color: Colors.black),
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 20),
                                dropdownColor: Colors.white,
                                borderRadius: BorderRadius.circular(
                                    8), // Main dropdown border radius
                                menuMaxHeight: 300,
                                items: value1.assignedRoutesForReport
                                    .map<DropdownMenuItem<String>>(
                                        (String value) {
                                  return DropdownMenuItem<String>(
                                    value: value,
                                    child: Container(
                                      width: double.infinity,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(8),
                                        // Optional: Add background color for better visibility
                                        // color: Colors.grey[50],
                                      ),
                                      padding:
                                          EdgeInsets.symmetric(vertical: 6),
                                      child: Text(
                                        value,
                                        style: TextStyle(
                                            fontSize: 14, color: Colors.black),
                                      ),
                                    ),
                                  );
                                }).toList(),
                                onChanged: (String? newValue) {
                                  if (newValue != null) {
                                    value1.selectTypeReport(newValue);
                                    // Clear route selection when switching between Route and SalesExecutive
                                    if (value1.selected != null &&
                                        value1.selected.isNotEmpty) {
                                      value1.selectType('');
                                      routeController.clear();
                                    }
                                    FocusScope.of(context).unfocus();
                                  }
                                },
                              ),
                            ),
                          ),
                        )),
                  ],
                ),
                sizedBoxHT10,
                Row(
                    children: [
                      Expanded(
                        child: value1.selectedOptionForReport == 'Sales Executive'
                            ? SalesExecutiveDropdown()
                            : Container(
                                decoration: BoxDecoration(
                                  color: whiteFFFF,
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: Consumer<DbProviderForStoreOperator>(
                                  builder: (context, provider, child) {
                                    if (provider.assignedRoutes.isEmpty) {
                                      WidgetsBinding.instance
                                          .addPostFrameCallback((_) {
                                        provider.getAssignedRoutesForReport();
                                      });
                                    }

                                    // Set default value from assignedRoutes if available
                                    WidgetsBinding.instance
                                        .addPostFrameCallback((_) {
                                      if (routeController.text.isEmpty &&
                                          provider.assignedRoutes.isNotEmpty) {
                                        routeController.text =
                                            provider.assignedRoutes.first;
                                        provider.selectType(
                                            provider.assignedRoutes.first);
                                      }
                                    });

                                    String dropdownValue =
                                        provider.selectedRoute ??
                                            (provider.assignedRoutes.isNotEmpty
                                                ? provider.assignedRoutes.first
                                                : '');

                                    return Padding(
                                      padding: const EdgeInsets.only(left: 23),
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 4),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(8),
                                          border: Border.all(
                                              color: Colors.transparent),
                                        ),
                                        child: DropdownButtonHideUnderline(
                                          child: DropdownButton<String>(
                                            value: dropdownValue.isEmpty
                                                ? null
                                                : dropdownValue,
                                            hint: Text(
                                              "Select Routes",
                                              style: TextStyle(
                                                color: grey5454,
                                                fontSize: 14,
                                                fontFamily: 'Poppins',
                                                fontWeight: wt500,
                                                height: 0,
                                              ),
                                            ),
                                            icon: provider.selected == null ||
                                                    provider.selected.isEmpty
                                                ? const Icon(
                                                    Icons.keyboard_arrow_down,
                                                    color: grey5454)
                                                : GestureDetector(
                                                    onTap: () {
                                                      provider.selectType('');
                                                      routeController.clear();
                                                    },
                                                    child: const Icon(Icons.clear,
                                                        size: 19,
                                                        color: grey5454),
                                                  ),
                                            isExpanded: true,
                                            style: TextStyle(
                                                fontWeight: wt400,
                                                fontSize: 14,
                                                color: grey5454),
                                            dropdownColor: Colors.white,
                                            items: provider.assignedRoutes.isEmpty
                                                ? [
                                                    const DropdownMenuItem<
                                                        String>(
                                                      value: 'No assigned routes',
                                                      child: Text(
                                                          'No assigned routes'),
                                                    )
                                                  ]
                                                : provider.assignedRoutes.map<
                                                        DropdownMenuItem<String>>(
                                                    (String value) {
                                                    return DropdownMenuItem<
                                                        String>(
                                                      value: value,
                                                      child: Text(
                                                        value,
                                                        style: TextStyle(
                                                            fontWeight: wt500,
                                                            color: grey5454),
                                                      ),
                                                    );
                                                  }).toList(),
                                            onChanged: (String? newValue) {
                                              if (newValue != null) {
                                                provider.selectType(newValue);
                                                routeController.text = newValue;
                                              }
                                              FocusScope.of(context).unfocus();
                                            },
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                      ),
                      sizedBoxWT10,
                      InkWell(
                        onTap: () {
                          print(
                              "Manual search - From: ${value1.fromDate} To: ${value1.toDate}");
                          value1.getTransferReport();
                        },
                        child: Container(
                          height: 50,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 10),
                        decoration: BoxDecoration(
                          color: blue3F9D,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.search_sharp, color: whiteFFFF),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                sizedBoxHT10,
                Consumer<DbProviderForStoreOperator>(
                    builder: (context, filterProvider, child) {
                  return Column(
                    children: [
                      if (value1.isLoadinggg)
                        Center(
                            child: Image.asset(
                          "assets/loading.gif",
                          scale: 5,
                        ))
                      else if (value1.hasError)
                        Center(child: Text("Error: ${value1.errorMessage}"))
                      else if (value1.tableData.isEmpty)
                        Center(child: Text("No data available"))
                      else
                        _buildDataTable(
                            value1.getTableColumns(), value1.tableData)
                    ],
                  );
                }),
              ],
            ),
          ),
        ),
      );
    });
  }
}


Widget buildDateField(String label, bool isFromDate, BuildContext context) {
  return Consumer<DbProviderForStoreOperator>(
      builder: (context, value1, child) {
        return GestureDetector(
          onTap: () async {
            final DateTime? picked = await showDatePicker(
              context: context,
              initialDate: isFromDate ? value1.fromDate ?? DateTime.now() : value1.toDate ?? DateTime.now(),
              firstDate: DateTime(2020),
              lastDate: DateTime(2025),
            );

            if (picked != null) {
              if (isFromDate) {
                value1.fromDate = picked;
              } else {
                value1.toDate = picked;
              }
              value1.notifyListeners();

              // Fetch report if both dates are selected
              if (value1.fromDate != null && value1.toDate != null) {
                print("Date range selected - From: ${value1.fromDate} To: ${value1.toDate}");
                // Call method to fetch data
                value1.getTransferReport();
              }
            }
          },
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: Colors.white,
            ),
            child: LeftCalendarTextFieldWidget(
              label: label,
              iconColor: blue3F9D,
              isFromDate: isFromDate,
            ),
          ),
        );
      }
  );
}


List<DataRow> buildDataRows(List<List<String>> rowData, int columnCount) {
  return rowData
      .asMap()
      .map((index, row) {
        // Print for debugging
        print(
            "Processing row: $row with length ${row.length}, columnCount: $columnCount");

        List<String> displayRow = List.from(row);

        // Check if this is a footer row (Total row)
        bool isFooterRow = row.isNotEmpty && row[0] == 'Total';

        // Add serial number column (SL)
        if (isFooterRow) {
          displayRow.insert(0, ""); // Empty SL cell for Total row
        } else {
          displayRow.insert(0, (index + 1).toString());
        }

        // Ensure row has the correct number of cells
        while (displayRow.length < columnCount) {
          displayRow.add('');
        }

        // Create cells for the row
        List<DataCell> cells = displayRow.map((cellData) {
          return DataCell(
            Text_Widget(
              text: cellData,
              fontSize: font14,
              color: isFooterRow ? black2129 : black2129,
            ),
          );
        }).toList();

        return MapEntry(
          index,
          DataRow(
            color: MaterialStateProperty.resolveWith(
              (states) => isFooterRow ? whiteE6E6 : whiteFFFF,
            ),
            cells: cells,
          ),
        );
      })
      .values
      .toList();
}

List<DataColumn> buildDataColumns(List<String> columnLabels) {
  print("Building columns: $columnLabels");

  return [
    DataColumn(
        label: Text_Widget(
            text: "SL",
            fontSize: 16,
            fontweight: FontWeight.w500,
            color: whiteFFFF)),
    ...columnLabels.map((label) {
      return DataColumn(
        label: Text_Widget(
          text: label,
          fontSize: font16,
          fontweight: wt500,
          color: whiteFFFF,
        ),
      );
    }).toList(),
  ];
}

Widget _buildDataTable(List<String> columns, List<List<String>> rows) {
  // Add SL column to the column count
  int columnCount = columns.length + 1;

  // Print for debugging
  print("Building table with columns: $columns");
  print("Number of columns in header: $columnCount");
  print("Number of rows: ${rows.length}");

  // Process rows to ensure each row has the correct number of cells
  List<List<String>> processedRows = rows.map((row) {
    print("Original row: $row with length ${row.length}");

    List<String> newRow = List.from(row);

    // Ensure the row has the right number of cells (excluding SL column which is added later)
    while (newRow.length < columns.length) {
      newRow.add('');
    }
    if (newRow.length > columns.length) {
      newRow = newRow.sublist(0, columns.length);
    }

    print("Processed row: $newRow with length ${newRow.length}");
    return newRow;
  }).toList();

  return SingleChildScrollView(
    scrollDirection: Axis.horizontal,
    child: DataTable(
      dividerThickness: 0,
      border: TableBorder.all(color: whiteF7F7),
      columns: buildDataColumns(columns),
      rows: buildDataRows(processedRows, columnCount),
      headingRowColor: MaterialStateProperty.resolveWith((states) => blue8ED0),
      dataRowColor: MaterialStateProperty.resolveWith((states) => whiteFFFF),
    ),
  );
}


class SalesExecutiveDropdown extends StatefulWidget {
  const SalesExecutiveDropdown({Key? key}) : super(key: key);
  @override
  State<SalesExecutiveDropdown> createState() => _SalesExecutiveDropdownState();
}

class _SalesExecutiveDropdownState extends State<SalesExecutiveDropdown> {
  final TextEditingController controller = TextEditingController();
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();
    // Only fetch once on initialization
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initializeData();
    });
  }

  void _initializeData() async {
    if (_isInitialized) return;

    final dbProvider = Provider.of<DbProviderForStoreOperator>(context, listen: false);

    // Clear any loading flags
    setState(() {
      _isInitialized = true;
    });

    // Make sure the data is fetched (if not already fetched elsewhere)
    // This should populate the regionSalesExecutives map
    await dbProvider.fetchSalesExecutives();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Consumer<DbProviderForStoreOperator>(
        builder: (context, provider, child) {
          // Get the current region from provider
          String currentRegion = provider.currentStaffDetails?.staffRegion ?? '';

          // Get the list of sales executives for this region
          List<StaffDetailsClass> salesExecutives =
              provider.regionSalesExecutives[currentRegion] ?? [];

          // Get list of sales executive names for dropdown
          List<String> executiveNames =
          salesExecutives.map((exec) => exec.staffName).toList();

          // If no executives found, show loading or no data message
          if (executiveNames.isEmpty) {
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  hint: Text(
                    provider.isLoading ? "Loading Sales Executives..." : "No Sales Executives Found",
                    style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  icon: const SizedBox.shrink(),
                  isExpanded: true,
                  onChanged: null,
                  items: const [],
                ),
              ),
            );
          }

          // Get the current selected value
          String dropdownValue = provider.selectedExecutiveForStock;

          // If empty but we have names, default to first
          if (dropdownValue.isEmpty && executiveNames.isNotEmpty) {
            dropdownValue = executiveNames.first;
            // Update the selection programmatically
            WidgetsBinding.instance.addPostFrameCallback((_) {
              // provider.selectExecutive(dropdownValue);
              controller.text = dropdownValue;
            });
          }

          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5),
              // border: Border.all(color: Colors.grey.shade300),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: executiveNames.contains(dropdownValue) ? dropdownValue : null,
                hint: const Text(
                  "Select Sales Executive",
                  style: TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w500,
                  ),
                ),
                icon:
                   GestureDetector(
                  onTap: () {
                    provider.selectExecutive('');
                    controller.clear();
                  },
                  child: const Icon(Icons.keyboard_arrow_down, size: 19, color: Color(0xFF545454)),
                ),
                isExpanded: true,
                style: const TextStyle(
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                  color: Color(0xFF545454),
                ),
                dropdownColor: Colors.white,
                items: executiveNames
                    .map<DropdownMenuItem<String>>((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(
                      value,
                      style: const TextStyle(
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF545454),
                      ),
                    ),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  if (newValue != null) {
                    print("Dropdown changed to: $newValue");
                    // Update provider
                    provider.selectExecutive(newValue);
                    controller.text = newValue;
                  }
                  FocusScope.of(context).unfocus();
                },
              ),
            ),
          );
        },
      ),
    );
  }
}