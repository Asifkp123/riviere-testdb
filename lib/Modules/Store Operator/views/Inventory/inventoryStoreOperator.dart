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
        final provider = Provider.of<DbProviderForStoreOperator>(context, listen: false);

        final DateTime today = DateTime.now();
        provider.fromDate = today;
        provider.toDate = today;
        provider.getTransferReport();
        isInitialized = true;
      }
    });
    final width = MediaQuery.of(context).size.width;
    return Consumer<DbProviderForStoreOperator>(
      builder: (context1,value1,child) {
        List<String> allColumns = [
          'Date',
          'Time',
          if (value1.selectedOptionForReport == 'Sales Executive') "Sales Executive",
          'Loaded',
          'Unloaded',
        ];
        return Scaffold(
          backgroundColor: whiteF4F4,
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            child: SingleChildScrollView(
              child: Column(
                children: [sizedBoxHT10,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: _buildDateField('From Date', true, context),
                      ),
                      sizedBoxWT10,
                      Expanded(
                        child: _buildDateField('To Date', false, context),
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
                              child: Autocomplete<String>(
                                optionsBuilder: (TextEditingValue textEditingValue) {
                                  if (textEditingValue.text.isEmpty) {
                                    return productProvider.productNamesListForReport;
                                  }
                                  return productProvider.productNamesListForReport
                                      .where((productName) =>
                                      productName.toLowerCase().contains(textEditingValue.text.toLowerCase()))
                                      .toList();
                                },
                                displayStringForOption: (String option) => option,
                                fieldViewBuilder: (BuildContext context, TextEditingController fieldTextEditingController,
                                    FocusNode fieldFocusNode, VoidCallback onFieldSubmitted) {
                                  // Ensure default value persists
                                  fieldTextEditingController.text = productProvider.productController.text;

                                  return TextField(
                                    textAlign: TextAlign.left,
                                    focusNode: fieldFocusNode,
                                    controller: fieldTextEditingController,
                                    decoration: InputDecoration(
                                      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 7),
                                      border: const OutlineInputBorder(
                                        borderRadius: BorderRadius.all(Radius.circular(8)),
                                        borderSide: BorderSide.none,
                                      ),
                                      hintText: "Select Product",
                                      suffixIcon: GestureDetector(
                                        onTap: () {
                                          fieldTextEditingController.clear();
                                          fieldFocusNode.requestFocus();
                                        },
                                        child: const Icon(Icons.keyboard_arrow_down, color: Colors.grey),
                                      ),
                                    ),
                                    style: const TextStyle(fontSize: 14),
                                  );
                                },
                                onSelected: (String selection) {
                                  productProvider.setSelectedProduct(selection);
                                },
                                optionsViewBuilder: (BuildContext context, AutocompleteOnSelected<String> onSelected,
                                    Iterable<String> options) {
                                  return Align(
                                    alignment: Alignment.topLeft,
                                    child: Material(
                                      child: Container(
                                        width: MediaQuery.of(context).size.width - 30,
                                        height: 200,
                                        color: Colors.white,
                                        child: ListView.builder(
                                          padding: const EdgeInsets.all(10.0),
                                          itemCount: options.length,
                                          itemBuilder: (BuildContext context, int index) {
                                            final String option = options.elementAt(index);
                                            return ListTile(
                                              title: Text(option, style: const TextStyle(fontWeight: FontWeight.w500)),
                                              onTap: () {
                                                onSelected(option);
                                              },
                                            );
                                          },
                                        ),
                                      ),
                                    ),
                                  );
                                },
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
                          child: Autocomplete<String>(
                            optionsBuilder: (TextEditingValue textEditingValue) {
                              return value1.assignedRoutesForReport
                                  .where((String item) => item
                                  .toLowerCase()
                                  .contains(textEditingValue.text.toLowerCase()))
                                  .toList();
                            },
                            displayStringForOption: (String option) => option,
                            fieldViewBuilder: (BuildContext context,
                                TextEditingController fieldTextEditingController,
                                FocusNode fieldFocusNode,
                                VoidCallback onFieldSubmitted) {
                              // Set default value
                              WidgetsBinding.instance.addPostFrameCallback((_) {
                                if (fieldTextEditingController.text.isEmpty) {
                                  fieldTextEditingController.text = value1.selectedOptionForReport;
                                }
                              });

                              return TextField(
                                textAlign: TextAlign.left,
                                focusNode: fieldFocusNode,
                                controller: fieldTextEditingController,
                                decoration: InputDecoration(
                                  contentPadding: const EdgeInsets.symmetric(
                                      horizontal: 20, vertical: 7),
                                  border: const OutlineInputBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(8)),
                                    borderSide: BorderSide.none,
                                  ),
                                  hintText: value1.selectedOptionForReport.isEmpty
                                      ? "Select Item"
                                      : value1.selectedOptionForReport,
                                  hintStyle: TextStyle(
                                    color: grey5454,
                                    fontSize: 14,
                                    fontFamily: 'Poppins',
                                    fontWeight: wt500,
                                    height: 0,
                                  ),
                                  suffixIcon: GestureDetector(
                                    onTap: () {
                                      fieldTextEditingController.clear();
                                      fieldFocusNode.requestFocus();
                                    },
                                    child: const Icon(Icons.keyboard_arrow_down, color: Colors.grey),
                                  ),
                                ),
                                style: TextStyle(fontWeight: FontWeight.w400, fontSize: 14),
                              );
                            },
                            onSelected: (String selection) {
                              value1.selectTypeReport(selection);
                              // Clear route selection when switching between Route and SalesExecutive
                              if (value1.selected != null && value1.selected.isNotEmpty) {
                                value1.selectType('');
                                routeController.clear();
                              }
                              FocusScope.of(context).unfocus();
                            },
                            optionsViewBuilder: (BuildContext context,
                                AutocompleteOnSelected<String> onSelected,
                                Iterable<String> options) {
                              return Align(
                                alignment: Alignment.topLeft,
                                child: Material(
                                  child: Container(
                                    width: MediaQuery.of(context).size.width - 30,
                                    height: 150,
                                    color: Colors.white,
                                    child: ListView.builder(
                                      padding: const EdgeInsets.all(10.0),
                                      itemCount: options.length,
                                      itemBuilder: (BuildContext context, int index) {
                                        final String option = options.elementAt(index);
                                        return ListTile(
                                          title: Text(option,
                                              style:
                                              TextStyle(fontWeight: wt500, color: grey5454,fontSize: 15)),
                                          onTap: () {
                                            onSelected(option);
                                          },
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
                    ],
                  ),

                  sizedBoxHT10,
                  value1.selectedOptionForReport == 'Sales Executive'
                      ? SalesExecutiveDropdown()
                      :
                  Container(
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(14),
                    ),

                    child: Consumer<DbProviderForStoreOperator>(
                      builder: (context, provider, child) {
                        // Initialize route list if empty
                        if (provider.assignedRoutes.isEmpty) {
                          WidgetsBinding.instance.addPostFrameCallback((_) {
                            provider.getAssignedRoutesForReport();
                          });
                        }

                        return Autocomplete<String>(
                          optionsBuilder: (TextEditingValue textEditingValue) {
                            if (provider.assignedRoutes.isEmpty) {
                              return ['No assigned routes'];
                            }
                            return provider.assignedRoutes
                                .where((String route) => route.toLowerCase().contains(
                                textEditingValue.text.toLowerCase()))
                                .toList();
                          },
                          displayStringForOption: (String option) => option,
                          fieldViewBuilder: (BuildContext context,
                              TextEditingController fieldTextEditingController,
                              FocusNode fieldFocusNode,
                              VoidCallback onFieldSubmitted) {
                            routeController = fieldTextEditingController;

                            // Set default value from assignedRoutes if available
                            WidgetsBinding.instance.addPostFrameCallback((_) {
                              if (fieldTextEditingController.text.isEmpty &&
                                  provider.assignedRoutes.isNotEmpty) {
                                fieldTextEditingController.text = provider.assignedRoutes.first;
                                provider.selectType(provider.assignedRoutes.first);
                              }
                            });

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
                                contentPadding:
                                const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
                                border: const OutlineInputBorder(
                                  borderRadius: BorderRadius.all(Radius.circular(8)),
                                  borderSide: BorderSide.none,
                                ),
                                hintText: "Select Routes",
                                hintStyle: TextStyle(
                                  color: grey5454,
                                  fontSize: 14,
                                  fontFamily: 'Poppins',
                                  fontWeight: wt500,
                                  height: 0,
                                ),
                                suffixIcon: provider.selected == null || provider.selected.isEmpty
                                    ? GestureDetector(
                                  onTap: () async {
                                    fieldFocusNode.requestFocus();
                                  },
                                  child: const Icon(Icons.keyboard_arrow_down, color: grey5454),
                                )
                                    : GestureDetector(
                                  onTap: () {
                                    provider.selectType('');
                                    fieldTextEditingController.clear();
                                  },
                                  child: const Icon(Icons.clear, size: 19, color: grey5454),
                                ),
                              ),
                              style: TextStyle(fontWeight: wt400, fontSize: 14),
                            );
                          },
                          onSelected: (String selection) {
                            provider.selectType(selection);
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
                                  width: MediaQuery.of(context).size.width - 20,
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
                                          width: MediaQuery.of(context).size.width - 30,
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(option,
                                                  style: TextStyle(
                                                      fontWeight: wt500, color: grey5454)),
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

                     ),

                sizedBoxHT10,
                  Consumer<DbProviderForStoreOperator>(builder: (context, filterProvider, child) {
                    return Column(
                      children: [
                        InkWell(
                          onTap: () {
                            print("Manual search - From: ${value1.fromDate} To: ${value1.toDate}");
                            value1.getTransferReport();
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 10),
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
                        if (value1.isLoadinggg)
                          const Center(child: CircularProgressIndicator())
                        else if (value1.hasError)
                          Center(child: Text("Error: ${value1.errorMessage}"))
                        else if (value1.tableData.isEmpty)
                            Center(child: Text("No data available"))
                          else
                            _buildDataTable(value1.getTableColumns(), value1.tableData)
                      ],
                    );
                  }),
                ],
              ),
            ),
          ),
        );
      }
    );
  }

}



Widget _buildDateField(String label, bool isFromDate, BuildContext context) {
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


              if (!isFromDate || (isFromDate && value1.toDate != null)) {
                // Print dates to debug
                print("Selected date range - From: ${value1.fromDate} To: ${value1.toDate}");
                value1.getTransferReport();
              }
            }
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
  );
}

List<DataRow> buildDataRows(List<List<String>> rowData, int columnCount) {
  return rowData.asMap().map((index, row) {
    // Print for debugging
    print("Processing row: $row with length ${row.length}, columnCount: $columnCount");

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
  }).values.toList();
}




List<DataColumn> buildDataColumns(List<String> columnLabels) {
  print("Building columns: $columnLabels");

  return [
    DataColumn(
        label: Text_Widget(text: "SL", fontSize: 16, fontweight: FontWeight.w500, color: whiteFFFF)
    ),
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






// dropDown
class SalesExecutiveDropdown extends StatefulWidget {
  const SalesExecutiveDropdown({Key? key}) : super(key: key);

  @override
  State<SalesExecutiveDropdown> createState() => _SalesExecutiveDropdownState();
}

class _SalesExecutiveDropdownState extends State<SalesExecutiveDropdown> {
  final TextEditingController controller = TextEditingController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white, // whiteFFFF
        borderRadius: BorderRadius.circular(14),
      ),
      child: Consumer<StoreManagerWebProvider>(
        builder: (context, provider, child) {
          return Autocomplete<String>(
            optionsBuilder: (TextEditingValue textEditingValue) {
              if (provider.salesExecutiveNames.isEmpty) {
                return ['No sales executives found'];
              }
              return provider.salesExecutiveNames
                  .where((String name) =>
                  name.toLowerCase().contains(textEditingValue.text.toLowerCase()))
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
                onTap: () {
                  if (fieldTextEditingController.text.isEmpty) {
                    fieldFocusNode.requestFocus();
                  }
                },
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
                  border: const OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                    borderSide: BorderSide.none,
                  ),
                  hintText: "Select Sales Executive",
                  hintStyle: TextStyle(
                    color: const Color(0xFF545454),
                    fontSize: 14,
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w500,
                    height: 0,
                  ),
                  suffixIcon: provider.selectedExecutive.isEmpty
                      ? GestureDetector(
                    onTap: () async {
                      fieldFocusNode.requestFocus();
                    },
                    child: const Icon(Icons.keyboard_arrow_down, color: Color(0xFF545454)),
                  )
                      : GestureDetector(
                    onTap: () {
                      provider.selectExecutive('');
                      fieldTextEditingController.clear();
                    },
                    child: const Icon(Icons.clear, size: 19, color: Color(0xFF545454)),
                  ),
                ),
                style: const TextStyle(fontWeight: FontWeight.w400, fontSize: 14),
              );
            },
            onSelected: (String selection) {
              provider.selectExecutive(selection);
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
                    width: MediaQuery.of(context).size.width - 20,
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
                            width: MediaQuery.of(context).size.width - 30,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(option,
                                    style: const TextStyle(
                                        fontWeight: FontWeight.w500, color: Color(0xFF545454))),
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
