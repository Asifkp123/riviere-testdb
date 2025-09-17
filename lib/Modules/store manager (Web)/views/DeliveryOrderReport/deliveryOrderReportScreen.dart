import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/store_manager_web_controller.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../SalesManager/Widgets/custom_autocomplete_search.dart';
import '../../../SalesManager/modalClass/deliveryOrdelModel.dart';

class DeliveryOrderReportScreen extends StatelessWidget {
  DeliveryOrderReportScreen({super.key});

  List<String> allColumns = [
    'Route',
    'Total Load',
    'Balance',
    'Damage',
    'Total Sales',
    'Empty',
    'New Agreements',
    'Extra Agreements',
    'Return Agreements',
    'Cancel Agreements',
    'Lost Agreements',
    'Missing',
    'Excess',
  ];

  Widget _buildDataTable(List<Map<String, dynamic>> routeData, Map<String, dynamic>? totalRow, BuildContext context) {
    final double tableWidth = MediaQuery.of(context).size.width - 32;
    List<List<String>> rows = routeData.map((route) {
      return [
        route['routeName']?.toString() ?? '',
        route['totalLoad']?.toString() ?? '0',
        route['balance']?.toString() ?? '0',
        route['damage']?.toString() ?? '0',
        route['totalSales']?.toString() ?? '0',
        route['empty']?.toString() ?? '0',
        route['newAgreements']?.toString() ?? '0',
        route['extraAgreements']?.toString() ?? '0',
        route['returnAgreements']?.toString() ?? '0',
        route['cancelAgreements']?.toString() ?? '0',
        route['lostAgreements']?.toString() ?? '0',
        route['missing']?.toString() ?? '0',
        route['excess']?.toString() ?? '0',
      ];
    }).toList();

    if (totalRow != null) {
      rows.add([
        'Total',
        totalRow['totalLoad']?.toString() ?? '0',
        totalRow['balance']?.toString() ?? '0',
        totalRow['damage']?.toString() ?? '0',
        totalRow['totalSales']?.toString() ?? '0',
        totalRow['empty']?.toString() ?? '0',
        totalRow['newAgreements']?.toString() ?? '0',
        totalRow['extraAgreements']?.toString() ?? '0',
        totalRow['returnAgreements']?.toString() ?? '0',
        totalRow['cancelAgreements']?.toString() ?? '0',
        totalRow['lostAgreements']?.toString() ?? '0',
        totalRow['missing']?.toString() ?? '0',
        totalRow['excess']?.toString() ?? '0',
      ]);
    }

    if (rows.isEmpty) {
      return Center(
        child: Text(
          'No data available for the selected filters.',
          style: TextStyle(
            color: Colors.grey.shade600,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
      );
    }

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
                headingRowColor: MaterialStateProperty.all(Color(0xFFE3F2FD)),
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
                      color: Color(0xFF111111),
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                ...allColumns.map((column) => DataColumn(
                  label: Text(
                    column,
                    style: const TextStyle(
                      color: Color(0xFF111111),
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                )),
              ],
              rows: List.generate(
                rows.length,
                    (index) => DataRow(
                  color: MaterialStateProperty.all(
                    rows[index][0] == 'Total'
                        ? Colors.grey.shade200
                        : (index.isEven ? Colors.white : Color(0xFFF5F5F5)),
                  ),
                  cells: [
                    DataCell(Text(
                      rows[index][0] == 'Total' ? '' : '${index + 1}',
                      style: TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: rows[index][0] == 'Total' ? FontWeight.w700 : FontWeight.w600,
                      ),
                    )),
                    ...rows[index].map((cell) => DataCell(Text(
                      cell,
                      style: TextStyle(
                        color: Color(0xFF545454),
                        fontSize: 14,
                        fontWeight: rows[index][0] == 'Total' ? FontWeight.w700 : FontWeight.w600,
                      ),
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

  Widget _buildDateFieldCurrentReport(String label, BuildContext context) {
    return GestureDetector(
      onTap: () async {
        final dateProvider = Provider.of<StoreManagerWebProvider>(context, listen: false);
        DateTime initialDate = dateProvider.selectedDate ?? DateTime.now();
        DateTime? pickedDate = await showDatePicker(
          context: context,
          initialDate: initialDate,
          firstDate: DateTime(2000),
          lastDate: DateTime.now(),
        );
        if (pickedDate != null) {
          print("Selected date: $pickedDate");
          dateProvider.setSelectedDate(pickedDate);
          await dateProvider.getDeliveryOrder(pickedDate);
        }
      },
      child: Consumer<StoreManagerWebProvider>(
        builder: (context, dateProvider, child) {
          final dateFormatter = DateFormat('dd/MM/yyyy');
          String displayText = dateProvider.selectedDate != null
              ? dateFormatter.format(dateProvider.selectedDate!)
              : label;
          return Container(
            height: 50,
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
                      color: dateProvider.selectedDate != null ? Colors.black : Colors.grey.shade600,
                      fontSize: 14,
                    ),
                  ),
                ),
                const Positioned(
                  left: 12,
                  top: 12,
                  child: Icon(Icons.calendar_month_outlined, size: 20, color: Colors.black),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<StoreManagerWebProvider>(
      builder: (context44,filterProvider, child) {
        return Scaffold(
          backgroundColor: const Color(0xFFF4F4F4),
          body: Padding(
            padding: const EdgeInsets.all(16.0),
            child: SingleChildScrollView( // Added for vertical scrolling
              child: Column(
                children: [
                  Container(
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
                            // Padding(
                            //   padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                            //   child: Column(
                            //     children: [
                            //       Row(
                            //         children: [
                            //           SizedBox(
                            //             width: 200,
                            //             child: _buildDateFieldCurrentReport('Select Date', context),
                            //           ),
                            //           SizedBox(width: 10),
                            //           SizedBox(
                            //             width: 300,
                            //             child: RouteSelectionWidget(width: 800),
                            //           ),
                            //         ],
                            //       ),
                            //     ],
                            //   ),
                            // ),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                              child: Column(
                                children: [
                                  Row(
                                    children: [
                                      SizedBox(
                                        width: 200,
                                        child: _buildDateFieldCurrentReport('Select Date', context),
                                      ),
                                      SizedBox(width: 10),
                                      SizedBox(
                                        width: 300,
                                        child: RouteSelectionWidget(width: 800),
                                      ),
                                      Expanded(
                                        child: ElevatedButton(
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor:blue3F9D,
                                            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                                            shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(8),
                                            ),
                                          ),
                                          onPressed: () {
                                            DateTime today = DateTime.now();
                                            filterProvider.getProductsReport(today);
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (context) => ProductsReportScreen(),
                                              ),
                                            );
                                          },
                                          child: Text(
                                            "Products",
                                            style: GoogleFonts.poppins(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w600,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16),
                              child: _buildDataTable(
                                filterProvider.routeDataList,
                                filterProvider.totalRowData,
                                context,
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                  SizedBox(height: 35),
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
  bool _routesLoaded = false;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_routesLoaded) {
        final provider = Provider.of<StoreManagerWebProvider>(context, listen: false);
        print("Provider: $provider");
        print("Current Staff Details: ${provider.currentStaffDetails}");
        String userRegion = provider.currentStaffDetails?.staffRegionId ?? "";
        print("User Region (staffRegionId): $userRegion");
        if (userRegion.isNotEmpty) {
          print("Loading routes for region: $userRegion");
          provider.loadRoutes(userRegion);
          _routesLoaded = true;
        } else {
          print("No user region found. Routes not loaded.");
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: Colors.grey.withOpacity(0.23),
          width: 1,
        ),
      ),
      child: Consumer<StoreManagerWebProvider>(
        builder: (context, provider, child) {
          return Autocomplete<String>(
            optionsBuilder: (TextEditingValue textEditingValue) {
              if (provider.assignedRoutes.isEmpty) {
                return ['No assigned routes'];
              }
              return provider.assignedRoutes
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
              final parentValue = Provider.of<StoreManagerWebProvider>(context, listen: false);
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
                  contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
                  border: const OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                    borderSide: BorderSide.none,
                  ),
                  hintText: " Routes",
                  hintStyle: TextStyle(
                    color: grey5454,
                    fontSize: 14,
                    fontFamily: 'Poppins',
                    fontWeight: wt500,
                    height: 0,
                  ),
                  suffixIcon: provider.selectedForStock.isEmpty
                      ? GestureDetector(
                    onTap: () => fieldFocusNode.requestFocus(),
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
              provider.applyRouteReportFiltersdeliveryOrder(); // Fixed typo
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
                                Text(
                                  option,
                                  style: TextStyle(fontWeight: wt500, color: grey5454),
                                ),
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



class ProductsReportScreen extends StatelessWidget {
  const ProductsReportScreen({super.key});

  Widget _buildDataTable(List<Map<String, dynamic>> productDataList, Map<String, dynamic>? totalRow, BuildContext context,) {
    final double tableWidth = MediaQuery.of(context).size.width - 32;
    final provider = Provider.of<StoreManagerWebProvider>(context);
    List<String> productNames = provider.productNames ?? [];


    List<String> columns = [
      'SL',
      'Route',
      ...productNames.expand((product) => ['Issued $product', 'Return $product']).toList(),
    ];


    List<List<String>> rows = productDataList.map((routeData) {
      return [
        routeData['routeName']?.toString() ?? '',
        routeData['routeName']?.toString() ?? '',
        ...productNames.expand((product) => [
          routeData['issued_$product']?.toString() ?? '0',
          routeData['return_$product']?.toString() ?? '0',
        ]).toList(),
      ];
    }).toList();

    // Add total row
    if (totalRow != null) {
      rows.add([
        '', // SL empty for Total
        'Total',
        ...productNames.expand((product) => [
          totalRow['issued_$product']?.toString() ?? '0',
          totalRow['return_$product']?.toString() ?? '0',
        ]).toList(),
      ]);
    }

    if (rows.isEmpty) {
      return Center(
        child: Text(
          'No data available for the selected filters.',
          style: TextStyle(
            color: Colors.grey.shade600,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
      );
    }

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
                headingRowColor: MaterialStateProperty.all(const Color(0xFFE3F2FD)),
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
              columns: columns.map((column) => DataColumn(
                label: Text(
                  column,
                  style: const TextStyle(
                    color: Color(0xFF111111),
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              )).toList(),
              rows: List.generate(
                rows.length,
                    (index) => DataRow(
                  color: MaterialStateProperty.all(
                    rows[index][1] == 'Total'
                        ? Colors.grey.shade200
                        : (index.isEven ? Colors.white : const Color(0xFFF5F5F5)),
                  ),
                  cells: [
                    DataCell(
                      Text(
                        rows[index][1] == 'Total' ? '' : '${index + 1}',
                        style: TextStyle(
                          color: const Color(0xFF545454),
                          fontSize: 14,
                          fontWeight: rows[index][1] == 'Total'
                              ? FontWeight.w700
                              : FontWeight.w600,
                        ),
                      ),
                    ),
                    ...rows[index].sublist(1).map((cell) => DataCell(
                      Text(
                        cell,
                        style: TextStyle(
                          color: const Color(0xFF545454),
                          fontSize: 14,
                          fontWeight: rows[index][1] == 'Total'
                              ? FontWeight.w700
                              : FontWeight.w600,
                        ),
                      ),
                    )),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDateFieldProductsReport(String label, BuildContext context) {
    return GestureDetector(
      onTap: () async {
        final dateProvider = Provider.of<StoreManagerWebProvider>(context, listen: false);
        DateTime initialDate = dateProvider.selectedDate ?? DateTime.now();
        DateTime? pickedDate = await showDatePicker(
          context: context,
          initialDate: initialDate,
          firstDate: DateTime(2000),
          lastDate: DateTime.now(),
        );
        if (pickedDate != null) {
          print("Selected date: $pickedDate");
          dateProvider.setSelectedDate(pickedDate);
          await dateProvider.getProductsReport(pickedDate);
        }
      },
      child: Consumer<StoreManagerWebProvider>(
        builder: (context, dateProvider, child) {
          final dateFormatter = DateFormat('dd/MM/yyyy');
          String displayText = dateProvider.selectedDate != null
              ? dateFormatter.format(dateProvider.selectedDate!)
              : label;
          return Container(
            height: 50,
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
                      color: dateProvider.selectedDate != null
                          ? Colors.black
                          : Colors.grey.shade600,
                      fontSize: 14,
                    ),
                  ),
                ),
                const Positioned(
                  left: 12,
                  top: 12,
                  child: Icon(Icons.calendar_month_outlined, size: 20, color: Colors.black),
                ),
              ],
            ),
          );
        },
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
          child: Column(
            children: [
              Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(12),
                    topRight: Radius.circular(12),
                  ),
                ),
                child: Consumer<StoreManagerWebProvider>(
                  builder: (context, provider, child) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  SizedBox(
                                    width: 200,
                                    child: _buildDateFieldProductsReport('Select Date', context),
                                  ),
                                  const SizedBox(width: 10),
                                  const SizedBox(
                                    width: 300,
                                    child: RouteSelectionWidget(width: 800),
                                  ),

                                ],
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: _buildDataTable(
                            provider.productDataList ?? [],
                            provider.productTotalRow,
                            context,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
              const SizedBox(height: 35),
            ],
          ),
        ),
      ),
    );
  }
}