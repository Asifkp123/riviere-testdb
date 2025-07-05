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




  List<String> generateRoutes() {
    return List.generate(
      55,
          (index) => 'Route-${101 + index}',
    );
  }

  List<String> allColumns = [
    'Route',
    'Total Load',
    'Balance',
    'Damage',
    'Total Sales',
    'Empty',
    'New Agreements',
    'Extra Agreements',
    // 'Deposit',
    'Return Agreements',
    // 'Deposit',
    'Cancel Agreements',
    'Lost Agreements ',
    'Missing',
    'Excess',
    'Issued H&C Dispenser',
    'Issued Mini Dispenser',
    'Issued Pump',
    'Issued Cup Holder',
    'Issued Tissue',
   'Return H&C Dispenser',
    'Return Mini Dispenser',
    'Return Pump',
    'Return Cup Holder',
    'Return Tissue',

  ];



  Widget _buildDataTable(
      List<String> columns, List<DeliveryOrder> orders, DeliveryOrder? totalRow, BuildContext context) {
    final double tableWidth = MediaQuery.of(context).size.width - 32;

    // Convert delivery orders to table rows
    List<List<String>> rows = orders.map((order) {
      return [
        order.route,
        order.totalLoad.toString(),
        order.balance.toString(),
        order.damage.toString(),
        order.totalSales.toString(),
        order.empty.toString(),
        order.newAgreements.toString(),
        order.extraAgreements.toString(),
        // order.deposit.toString(),
        order.returnAgreements.toString(),
        // order.deposit.toString(), // Duplicate 'Deposit' column as per allColumns
        order.cancelAgreements.toString(),
        order.lostAgreements.toString(),
        order.missing.toString(),
        order.excess.toString(),
        order.issuedHCDispenser.toString(),
        order.issuedMiniDispenser.toString(),
        order.issuedPump.toString(),
        order.issuedCupHolder.toString(),
        order.issuedTissue.toString(),
        order.returnHCDispenser.toString(),
        order.returnMiniDispenser.toString(),
        order.returnPump.toString(),
        order.returnCupHolder.toString(),
        order.returnTissue.toString(),
      ];
    }).toList();

    // Add total row if available
    if (totalRow != null) {
      rows.add([
        totalRow.route,
        totalRow.totalLoad.toString(),
        totalRow.balance.toString(),
        totalRow.damage.toString(),
        totalRow.totalSales.toString(),
        totalRow.empty.toString(),
        totalRow.newAgreements.toString(),
        totalRow.extraAgreements.toString(),
        // totalRow.deposit.toString(),
        totalRow.returnAgreements.toString(),
        // totalRow.deposit.toString(),
        totalRow.cancelAgreements.toString(),
        totalRow.lostAgreements.toString(),
        totalRow.missing.toString(),
        totalRow.excess.toString(),
        totalRow.issuedHCDispenser.toString(),
        totalRow.issuedMiniDispenser.toString(),
        totalRow.issuedPump.toString(),
        totalRow.issuedCupHolder.toString(),
        totalRow.issuedTissue.toString(),
        totalRow.returnHCDispenser.toString(),
        totalRow.returnMiniDispenser.toString(),
        totalRow.returnPump.toString(),
        totalRow.returnCupHolder.toString(),
        totalRow.returnTissue.toString(),
      ]);
    }

    // Handle empty state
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
                    rows[index][0] == 'Total' ? Colors.grey.shade200 : (index.isEven ? Colors.white : whiteF5F5),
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


  Widget _buildPagination() {
    return Consumer<StoreManagerWebProvider>(
      builder: (context, provider, child) {
        final totalPages = provider.totalPages;
        final currentPage = provider.currentPage;

        // If there are no pages, return an empty container
        if (totalPages == 0) {
          return const SizedBox.shrink();
        }

        // Determine the range of pages to display
        const maxPagesToShow = 5;
        int startPage = (currentPage - (maxPagesToShow ~/ 2)).clamp(1, totalPages);
        int endPage = (startPage + maxPagesToShow - 1).clamp(1, totalPages);
        startPage = (endPage - maxPagesToShow + 1).clamp(1, totalPages);

        List<Widget> pageButtons = [];

        // Add page buttons dynamically
        for (int i = startPage; i <= endPage; i++) {
          pageButtons.add(
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: TextButton(
                onPressed: () {
                  provider.setPage(i);
                },
                child: Text(
                  '$i',
                  style: TextStyle(
                    color: i == currentPage ? const Color(0xFF3F9DE0) : Colors.grey,
                  ),
                ),
              ),
            ),
          );
        }

        // Add ellipsis and last page if needed
        if (endPage < totalPages) {
          pageButtons.add(const Text('...', style: TextStyle(color: Colors.grey)));
          pageButtons.add(
            TextButton(
              onPressed: () {
                provider.setPage(totalPages);
              },
              child: Text(
                '$totalPages',
                style: const TextStyle(color: Colors.grey),
              ),
            ),
          );
        }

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
                onPressed: currentPage > 1
                    ? () {
                  provider.setPage(currentPage - 1);
                }
                    : null,
                color: Colors.grey,
              ),
              ...pageButtons,
              IconButton(
                icon: const Icon(Icons.chevron_right),
                onPressed: currentPage < totalPages
                    ? () {
                  provider.setPage(currentPage + 1);
                }
                    : null,
                color: Colors.grey,
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            SingleChildScrollView(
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

                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 10),
                          child: Column(
                            children: [
                              Row(
                                children: [

                                  SizedBox(
                                    width: 200,
                                    child:
                                    _buildDateFieldCurrentReport('Select Date', context),
                                  ),
                                  sizedBoxWT10,

                                    SizedBox(
                                        width: 300,
                                        child:RouteSelectionWidget(width: 800,)
                                    ),



                                  // sizedBoxWT10,
                                  //   Expanded(
                                  //     child: _buildExecutiveDropdown("Select Executive", context),
                                  //   ),

                                ],
                              ),
                            ],
                          ),
                        ),


                        // Data Table
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: _buildDataTable(
                            allColumns,
                            Provider.of<StoreManagerWebProvider>(context).deliveryOrderList,
                            Provider.of<StoreManagerWebProvider>(context).totalRow,
                            context,
                          ),
                        ),

                      ],
                    );
                  },
                ),
              ),
            ),
            // Pagination
            sizedBoxHT35,
            Padding(
              padding: const EdgeInsets.all(16),
              child: _buildPagination(),
            ),
          ],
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
          await dateProvider.getDeliveryOrder(pickedDate); // Fetch data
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




  // // SaleseExecutive.....
  // Widget _buildExecutiveDropdown(String hint, BuildContext context) {
  //   return Consumer<StoreManagerWebProvider>(
  //     builder: (context, provider, child) {
  //       return Container(
  //         height: 50,
  //         decoration: BoxDecoration(
  //           border: Border.all(color: Colors.grey.shade300),
  //           borderRadius: BorderRadius.circular(8),
  //         ),
  //         child: DropdownButtonHideUnderline(
  //           child: DropdownButton<String>(
  //             value: provider.selectedExecutiveForCurrentReport,
  //             hint: Padding(
  //               padding: const EdgeInsets.only(left: 12),
  //               child: Text(
  //                 hint,
  //                 style: TextStyle(
  //                   color: Colors.grey.shade600,
  //                   fontSize: 14,
  //                 ),
  //               ),
  //             ),
  //             items: provider.salesExecutiveNames.map((executive) {
  //               return DropdownMenuItem<String>(
  //                 value: executive,
  //                 child: Padding(
  //                   padding: const EdgeInsets.only(left: 12),
  //                   child: Text(executive),
  //                 ),
  //               );
  //             }).toList(),
  //             onChanged: (value) {
  //
  //               provider.setSelectedForCurrentExecutiveReport(value!);
  //               provider.applyExecutiveReportFilters();
  //             },
  //             isExpanded: true,
  //             icon: const Padding(
  //               padding: EdgeInsets.only(right: 12),
  //               child: Icon(Icons.keyboard_arrow_down, color: Colors.grey),
  //             ),
  //           ),
  //         ),
  //       );
  //     },
  //   );
  // }




  // Widget _buildDropdown(String hint) {
  //   return Consumer<StoreManagerWebProvider>(
  //     builder: (context, productProvider, child) {
  //       // Determine selected value based on the selected filter
  //
  //
  //       return Container(
  //         height: 50, // Consistent height
  //         decoration: BoxDecoration(
  //           border: Border.all(color: Colors.grey.shade300),
  //           borderRadius: BorderRadius.circular(8),
  //         ),
  //         child: DropdownButtonHideUnderline(
  //           child: DropdownButton<String>(
  //             value: selectedValue, // Selected value dynamically updates
  //             hint: Padding(
  //               padding: const EdgeInsets.only(left: 12), // Left padding
  //               child: Text(
  //                 hint,
  //                 style: TextStyle(
  //                   color: Colors.grey.shade600,
  //                   fontSize: 14,
  //                 ),
  //               ),
  //             ),
  //             items: productProvider.allProducts.map((product) {
  //               return DropdownMenuItem<String>(
  //                 value: product.productId,
  //                 child: Padding(
  //                   padding: const EdgeInsets.only(left: 12), // Left padding for text
  //                   child: Text(product.productName),
  //                 ),
  //               );
  //             }).toList(),
  //             onChanged: (value) {
  //
  //
  //             },
  //             isExpanded: true,
  //             icon: const Padding(
  //               padding: EdgeInsets.only(right: 12),
  //               child: Icon(Icons.keyboard_arrow_down, color: Colors.grey),
  //             ),
  //             selectedItemBuilder: (BuildContext context) {
  //               return productProvider.allProducts.map((product) {
  //                 return Align(
  //                   alignment: Alignment.centerLeft, // Center-left alignment
  //                   child: Padding(
  //                     padding: const EdgeInsets.only(left: 12), // Left padding
  //                     child: Text(
  //                       product.productName,
  //                       style: TextStyle(
  //                         color: Colors.black,
  //                         fontSize: 14,
  //                       ),
  //                     ),
  //                   ),
  //                 );
  //               }).toList();
  //             },
  //           ),
  //         ),
  //       );
  //     },
  //   );
  // }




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




