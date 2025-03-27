import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/store_manager_web_controller.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../SalesManager/Widgets/custom_autocomplete_search.dart';

class InventoryReportForSMWeb extends StatelessWidget {
  InventoryReportForSMWeb({super.key});




  List<String> generateRoutes() {
    return List.generate(
      55,
      (index) => 'Route-${101 + index}',
    );
  }

  List<String> allColumns = [
    'Date',
    'Time',
    'Particulars',
    'Inventory In',
    'Inventory Out',
    'Balance'
  ];
  List<List<String>> allRows = [
    ['30/09/2024', '10:30 AM', 'Production Unit DXB', '100', '', '1485'],
    ['30/09/2024', '10:30 AM', 'Production Unit AUH', '80', '', '1385'],
    ['30/09/2024', '10:30 AM', 'Production Unit AUH', '', '50', '1385'],
    ['30/09/2024', '10:30 AM', 'Production Unit DXB', '100', '', '1485'],
    ['30/09/2024', '10:30 AM', 'Production Unit AUH', '80', '', '1385'],
    ['30/09/2024', '10:30 AM', 'Production Unit AUH', '', '50', '1385'],
    ['30/09/2024', '10:30 AM', 'Production Unit AUH', '', '50', '1385'],
    ['30/09/2024', '10:30 AM', 'Production Unit AUH', '', '50', '1385'],
    ['30/09/2024', '10:30 AM', 'Production Unit AUH', '', '50', '1385'],
  ];
  List<String> inventoryInColumns = [
    'Date',
    'Time',
    'Particulars',
    'Count',
    'Balance'
  ];
  List<List<String>> inventoryInRows = [
    ['30/09/2024', '10:30 AM', 'Production Unit DXB', '100', '1485'],
    ['30/09/2024', '10:30 AM', 'Production Unit AUH', '80', '1385'],
    ['30/09/2024', '10:30 AM', 'Production Unit AUH', '', '1385'],
    ['30/09/2024', '10:30 AM', 'Production Unit DXB', '100', '1485'],
    ['30/09/2024', '10:30 AM', 'Production Unit DXB', '100', '1485'],
    ['30/09/2024', '10:30 AM', 'Production Unit DXB', '100', '1485'],
    ['30/09/2024', '10:30 AM', 'Production Unit DXB', '100', '1485'],
    ['30/09/2024', '10:30 AM', 'Production Unit DXB', '100', '1485'],
    ['30/09/2024', '10:30 AM', 'Production Unit DXB', '100', '1485'],
  ];
  List<String> inventoryOutColumns = [
    'Date',
    'Time',
    'Particulars',
    'Count',
    'Balance'
  ];
  List<List<String>> inventoryOutRows = [
    ['30/09/2024', '10:30 AM', 'Production Unit DXB', '50', '753'],
    ['30/09/2024', '10:30 AM', 'Production Unit AUH', '80', '1385'],
    ['30/09/2024', '10:30 AM', 'Production Unit AUH', '', '1385'],
    ['30/09/2024', '10:30 AM', 'Production Unit DXB', '100', '1485'],
    ['30/09/2024', '10:30 AM', 'Production Unit DXB', '100', '1485'],
    ['30/09/2024', '10:30 AM', 'Production Unit DXB', '100', '1485'],
    ['30/09/2024', '10:30 AM', 'Production Unit DXB', '100', '1485'],
    ['30/09/2024', '10:30 AM', 'Production Unit DXB', '100', '1485'],
    ['30/09/2024', '10:30 AM', 'Production Unit DXB', '100', '1485'],
    ['30/09/2024', '10:30 AM', 'Production Unit DXB', '100', '1485'],
    ['30/09/2024', '10:30 AM', 'Production Unit DXB', '100', '1485'],
  ];
  List<String> routeColumns = [
    'Date',
    'Time',
    'Routes',
    'Loaded',
    'Unloaded',
    'Balance'
  ];

  List<String> executiveColumns = [
    'Date',
    'Time',
    'Executive',
    'Loaded',
    'Unloaded',
    'Balance'
  ];
  List<List<String>> routeRows = [
    ['30/09/2024', '08:00 AM', 'Route-121', '200', '', '2420'],
    ['30/09/2024', '10:30 AM', 'Production Unit AUH', '80', '40', '1385'],
    ['30/09/2024', '10:30 AM', 'Production Unit AUH', '', '20', '1385'],
    ['30/09/2024', '10:30 AM', 'Production Unit DXB', '100', '40', '1485'],
    ['30/09/2024', '10:30 AM', 'Production Unit DXB', '100', '40', '1485'],
    ['30/09/2024', '10:30 AM', 'Production Unit DXB', '100', '40', '1485'],
    ['30/09/2024', '10:30 AM', 'Production Unit DXB', '100', '40', '1485'],
    ['30/09/2024', '10:30 AM', 'Production Unit DXB', '100', '40', '1485'],
    ['30/09/2024', '10:30 AM', 'Production Unit DXB', '100', '40', '1485'],
  ];

