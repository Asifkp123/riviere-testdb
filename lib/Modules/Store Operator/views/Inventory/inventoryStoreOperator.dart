import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Store%20Operator/Provider/DbProviderForStoreOperator.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/calendarWidgets/leftCalendarTextfield_Widget.dart';
import '../../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Admin(web)/models/adminModels.dart';
import '../../../Driver/Provider/Driver_provider.dart';
import '../../../store manager (Web)/Controllers/dashboardScreenControllerForStoreManager.dart';
import '../../../store manager (Web)/Controllers/store_manager_web_controller.dart';
import '../../../store manager (Web)/views/Stock Transfer/transfer_storeweb.dart';
import '../../modals/class.dart';


class InventoryStoreOperator extends StatefulWidget {
  const InventoryStoreOperator({super.key});

  @override
  State<InventoryStoreOperator> createState() => _InventoryStoreOperatorState();
}

class _InventoryStoreOperatorState extends State<InventoryStoreOperator> {
  Future<List<StockTransferClass>>? _reportFuture;

  List<String> inventoryOutColumns = [
    'Date',
    'Time',
    'Particular',
    'Count',
    'Balance'
  ];

  List<String> routeColumns = [
    'Date',
    'Time',
    'Particular',
    'Loaded',
    'Unloaded',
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

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<DbProviderForStoreOperator>(context, listen: false);
      
      // Reset all filters when first entering the screen
      provider.selectType('');
      provider.routeController.clear();
      provider.setSelectedRouteForReport('');
      provider.selectTypeReport('Routes');
      provider.selectedExecutiveForStock = '';
      provider.setSelectedProductFilter('All');
      provider.setSelectedProduct('All');
      provider.updateDatesWithoutFetch(DateTime.now(), DateTime.now());
      provider.applySearchFilters();

      setState(() {
        _reportFuture = provider.getTransferReport();
      });
    });
  }

  List<DataRow> buildDataRows(List<List<String>> rows) {
    return List.generate(rows.length, (index) {
      // Only apply gray color to the last row (total row)
      Color rowColor = index == rows.length - 1 ? Colors.grey[200]! : whiteFFFF;

      return DataRow(
        color: WidgetStateProperty.resolveWith((states) => rowColor),
        cells: List.generate(
          rows[index].length,
              (cellIndex) => DataCell(Text(rows[index][cellIndex])),
        ),
      );
    });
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

  Widget _buildSection(String filter, DbProviderForStoreOperator provider) {
    return FutureBuilder<List<StockTransferClass>>(
        future: _reportFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No data available'));
          }

          List<List<String>> rowData;

          if (provider.activeOption == 'Sales Executive') {
            rowData = provider.prepareExecutiveData(snapshot.data!);
          } else {
            rowData = provider.prepareRouteData(snapshot.data!);
          }

          if (rowData.isEmpty) {
            return const Center(child: Text('No data available'));
          }

          // Calculate totals
          int loadedTotal = 0;
          int unloadedTotal = 0;

          for (var row in rowData) {
            loadedTotal += int.parse(row[3]);
            unloadedTotal += int.parse(row[4]);
          }

          // Add total row
          List<List<String>> rowsWithTotal = List.from(rowData);
          rowsWithTotal.add([
            'Total',
            '',
            '',
            loadedTotal.toString(),
            unloadedTotal.toString(),
          ]);
          List<String> allColumns = [
            'Date',
            'Time',
            provider.activeOption == 'Routes'?
            'Route':"Executive",
              'Loaded',
            'Unloaded',
          ];

          return Column(
            children: [
              sizedBoxHT15,
              sizedBoxHT10,
              _buildDataTable(allColumns, rowsWithTotal),
            ],
          );
        }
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

  Widget _buildDateRangeField(String label, BuildContext context, DbProviderForStoreOperator provider) {
    final DateTime currentFrom = provider.fromDateForReport;
    final DateTime currentTo = provider.toDateForReport;

    return GestureDetector(
      onTap: () async {
        PickerDateRange? pickedRange;

        await showDialog(
          barrierDismissible: false,
          context: context,
          builder: (dialogContext) {
            bool isManual = false;

            final startController = TextEditingController(
              text: DateFormat('dd/MM/yyyy').format(currentFrom),
            );
            final endController = TextEditingController(
              text: DateFormat('dd/MM/yyyy').format(currentTo),
            );

            String? startError;
            String? endError;

            return StatefulBuilder(
              builder: (context, setDialogState) {
                void autoFormat(TextEditingController controller, String value) {
                  String digits = value.replaceAll('/', '');
                  if (digits.length > 8) digits = digits.substring(0, 8);

                  String formatted = '';
                  for (int i = 0; i < digits.length; i++) {
                    if (i == 2 || i == 4) formatted += '/';
                    formatted += digits[i];
                  }

                  if (formatted != controller.text) {
                    controller.value = TextEditingValue(
                      text: formatted,
                      selection:
                          TextSelection.collapsed(offset: formatted.length),
                    );
                  }
                }

                DateTime? parseDate(String text) {
                  try {
                    final parts = text.trim().split('/');
                    if (parts.length != 3) return null;
                    final day = int.parse(parts[0]);
                    final month = int.parse(parts[1]);
                    final year = int.parse(parts[2]);
                    if (month < 1 || month > 12) return null;
                    if (day < 1 || day > 31) return null;
                    if (year < 2000 || year > 2100) return null;
                    return DateTime(year, month, day);
                  } catch (_) {
                    return null;
                  }
                }

                return AlertDialog(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20)),
                  title: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        isManual ? "Enter Dates" : "Select Date Range",
                        style: const TextStyle(fontSize: 16),
                      ),
                      IconButton(
                        icon: Icon(
                          isManual ? Icons.calendar_month : Icons.edit,
                          color: Colors.blue,
                        ),
                        onPressed: () {
                          setDialogState(() {
                            isManual = !isManual;
                            startError = null;
                            endError = null;
                          });
                        },
                      ),
                    ],
                  ),
                  content: SizedBox(
                    height: 300,
                    width: 320,
                    child: isManual
                        ? Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const SizedBox(height: 20),
                              TextField(
                                controller: startController,
                                keyboardType: TextInputType.number,
                                decoration: InputDecoration(
                                  labelText: "From Date (DD/MM/YYYY)",
                                  hintText: "01/01/2025",
                                  errorText: startError,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                onChanged: (value) {
                                  autoFormat(startController, value);
                                  setDialogState(() => startError = null);
                                },
                              ),
                              const SizedBox(height: 20),
                              TextField(
                                controller: endController,
                                keyboardType: TextInputType.number,
                                decoration: InputDecoration(
                                  labelText: "To Date (DD/MM/YYYY)",
                                  hintText: "30/01/2025",
                                  errorText: endError,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                onChanged: (value) {
                                  autoFormat(endController, value);
                                  setDialogState(() => endError = null);
                                },
                              ),
                            ],
                          )
                        : SfDateRangePicker(
                            selectionMode: DateRangePickerSelectionMode.range,
                            initialSelectedRange: PickerDateRange(currentFrom, currentTo),
                            minDate: DateTime(2020),
                            maxDate: DateTime.now(),
                            onSelectionChanged:
                                (DateRangePickerSelectionChangedArgs args) {
                              setDialogState(() {
                                pickedRange = args.value;
                              });
                            },
                          ),
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(dialogContext),
                      child: const Text("Cancel"),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        DateTime? selectedStart;
                        DateTime? selectedEnd;

                        if (isManual) {
                          final start = parseDate(startController.text);
                          final end = parseDate(endController.text);

                          bool hasError = false;

                          if (start == null) {
                            setDialogState(
                                () => startError = "Invalid date (DD/MM/YYYY)");
                            hasError = true;
                          }
                          if (end == null) {
                            setDialogState(
                                () => endError = "Invalid date (DD/MM/YYYY)");
                            hasError = true;
                          }
                          if (!hasError && end!.isBefore(start!)) {
                            setDialogState(() =>
                                endError = "End date must be after start date");
                            hasError = true;
                          }
                          if (!hasError && start!.isAfter(DateTime.now())) {
                            setDialogState(() =>
                                startError = "Start date cannot be future date");
                            hasError = true;
                          }

                          if (hasError) return;

                          selectedStart = start;
                          selectedEnd = end;
                        } else {
                          if (pickedRange != null &&
                              pickedRange!.startDate != null) {
                            selectedStart = pickedRange!.startDate!;
                            selectedEnd = pickedRange!.endDate ?? selectedStart;
                          }
                        }

                        if (selectedStart != null && selectedEnd != null) {
                          Navigator.pop(dialogContext);
                          provider.updateDatesWithoutFetch(selectedStart, selectedEnd);
                        }
                      },
                      child: const Text("OK"),
                    ),
                  ],
                );
              },
            );
          },
        );
      },
      child: Container(
        height: 46,
        padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 12.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8.0),
        ),
        child: Row(
          children: [
            const Icon(
              Icons.calendar_month,
              color: Color(0xff2C3F9D),
              size: 22.0,
            ),
            const SizedBox(width: 8.0),
            Expanded(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Text(
                  "${DateFormat('dd MMM yyyy').format(currentFrom)} - ${DateFormat('dd MMM yyyy').format(currentTo)}",
                  style: const TextStyle(
                    fontSize: 14.0,
                    color: Colors.black87,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Consumer<DbProviderForStoreOperator>(
        builder: (context1, value1, child) {
      return Scaffold(
        backgroundColor: whiteF4F4,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          child: SingleChildScrollView(
            child: Column(
              children: [
                sizedBoxHT10,
                Consumer<MainProvider>(
                  builder: (context, filterProvider, child) {
                    return Column(children: [
                      // Row 1: Date and Product filter
                      Row(
                        children: [
                          Expanded(
                            flex: 4,
                            child: _buildDateRangeField('Select Date Range', context, value1),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            flex: 3,
                            child: Consumer<DbProviderForStoreOperator>(
                              builder: (context, productProvider, _) {
                                String? currentValue = productProvider
                                        .productNamesListForReport
                                        .contains(productProvider
                                            .productController.text)
                                    ? productProvider.productController.text
                                    : null;

                                return Container(
                                  height: 46,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: DropdownButtonHideUnderline(
                                    child: DropdownButton<String>(
                                      isExpanded: true,
                                      value: currentValue,
                                      hint: const Text(
                                        "Select Product",
                                        style: TextStyle(
                                          color: black1111,
                                        ),
                                      ),
                                      icon: const Icon(Icons.keyboard_arrow_down,
                                          color: Colors.black),
                                      style: const TextStyle(
                                          fontSize: 14, color: Colors.black),
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 20),
                                      borderRadius: BorderRadius.circular(8),
                                      items: productProvider
                                          .productNamesListForReport
                                          .map<DropdownMenuItem<String>>(
                                              (String value) {
                                        return DropdownMenuItem<String>(
                                          value: value,
                                          child: Text(
                                            value,
                                            style: const TextStyle(
                                                fontSize: 14,
                                                color: Colors.black),
                                          ),
                                        );
                                      }).toList(),
                                      onChanged: (String? newValue) {
                                        if (newValue != null) {
                                          productProvider
                                              .setSelectedProductFilter(
                                                  newValue);
                                          productProvider
                                              .setSelectedProduct(newValue);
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
                      sizedBoxHT10,
                      
                      // Row 2: Items, Route, Search, Refresh
                      Row(
                        children: [
                          Expanded(
                            flex: 3,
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
                                    value:
                                        value1.selectedOptionForReport.isEmpty
                                            ? null
                                            : value1.selectedOptionForReport,
                                    hint: Padding(
                                      padding:
                                          const EdgeInsets.only(left: 20),
                                      child: Text(
                                        "Select Item",
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 14,
                                          fontFamily: 'Poppins',
                                          fontWeight: wt400,
                                          height: 0,
                                        ),
                                      ),
                                    ),
                                    icon: const Icon(
                                      Icons.keyboard_arrow_down,
                                      color: Colors.grey,
                                    ),
                                    style: const TextStyle(
                                        fontSize: 14, color: Colors.black),
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 15),
                                    dropdownColor: Colors.white,
                                    borderRadius: BorderRadius.circular(8),
                                    menuMaxHeight: 300,
                                    items: value1.assignedRoutesForReportt
                                        .map<DropdownMenuItem<String>>(
                                            (String value) {
                                      return DropdownMenuItem<String>(
                                        value: value,
                                        child: Container(
                                          width: double.infinity,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(8),
                                          ),
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 6),
                                          child: Text(
                                            value,
                                            style: const TextStyle(
                                                fontSize: 14,
                                                color: Colors.black),
                                          ),
                                        ),
                                      );
                                    }).toList(),
                                    onChanged: (String? newValue) {
                                      if (newValue != null && newValue != value1.selectedOptionForReport) {
                                        value1.selectTypeReport(newValue);
                                        if (value1.selected != null && value1.selected.isNotEmpty) {
                                          value1.selectType('');
                                          value1.routeController.clear();
                                        }
                                        FocusScope.of(context).unfocus();
                                      }
                                    },
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            flex: 4,
                            child: value1.selectedOptionForReport == 'Sales Executive'
                                ? const SalesExecutiveDropdown()
                                : RouteSelectionWidget(
                                    width: width * 0.4,
                                  ),
                          ),
                          const SizedBox(width: 10),
                          // Search Button
                          Container(
                            height: 45,
                            width: 45,
                            decoration: BoxDecoration(
                              color: Colors.blue.shade600,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.grey.shade300,
                                width: 1.5,
                              ),
                            ),
                            child: Material(
                              color: Colors.transparent,
                              child: InkWell(
                                borderRadius: BorderRadius.circular(22.5),
                                onTap: () {
                                  value1.applySearchFilters();
                                  setState(() {
                                    _reportFuture = value1.getTransferReport();
                                  });
                                },
                                child: const Center(
                                  child: Icon(
                                    Icons.search,
                                    color: Colors.white,
                                    size: 24,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          // Refresh Button
                          Container(
                            height: 45,
                            width: 45,
                            decoration: BoxDecoration(
                              color: const Color(0x2C3F9D).withOpacity(1),
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.grey.shade300,
                                width: 1.5,
                              ),
                            ),
                            child: Material(
                              color: Colors.transparent,
                              child: InkWell(
                                borderRadius: BorderRadius.circular(22.5),
                                onTap: () {
                                  value1.selectType('');
                                  value1.routeController.clear();
                                  value1.setSelectedRouteForReport('');
                                  value1.selectTypeReport('Routes');
                                  value1.selectedExecutiveForStock = '';
                                  value1.setSelectedProductFilter('All');
                                  value1.setSelectedProduct('All');
                                  value1.updateDatesWithoutFetch(DateTime.now(), DateTime.now());
                                  value1.applySearchFilters();

                                  setState(() {
                                    _reportFuture = value1.getTransferReport();
                                  });
                                },
                                child: const Center(
                                  child: Icon(
                                    Icons.refresh,
                                    color: Colors.white,
                                    size: 24,
                                  ),
                                ),
                              ),
                            ),
                          )
                        ],
                      ),
                      
                      _buildSection(filterProvider.selectedFilter, value1),
                    ]);
                  },
                ),
              ],
            ),
          ),
        ),
      );
    });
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
      child: Consumer<DbProviderForStoreOperator>(
        builder: (context, provider, child) {
          String userRegion = provider.currentStaffDetails?.staffRegionId ?? "";
          if (userRegion.isEmpty) {
            userRegion = provider.currentStaffDetails?.staffRegion ?? "";
          }
          print("RouteSelectionWidget build: userRegion = '$userRegion', assignedRoutesForReport = ${provider.assignedRoutesForReport}, isLoading = $_isLoading");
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
              final parentValue = Provider.of<DbProviderForStoreOperator>(
                  context,
                  listen: false);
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
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 0),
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
                          child: const Icon(Icons.keyboard_arrow_down,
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
    ),
    child:
        Consumer<DbProviderForStoreOperator>(builder: (context1, value, child) {
      return InkWell(
        borderRadius: BorderRadius.circular(12.0),
        onTap: () =>
            value.selectDateForReport(context, selectedDate, onDateSelected),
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
    }),
  );
}


class SalesExecutiveDropdown extends StatefulWidget {
  const SalesExecutiveDropdown({Key? key}) : super(key: key);
  @override
  State<SalesExecutiveDropdown> createState() => _SalesExecutiveDropdownState();
}

class _SalesExecutiveDropdownState extends State<SalesExecutiveDropdown> {
  final TextEditingController controller = TextEditingController();
  bool _isLoading = false;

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
          String currentRegion = provider.currentStaffDetails?.staffRegion ?? '';
          List<StaffDetailsClass> salesExecutives =
              provider.regionSalesExecutives[currentRegion] ?? [];

          if (currentRegion.isNotEmpty && salesExecutives.isEmpty && !_isLoading) {
            _isLoading = true;
            if (provider.selectedExecutiveForStock.isNotEmpty) {
              controller.text = provider.selectedExecutiveForStock;
            }
            WidgetsBinding.instance.addPostFrameCallback((_) async {
              try {
                await provider.fetchSalesExecutives();
              } finally {
                if (mounted) {
                  setState(() {
                    _isLoading = false;
                  });
                }
              }
            });
          }
          List<String> executiveNames =
          salesExecutives.map((exec) => exec.staffName).toList();

          // print("Available executives: $executiveNames");
          // print("Currently selected: ${provider.selectedExecutiveForStock}");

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

          String? selectedValue = provider.selectedExecutiveForStock;

          if (selectedValue.isEmpty && executiveNames.isNotEmpty && !provider.isChangingExecutive) {
            selectedValue = null;
          }

          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: executiveNames.contains(selectedValue) ? selectedValue : null,
                hint: const Text(
                  "Select Sales Executive",
                  style: TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w500,
                  ),
                ),
                icon: const Icon(Icons.keyboard_arrow_down, size: 19, color: Color(0xFF545454)),
                isExpanded: true,
                style: const TextStyle(
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                  color: Color(0xFF545454),
                ),
                dropdownColor: Colors.white,
                items: executiveNames.map<DropdownMenuItem<String>>((String value) {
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
                    print("Selected executive changed to: $newValue");


                    provider.isChangingExecutive = true;


                    provider.selectExecutive(newValue);


                    controller.text = newValue;

                    Future.delayed(Duration(milliseconds: 100), () {
                      provider.isChangingExecutive = false;
                    });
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