  List<String> wareHouseColumns = [
    'Date',
    'Time',
    'Particulars',
    'Loaded',
    'Unloaded',
    'Balance'
  ];
  List<List<String>> wareHouseRows = [
    ['30/09/2024', '08:00 AM', 'Dubai', '200', '', '2420'],
    ['30/09/2024', '10:30 AM', 'Sharjah', '80', '40', '1385'],
    ['30/09/2024', '10:30 AM', 'Al Ain', '', '20', '1385'],
    ['30/09/2024', '10:30 AM', 'Al Ain', '', '20', '1385'],
    ['30/09/2024', '10:30 AM', 'Al Ain', '', '20', '1385'],
    ['30/09/2024', '10:30 AM', 'Al Ain', '', '20', '1385'],
    ['30/09/2024', '10:30 AM', 'Al Ain', '', '20', '1385'],
    ['30/09/2024', '10:30 AM', 'Al Ain', '', '20', '1385'],
    ['30/09/2024', '10:30 AM', 'Al Ain', '100', '40', '1485'],
  ];

  Widget _buildDataTable(
      List<String> columns, List<List<String>> rows, BuildContext context) {
    final double tableWidth = MediaQuery.of(context).size.width - 32;

    return SizedBox(
      width: double.infinity,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: ConstrainedBox(
          constraints: BoxConstraints(minWidth: tableWidth),
          child: Theme(
            data: Theme.of(context).copyWith(
              dataTableTheme: DataTableThemeData(
                headingTextStyle: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
                dataTextStyle: const TextStyle(fontSize: 14),
                horizontalMargin: 12,
                columnSpacing: 20,
                dividerThickness: 0.5,
                headingRowColor: MaterialStateProperty.all(blueF3FF),
              ),
            ),
            child: DataTable(
              border: TableBorder.all(
                color: Colors.white,
                width: 1.5,
              ),
              decoration: const BoxDecoration(
                color: Colors.white,
              ),
              columns: [
                const DataColumn(
                  label: Text(
                    'SL',
                    style: TextStyle(
                        color: black1111,
                        fontSize: 14,
                        fontWeight: FontWeight.w600),
                  ),
                ),
                ...columns.map((column) => DataColumn(
                      label: Text(
                        column,
                        style: const TextStyle(
                            color: black1111,
                            fontSize: 14,
                            fontWeight: FontWeight.w600),
                      ),
                    )),
              ],
              rows: List.generate(
                rows.length,
                (index) => DataRow(
                  color: MaterialStateProperty.all(
                    index.isEven ? Colors.white : whiteF5F5,
                  ),
                  cells: [
                    DataCell(Text(
                      '${index + 1}',
                      style: const TextStyle(
                          color: Color(0xFF545454),
                          fontSize: 14,
                          fontWeight: FontWeight.w600),
                    )),
                    ...rows[index].map((cell) => DataCell(Text(
                          cell,
                          style: const TextStyle(
                              color: Color(0xFF545454),
                              fontSize: 14,
                              fontWeight: FontWeight.w600),
                        ))),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _getTableForFilter(String filter, BuildContext context) {
    final value = Provider.of<StoreManagerWebProvider>(context, listen: false);
    switch (filter) {
      case 'All':
        return _buildDataTable(allColumns, allRows, context);
      case 'Inventory In':
        return _buildDataTable(inventoryInColumns, value.inventoryInRows, context);
      case 'Inventory Out':
        return _buildDataTable(inventoryOutColumns, value.inventoryOutRows, context);
      case 'Route':
        return _buildDataTable(routeColumns, value.routeRows, context);
      case 'SalesExecutive':
        return _buildDataTable(executiveColumns, value.executiveRow, context);
      case 'Warehouse':
        return _buildDataTable(wareHouseColumns, value.wareHouseRow, context);
      default:
        return _buildDataTable(allColumns, allRows, context);
    }
  }

  Widget _buildPagination() {
    return Container(
      decoration: const BoxDecoration(
        color: whiteFFFF,
        boxShadow: [
          BoxShadow(
            color: Color(0x1F000000),
            offset: Offset(0, -1),
            blurRadius: 16.6,
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton(
            icon: const Icon(Icons.chevron_left),
            onPressed: () {},
            color: Colors.grey,
          ),
          for (int i = 1; i <= 5; i++)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: TextButton(
                onPressed: () {},
                child: Text(
                  '$i',
                  style: TextStyle(
                    color: i == 1 ? const Color(0xFF3F9DE0) : Colors.grey,
                  ),
                ),
              ),
            ),
          const Text('...', style: TextStyle(color: Colors.grey)),
          TextButton(
            onPressed: () {},
            child: const Text('35', style: TextStyle(color: Colors.grey)),
          ),
          IconButton(
            icon: const Icon(Icons.chevron_right),
            onPressed: () {},
            color: Colors.grey,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
            child: Consumer<StoreManagerWebProvider>(
              builder: (context, filterProvider, child) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Filter Chips
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        width: MediaQuery.of(context).size.width - 32,
                        child: Row(
                          children: [
                            'All',
                            'Inventory In',
                            'Inventory Out',
                            'Route',
                            "SalesExecutive",
                            'Warehouse'
                          ].map((filter) {
                            return Expanded(
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 4),
                                child: InkWell(
                                  onTap: () {
                                    final value = Provider.of<StoreManagerWebProvider>(context, listen: false);
                                    value.getInventoryInOutReports("Inventory In");
                                    value.getInventoryInOutReports("Inventory Out");
                                    value.getRouteTransferReports();
                                    value.getExecutiveTransferReports();
                                    value.getWareHouseTransferReports();
                                    filterProvider.setSelectedFilter(filter);

                                  },
                                  child: Container(
                                    padding: const EdgeInsets.only(
                                        top: 8, bottom: 8, left: 16, right: 16),
                                    decoration: BoxDecoration(
                                      color: filterProvider.selectedFilter ==
                                              filter
                                          ? const Color(0xFF3F9DE0)
                                          : Colors.white,
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withOpacity(0.2),
                                          blurRadius: 6,
                                          spreadRadius: -0.25,
                                          offset: const Offset(0, 4),
                                        ),
                                      ],
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Image.asset(
                                          "assets/petBottles/inventoryIcon.png",
                                          scale: 3.5,
                                          color:
                                              filterProvider.selectedFilter ==
                                                      filter
                                                  ? Colors.white
                                                  : Colors.black,
                                        ),
                                        sizedBoxWT8,
                                        Text(
                                          filter,
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            color:
                                                filterProvider.selectedFilter ==
                                                        filter
                                                    ? Colors.white
                                                    : Colors.black,
                                            fontSize: 14,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                    ),
                    sizedBoxHT10,
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              if (filterProvider.selectedFilter == 'Route')
                              SizedBox(
                                  width: 164,
                                  child: CustomAutocomplete(
                                    showTitle: false,
                                    title: "",
                                    hintText: "select Route",
                                    options: const [

                                    ],
                                    onSelected: (String selection) {},
                                    borderRadius: 14,
                                  )),
                              sizedBoxWT10,
                              SizedBox(
                                width: 164,
                                child:
                                    _buildDateField('From Date', true, context),
                              ),
                              sizedBoxWT10,
                              SizedBox(
                                width: 164,
                                child:
                                    _buildDateField('To Date', false, context),
                              ),
                              sizedBoxWT30,
                              Expanded(
                                  child:
                                      _buildDropdown('Filled 5 Gallon Bottle')),
                            ],
                          ),
                        ],
                      ),
                    ),
                    sizedBoxHT20,
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          SizedBox(
                            width: 254,
                            child:
                                _buildBalanceCard('Opening Balance', '2,152'),
                          ),
                          sizedBoxWT10,
                          SizedBox(
                            width: 254,
                            child:
                                _buildBalanceCard('Closing Balance', '2,000'),
                          ),
                        ],
                      ),
                    ),

                    // Data Table
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: _getTableForFilter(
                          filterProvider.selectedFilter, context),
                    ),
                    // Pagination
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: _buildPagination(),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDateField(String label, bool isFromDate, BuildContext context) {
    return GestureDetector(
      onTap: () async {
        DateTime? selectedDate = await showDatePicker(
          context: context,
          initialDate: DateTime.now(),
          firstDate: DateTime(2000),
          lastDate: DateTime(2100),
        );

        if (selectedDate != null) {
          final dateProvider =
              Provider.of<StoreManagerWebProvider>(context, listen: false);
          if (isFromDate) {
            dateProvider.setFromDate(selectedDate);
          } else {
            dateProvider.setToDate(selectedDate);
          }
        }
      },
      child: Consumer<StoreManagerWebProvider>(
        builder: (context, dateProvider, child) {
          String displayText = label;
          final dateFormatter = DateFormat('MM/dd/yyyy');
          if (isFromDate && dateProvider.fromDate != null) {
            displayText = dateFormatter.format(dateProvider.fromDate!);
          } else if (!isFromDate && dateProvider.toDate != null) {
            displayText = dateFormatter.format(dateProvider.toDate!);
          }

          return Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(40, 12, 12, 12),
                  child: Text(
                    displayText,
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontSize: 14,
                    ),
                  ),
                ),
                const Positioned(
                  left: 12,
                  top: 12,
                  child: Icon(Icons.calendar_month_outlined,
                      size: 20, color: Colors.black),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildDropdown(String hint) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          hint: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              hint,
              style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: 14,
              ),
            ),
          ),
          items: [],
          onChanged: (value) {},
          isExpanded: true,
          icon: const Padding(
            padding: EdgeInsets.only(right: 12),
            child: Icon(Icons.keyboard_arrow_down, color: Colors.grey),
          ),
        ),
      ),
    );
  }

  Widget _buildBalanceCard(String title, String value) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: blueEDFF,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: GoogleFonts.poppins(
                textStyle: TextStyle(
                  fontSize: 14,
                  fontWeight: wt600,
                  color: black1111,
                ),
              )),
          sizedBoxHT3,
          Text(value,
              style: GoogleFonts.poppins(
                textStyle: TextStyle(
                  fontSize: 16,
                  fontWeight: wt600,
                  color: black2129,
                ),
              )),
        ],
      ),
    );
  }
}


class CustomAutocomplete extends StatelessWidget {
  final String title;
  final String hintText;
  final double? hintTextSize;
  final Color? hintTextColor;
  final FontWeight? hintTextWeight;
  final List<String> options;
  final void Function(String) onSelected;
  final TextStyle? titleStyle;
  final TextStyle? optionStyle;
  final double borderRadius;
  final double? width;
  final double? height;
  final Color? borderColor;
  final bool showTitle;
  final bool showShadow;
  final Color? backgroundColor;
  final TextEditingController? controller;  // Added controller parameter

  const CustomAutocomplete({
    super.key,
    required this.title,
    required this.hintText,
    required this.options,
    required this.onSelected,
    this.titleStyle,
    this.optionStyle,
    this.borderRadius = 8.0,
    this.height,
    this.borderColor,
    this.showTitle = true,
    this.width,
    this.showShadow = false,
    this.backgroundColor,
    this.hintTextSize,
    this.hintTextColor,
    this.hintTextWeight,
    this.controller,  // Added this.controller
  });

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (showTitle) const SizedBox(height: 10),
        if (showTitle)
          Align(
            alignment: const Alignment(-0.88, 0),
            child: Text(
              title,
              style: titleStyle ??
                  GoogleFonts.poppins(
                    textStyle: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
            ),
          ),
        if (showTitle) const SizedBox(height: 1),
        Container(
          height: height,
          width: width,
          decoration: BoxDecoration(
            color: backgroundColor ?? Colors.white,
            borderRadius: BorderRadius.circular(borderRadius),
            border: Border.all(color: borderColor ?? Colors.grey[300]!),
            boxShadow: showShadow
                ? [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                offset: const Offset(0, 4),
                blurRadius: 8,
                spreadRadius: -1,
              ),
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                offset: const Offset(0, 4),
                blurRadius: 10,
                spreadRadius: -1,
              ),
            ]
                : [],
          ),
          child: Autocomplete<String>(
            optionsBuilder: (TextEditingValue textEditingValue) {
              return options
                  .where((String option) => option
                  .toLowerCase()
                  .contains(textEditingValue.text.toLowerCase()))
                  .toList();
            },
            displayStringForOption: (String option) => option,
            fieldViewBuilder: (
                BuildContext context,
                TextEditingController fieldTextEditingController,
                FocusNode fieldFocusNode,
                VoidCallback onFieldSubmitted,
                ) {
              // Use the provided controller if available
              final effectiveController = controller ?? fieldTextEditingController;

              return TextField(
                controller: effectiveController,
                focusNode: fieldFocusNode,
                decoration: InputDecoration(
                  contentPadding:
                  const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  border: const OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                    borderSide:
                    BorderSide(width: 0.5, color: Colors.transparent),
                  ),
                  hintText: hintText,
                  hintStyle: TextStyle(
                    color: hintTextColor ?? const Color(0xFF545454),
                    fontSize: hintTextSize ?? 14,
                    fontWeight: hintTextWeight ?? FontWeight.w400,
                  ),
                  suffixIcon: GestureDetector(
                    onTap: () {
                      fieldFocusNode.requestFocus();
                    },
                    child: const Icon(Icons.keyboard_arrow_down,
                        color: Color(0xFF545454)),
                  ),
                ),
                style: const TextStyle(
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                  color: Color(0xFF545454),
                ),
              );
            },
            onSelected: onSelected,
            optionsViewBuilder: (
                BuildContext context,
                AutocompleteOnSelected<String> onSelected,
                Iterable<String> options,
                ) {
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
                                    style: optionStyle ??
                                        const TextStyle(
                                          fontWeight: FontWeight.w500,
                                          color: Color(0xFF545454),
                                        )),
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
      ],
    );
  }
}