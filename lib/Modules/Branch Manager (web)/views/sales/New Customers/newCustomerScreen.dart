import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:flutter/cupertino.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/Provider/branchManager_sales_provider.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Providers/MainProvider.dart';
import '../../../../Customer Care Manager(web)/widgets/widget_for_customer_care_manager.dart';
import '../../../../SalesManager/Widgets/custom_autocomplete_search.dart';
import '../../../Branch Controller/salesProvider.dart';
import '../Sales Men/models/NewCustomerModel.dart';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shared_preferences/shared_preferences.dart';

class NewCustomerScreen extends StatefulWidget {
  final String from;
  final String? regionId;
  final String? regionName;
  const NewCustomerScreen({super.key, required this.from, this.regionId, this.regionName});

  @override
  State<NewCustomerScreen> createState() => _NewCustomerScreenState();
}

class _NewCustomerScreenState extends State<NewCustomerScreen> {
  List<String> _assignedRegionNames = [];
  List<String> _assignedRegionIds = [];
  String _selectedRegionId = '';
  String _selectedRegionName = '';
  bool _isLoadingRegions = true;

  @override
  void initState() {
    super.initState();
    _loadAssignedRegions();
  }

  Future<void> _loadAssignedRegions() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> names = prefs.getStringList('bmRegionNames') ?? [];
    List<String> ids = prefs.getStringList('bmRegionIds') ?? [];

    if (names.isEmpty) {
      final singleRegion = widget.regionName ?? prefs.getString('region') ?? '';
      final singleId = widget.regionId ?? prefs.getString('regionId') ?? '';
      if (singleRegion.isNotEmpty) {
        names = [singleRegion];
        ids = [singleId];
      }
    }

    if (names.isEmpty || names.length <= 1) {
      try {
        final phone = prefs.getString('phoneNumber') ?? '';
        if (phone.isNotEmpty) {
          final snap = await FirebaseFirestore.instance
              .collection('STAFF_DETAILS')
              .where('STAFF_PHONE_NUMBER', isEqualTo: phone)
              .where('STAFF_JOB_ROLE', isEqualTo: 'Branch Manager')
              .limit(1)
              .get();
          if (snap.docs.isNotEmpty) {
            final data = snap.docs.first.data();
            List<String> fetchedNames = [];
            if (data['STAFF_REGION'] is List) {
              fetchedNames = (data['STAFF_REGION'] as List)
                  .map((e) => e.toString().trim())
                  .where((e) => e.isNotEmpty)
                  .toList();
            } else if (data['STAFF_REGION'] != null &&
                data['STAFF_REGION'].toString().isNotEmpty) {
              fetchedNames = data['STAFF_REGION']
                  .toString()
                  .split(',')
                  .map((e) => e.trim())
                  .where((e) => e.isNotEmpty)
                  .toList();
            }

            List<String> fetchedIds = [];
            if (data['STAFF_REGION_ID'] is List) {
              fetchedIds = (data['STAFF_REGION_ID'] as List)
                  .map((e) => e.toString().trim())
                  .where((e) => e.isNotEmpty)
                  .toList();
            } else if (data['STAFF_REGION_ID'] != null &&
                data['STAFF_REGION_ID'].toString().isNotEmpty) {
              fetchedIds = data['STAFF_REGION_ID']
                  .toString()
                  .split(',')
                  .map((e) => e.trim())
                  .where((e) => e.isNotEmpty)
                  .toList();
            }

            if (fetchedNames.isNotEmpty) {
              names = fetchedNames;
              ids = fetchedIds;
              await prefs.setStringList('bmRegionNames', names);
              await prefs.setStringList('bmRegionIds', ids);
            }
          }
        }
      } catch (e) {
        print("Error fetching regions in NewCustomerScreen: $e");
      }
    }

    String initialId = widget.regionId ?? prefs.getString('regionId') ?? '';
    String initialName = widget.regionName ?? prefs.getString('region') ?? '';

    if (initialId.isEmpty && ids.isNotEmpty) {
      initialId = ids.first;
      initialName = names.isNotEmpty ? names.first : '';
    } else if (initialName.isEmpty && names.isNotEmpty) {
      int idx = ids.indexOf(initialId);
      if (idx != -1 && idx < names.length) {
        initialName = names[idx];
      } else {
        initialName = names.first;
      }
    }

    if (mounted) {
      setState(() {
        _assignedRegionNames = names;
        _assignedRegionIds = ids;
        _selectedRegionId = initialId;
        _selectedRegionName = initialName;
        _isLoadingRegions = false;
      });

      _fetchDataForSelectedRegion();
    }
  }

  void _fetchDataForSelectedRegion() {
    final bmSalesProvider = Provider.of<BranchManagerSalesProvider>(context, listen: false);
    bmSalesProvider.fetchRoutesByRegion(regionName: _selectedRegionName, regionId: _selectedRegionId);
    bmSalesProvider.getBranchAllNewCustomers(widget.from, '', regionId: _selectedRegionId);
  }

  void _onRegionSelected(String id, String name) {
    setState(() {
      _selectedRegionId = id;
      _selectedRegionName = name;
    });
    _fetchDataForSelectedRegion();
  }

  Widget _buildRegionDropdown() {
    if (_isLoadingRegions) {
      return Container(
        height: 48,
        width: 170,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.grey.withOpacity(0.34)),
        ),
        child: const Center(
          child: SizedBox(
            width: 18,
            height: 18,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        ),
      );
    }

    if (_assignedRegionIds.isEmpty) {
      return const SizedBox();
    }

    return Container(
      height: 48,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.withOpacity(0.34)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          dropdownColor: Colors.white,
          value: _assignedRegionIds.contains(_selectedRegionId)
              ? _selectedRegionId
              : (_assignedRegionIds.isNotEmpty ? _assignedRegionIds.first : null),
          icon: const Icon(Icons.arrow_drop_down, color: Colors.black87),
          elevation: 2,
          style: GoogleFonts.poppins(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
          onChanged: (String? newId) {
            if (newId != null && newId != _selectedRegionId) {
              int index = _assignedRegionIds.indexOf(newId);
              String newName = (index != -1 && index < _assignedRegionNames.length)
                  ? _assignedRegionNames[index]
                  : '';
              _onRegionSelected(newId, newName);
            }
          },
          items: List.generate(_assignedRegionIds.length, (index) {
            final id = _assignedRegionIds[index];
            final name = index < _assignedRegionNames.length
                ? _assignedRegionNames[index]
                : id;
            return DropdownMenuItem<String>(
              value: id,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.location_on_outlined, size: 16, color: blue3F9D),
                  const SizedBox(width: 6),
                  Text(
                    name,
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            );
          }),
        ),
      ),
    );
  }
  List<String> generateRoutes() {
    return List.generate(
      55,
      (index) => 'Route-${101 + index}',
    );
  }

  List<String> allColumns = [
    'SL',
    'Route',
    'Customer',
    'Joined Date',
    'Sales Executive',
    'Initial Bottles',
    'DSR Bottles',
    'This Week',
    'Last Week',
    '2nd Last week'
  ];
  List<List<String>> allRows = [
    [
      '109',
      'Muhammed AI Waris',
      '08/12/2024',
      'Rahman KP',
      '2',
      '2',
      '2',
      '2',
      '2',
    ],
    ['109', 'Faris KP', '08/12/2024/', 'Muhammed RC', '2', '2', '2', '2', '2'],
    ['108', 'Rahman TH', '07/12/2024', 'Mustafa', '2', '2', '2', '2', '2'],
    ['108', 'Mustafa', '07/12/2024', 'Faris KP', '2', '2', '2', '2', '2'],
    [
      '109',
      'Muhammed AI Waris',
      '08/12/2024',
      'Rahman KP',
      '2',
      '2',
      '2',
      '2',
      '2'
    ],
    ['109', 'Faris KP', '08/12/2024/', 'Muhammed RC', '2', '2', '2', '2', '2'],
    ['108', 'Rahman TH', '07/12/2024', 'Mustafa', '2', '2', '2', '2', '2'],
    ['108', 'Mustafa', '07/12/2024', 'Faris KP', '2', '2', '2', '2', '2'],
    [
      '109',
      'Muhammed AI Waris',
      '08/12/2024',
      'Rahman KP',
      '2',
      '2',
      '2',
      '2',
      '2'
    ],
    [
      '109',
      'Faris KP',
      '08/12/2024/',
      'Muhammed RC',
      '2',
      '2',
      '2',
      '2',
      '2',
    ],
    ['108', 'Rahman TH', '07/12/2024', 'Mustafa', '2', '2', '2', '2', '2'],
    ['108', 'Mustafa', '07/12/2024', 'Faris KP', '2', '2', '2', '2', '2'],
    ['108', 'Mustafa', '07/12/2024', 'Faris KP', '2', '2', '2', '2', '2'],
  ];

  Widget _buildDataTable(List<String> columns,
      List<NewCustomerModel> customerList, BuildContext context) {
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
                headingRowColor: MaterialStateProperty.all(blue8ED0),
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
                ...columns.map((column) {
                  Widget label = Text(
                    column,
                    style: const TextStyle(
                      color: whiteFFFF,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  );

                  if ([
                    'Joined Date',
                    'Initial Bottles',
                    'DSR Bottles',
                    'This Week',
                    'Last Week',
                    '2nd Last week'
                  ].contains(column)) {
                    label = Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        label,
                        sizedBoxWT10,
                        Image.asset(
                          'assets/icons/sortIcon.png',
                          height: 16,
                          width: 16,
                        ),
                      ],
                    );
                  }

                  return DataColumn(label: label);
                }),
              ],
              rows: List.generate(
                customerList.length,
                (index) {
                  final customer = customerList[index];
                  final List<String> rowData = [
                    customer.slNo.toString(),
                    customer.rountNo,
                    customer.name,
                    _formatDate(customer.joinDate),
                    customer.addedExcecutive,
                    customer.intialBottles.toString(),
                    customer.dsrBottles.toString(),
                    customer.thisWeek,
                    customer.lastWeek,
                    customer.secondLastWeek,
                  ];

                  return DataRow(
                    color: MaterialStateProperty.all(
                      index.isEven ? Colors.white : whiteF5F5,
                    ),
                    cells: [
                      ...rowData.asMap().entries.map((entry) {
                        final cell = entry.value;
                        final columnIndex = entry.key;
                        return DataCell(
                          Text(
                            cell,
                            textAlign: _isAlignedRight(columnIndex, columns)
                                ? TextAlign.end
                                : TextAlign.start,
                            style: const TextStyle(
                              color: black2129,
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        );
                      }).toList(),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  bool _isAlignedRight(int columnIndex, List<String> columns) {
    // Define the columns to align to the right
    final alignedColumns = [
      'Initial Bottles',
      'DSR Bottles',
      'This Week',
      'Last Week',
      '2nd Last week'
    ];
    if (columnIndex < columns.length) {
      return alignedColumns.contains(columns[columnIndex]);
    }
    return false;
  }

  // Widget _buildPagination(BuildContext context, BranchManagerSalesProvider provider) {
  //   // if (provider.totalPages <= 1) return const SizedBox.shrink();
  //
  //   // int totalPages = provider.totalPages;
  //   int currentPage = provider.customerCurrentPageIndex;
  //
  //   List<Widget> pageButtons = [];
  //
  //   // Always show first page
  //   pageButtons.add(_pageButton(1, currentPage, provider));
  //
  //   if (totalPages <= 5) {
  //     // ✅ For small totals, show all pages directly
  //     for (int i = 2; i <= totalPages; i++) {
  //       pageButtons.add(_pageButton(i, currentPage, provider));
  //     }
  //   } else {
  //     // ✅ Show left dots if currentPage > 3
  //     if (currentPage > 3) {
  //       pageButtons.add(const Padding(
  //         padding: EdgeInsets.symmetric(horizontal: 1.0),
  //         child: Text("...", style: TextStyle(color: Colors.grey)),
  //       ));
  //     }
  //
  //     // ✅ Dynamic range around current page
  //     int startPage = (currentPage - 1).clamp(2, totalPages - 2);
  //     int endPage = (currentPage + 1).clamp(2, totalPages - 1);
  //
  //     for (int i = startPage; i <= endPage; i++) {
  //       pageButtons.add(_pageButton(i, currentPage, provider));
  //     }
  //
  //     // ✅ Show right dots if currentPage < totalPages - 2
  //     if (currentPage < totalPages - 2) {
  //       pageButtons.add(const Padding(
  //         padding: EdgeInsets.symmetric(horizontal: 1.0),
  //         child: Text("...", style: TextStyle(color: Colors.grey)),
  //       ));
  //     }
  //
  //     // ✅ Always show last page
  //     pageButtons.add(_pageButton(totalPages, currentPage, provider));
  //   }
  //
  //   return Container(
  //     decoration: const BoxDecoration(
  //       color: whiteFFFF,
  //       boxShadow: [
  //         BoxShadow(
  //           color: Color(0x1F000000),
  //           offset: Offset(0, -1),
  //           blurRadius: 16.6,
  //         ),
  //       ],
  //     ),
  //     padding: const EdgeInsets.symmetric(vertical: 8),
  //     child: Row(
  //       mainAxisAlignment: MainAxisAlignment.center,
  //       children: [
  //         // ◀ Previous
  //         IconButton(
  //           icon: const Icon(Icons.arrow_back_ios_rounded, size: 16),
  //           color: currentPage > 1 ? Colors.black : Colors.grey,
  //           onPressed: (currentPage > 1 && !provider.loaderBool)
  //               ? () async {
  //             await provider.fetchPage(currentPage - 1,from,provider.routeNoSelected);
  //           }: null,
  //         ),
  //
  //         const SizedBox(width: 1),
  //         ...pageButtons,
  //         const SizedBox(width: 1),
  //
  //         // ▶ Next
  //         IconButton(
  //           icon: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
  //           color: (currentPage < totalPages) ? Colors.black : Colors.grey,
  //           onPressed: (currentPage < totalPages && !provider.loaderBool)
  //               ? () async {
  //             await provider.fetchPage(currentPage + 1,from,provider.routeNoSelected);
  //           }
  //               : null,
  //         ),
  //
  //         // Loader
  //         if (provider.loaderBool)
  //           const Padding(
  //             padding: EdgeInsets.only(left: 10),
  //             child: SizedBox(
  //               height: 18,
  //               width: 18,
  //               child: CircularProgressIndicator(strokeWidth: 2),
  //             ),
  //           ),
  //       ],
  //     ),
  //   );
  // }

  // Widget _pageButton(int pageNum, int currentPage, BranchManagerSalesProvider provider) {
  //   return
  //     Padding(
  //     padding: const EdgeInsets.symmetric(horizontal: 4),
  //     child:
  //     // TextButton(
  //     //   onPressed: provider.loaderBool
  //     //       ? null
  //     //       : () async {
  //     //     if (pageNum != currentPage) await provider.fetchPage(pageNum);
  //     //   },
  //     //   child:
  //   InkWell(
  //         onTap: provider.loaderBool
  //             ? null
  //             : () async {
  //           if (pageNum != currentPage) await provider.fetchPage(pageNum,from,provider.routeNoSelected);
  //         },
  //         child: Container(
  //           child: Text(
  //             '$pageNum',
  //             style: TextStyle(
  //               color: pageNum == currentPage ? const Color(0xFF3F9DE0) : Colors.black,
  //               fontSize: 14,
  //               fontWeight: pageNum == currentPage ? FontWeight.bold : FontWeight.normal,
  //             ),
  //           ),
  //         ),
  //       ),
  //     // ),
  //   );
  // }
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    BranchManagerSalesProvider bmSalesProvider =
        Provider.of<BranchManagerSalesProvider>(context, listen: false);
    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Expanded(
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(12),
                    topRight: Radius.circular(12),
                  ),
                ),
            child: Consumer<BranchManagerSalesProvider>(
              builder: (context1, salesPro, child) {
                return Padding(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      sizedBoxHT10,
                      // Row(
                      //   mainAxisAlignment: MainAxisAlignment.start,
                      //   children: [
                      //     Container(
                      //       width: width / 4.3,
                      //       padding: EdgeInsets.all(width / 91.42),
                      //       decoration: BoxDecoration(
                      //           color: blueDAEE,
                      //           borderRadius:
                      //               BorderRadius.circular(width / 128)),
                      //       child: Row(
                      //         crossAxisAlignment: CrossAxisAlignment.center,
                      //         children: [
                      //           sizedBoxWT10,
                      //           Flexible(
                      //             // Added Flexible
                      //             child: Column(
                      //               crossAxisAlignment:
                      //                   CrossAxisAlignment.start,
                      //               children: [
                      //                 Text_Widget(
                      //                   text: "Opening Balance",
                      //                   fontSize: 14,
                      //                   color: black1111,
                      //                   fontweight: FontWeight.w600,
                      //                 ),
                      //                 Text_Widget(
                      //                   text: "2152",
                      //                   fontSize: 14,
                      //                   color: black1111,
                      //                   fontweight: FontWeight.w600,
                      //                 ),
                      //               ],
                      //             ),
                      //           )
                      //         ],
                      //       ),
                      //     ),
                      //     sizedBoxWT10,
                      //     Container(
                      //       width: width / 4.3,
                      //       padding: EdgeInsets.all(width / 91.42),
                      //       decoration: BoxDecoration(
                      //           color: blueDAEE,
                      //           borderRadius:
                      //               BorderRadius.circular(width / 128)),
                      //       child: Row(
                      //         crossAxisAlignment: CrossAxisAlignment.center,
                      //         children: [
                      //           sizedBoxWT10,
                      //           Flexible(
                      //             // Added Flexible
                      //             child: Column(
                      //               crossAxisAlignment:
                      //                   CrossAxisAlignment.start,
                      //               children: [
                      //                 Text_Widget(
                      //                   text: "Closing Balance",
                      //                   fontSize: 14,
                      //                   color: black1111,
                      //                   fontweight: FontWeight.w600,
                      //                 ),
                      //                 Text_Widget(
                      //                   text: "2152",
                      //                   fontSize: 14,
                      //                   color: black1111,
                      //                   fontweight: FontWeight.w600,
                      //                 ),
                      //               ],
                      //             ),
                      //           )
                      //         ],
                      //       ),
                      //     ),
                      //   ],
                      // ),
                      // sizedBoxHT10,

                      Row(
                        children: [
                          Expanded(
                            flex: 14,
                            child: Consumer<BranchManagerSalesProvider>(
                                builder: (context, bmPro, child) {
                              return Row(
                                children: [
                                  Visibility(
                                      visible: widget.from == 'ROUTE',
                                      child: IconButton(
                                          onPressed: () {
                                            finish(context);
                                          },
                                          icon: const Icon(
                                              Icons.arrow_back_ios))),
                                  Visibility(
                                    visible: widget.from != 'ROUTE',
                                    child: _buildRegionDropdown(),
                                  ),
                                  if (widget.from != 'ROUTE') const SizedBox(width: 12.0),
                                  Visibility(
                                    visible: widget.from != 'ROUTE',
                                    child: Expanded(
                                      child: buildDropdownField(
                                        ' Route',
                                        bmPro.routeList,
                                        bmPro.selectedActivityRoute,
                                        (value) {
                                          bmPro.selectedActivityRoutee = value;
                                        },
                                        100,
                                        height / 17,
                                        width / 125,
                                        16,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 16.0),
                                  SizedBox(
                                    width: 300,
                                    child: InkWell(
                                      onTap: () {
                                        _showDateRangePickerDialog(context, salesPro);
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 12),
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(12),
                                          color: Colors.white,
                                          border:
                                              Border.all(color: Colors.grey),
                                        ),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          children: [
                                            const Icon(
                                              Icons.calendar_month,
                                              color: black5454,
                                              size: 24,
                                            ),
                                            const SizedBox(width: 5),
                                            Text(
                                              salesPro.selectedFromDate != null &&
                                                      salesPro.selectedToDate != null
                                                  ? "${salesPro.formattedSelectedFromDate} - ${salesPro.formattedSelectedToDate}"
                                                  : "Select Date Range",
                                              style: const TextStyle(
                                                  fontSize: 15,
                                                  fontWeight: FontWeight.w600,
                                                  color: black5454),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 16.0),
                                  Expanded(
                                    child: buildDropdownField(
                                      'Select Added Type',
                                      ['salesman', 'sales executive'],
                                      bmPro.selectedAddedType,
                                      (value) {
                                        bmPro.filterSelectedCategory = value;
                                      },
                                      100,
                                      height / 17,
                                      width / 125,
                                      16,
                                    ),
                                  ),
                                ],
                              );
                            }),
                          ),
                          const SizedBox(
                            width: 10,
                          ),
                          Consumer<BranchManagerSalesProvider>(
                              builder: (context, valuee, child) {
                            return ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                elevation: 0,
                                padding: EdgeInsets.zero,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(30)),
                              ),
                              onPressed: () {
                                if (valuee.selectedFromDate != null ||
                                    valuee.selectedToDate != null ||
                                    valuee.selectedActivityRoutee != null ||
                                    valuee.filterSelectedCategory != null ||
                                    _selectedRegionId.isNotEmpty) {
                                  valuee.getBranchAllNewCustomers(
                                      widget.from, valuee.routeNoSelected,
                                      regionId: _selectedRegionId);
                                } else {
                                  ScaffoldMessenger.of(context)
                                      .showSnackBar(const SnackBar(
                                    content: Center(
                                        child: Text(
                                            'Please select Filter Options')),
                                    backgroundColor: Colors.black,
                                  ));
                                }
                              },
                              child: Container(
                                width: 80,
                                height: 40,
                                decoration: BoxDecoration(
                                  color: blue3F9D,
                                  borderRadius: BorderRadius.circular(28),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text_Widget(
                                        text: "Apply",
                                        fontSize: width / 118,
                                        fontweight: wt500,
                                        color: Colors.white),
                                  ],
                                ),
                              ),
                            );
                          }),
                          const SizedBox(
                            width: 10,
                          ),
                          InkWell(
                            onTap: () {
                              BranchManagerSalesProvider bmSalesProvider =
                                  Provider.of<BranchManagerSalesProvider>(
                                      context,
                                      listen: false);
                              bmSalesProvider.clearFilterNewCustomers(widget.from);
                              _fetchDataForSelectedRegion();
                            },
                            child: Container(
                              width: 35,
                              height: 35,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: blue3F9D,
                              ),
                              alignment: Alignment.center,
                              child: const Icon(
                                Icons.refresh,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          const SizedBox(
                            width: 10,
                          ),
                          Consumer<BranchManagerSalesProvider>(
                            builder: (context, val, _) {
                              return InkWell(
                                onTap: val.isExportingExcel
                                    ? null
                                    : () {
                                        val.exportNewCustomersToExcel(
                                          screenType: 'BM',
                                          from: widget.from,
                                          routeNo: val.routeNoSelected,
                                        );
                                      },
                                child: Container(
                                  width: 35,
                                  height: 35,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Colors.white,
                                    border: Border.all(
                                        color: Colors.grey.shade300),
                                  ),
                                  alignment: Alignment.center,
                                  child: val.isExportingExcel
                                      ? const SizedBox(
                                          width: 18,
                                          height: 18,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                          ),
                                        )
                                      : Image.asset(
                                          "assets/icons/excel.png",
                                          height: 20,
                                          width: 20,
                                        ),
                                ),
                              );
                            },
                          )
                        ],
                      ),
                      sizedBoxHT10,
                      // Data Table with Infinite Scroll
                      Expanded(
                        child: Consumer<BranchManagerSalesProvider>(
                          builder: (context, va, child) {
                            if (va.loaderBool &&
                                va.filterBranchWiseNewCustomersList.isEmpty) {
                              return const Center(
                                  child: CircularProgressIndicator());
                            }
                            if (va.filterBranchWiseNewCustomersList.isEmpty) {
                              return const Center(
                                  child: Text("No Customers Available"));
                            }
                            return NotificationListener<ScrollNotification>(
                              onNotification:
                                  (ScrollNotification notification) {
                                if (notification is ScrollEndNotification) {
                                  double maxScroll =
                                      notification.metrics.maxScrollExtent;
                                  double currentScroll =
                                      notification.metrics.pixels;
                                  if (maxScroll - currentScroll < 100) {
                                    if (!va.isLoadingMoreCustomers &&
                                        va.hasMoreCustomers) {
                                      va.loadMoreCustomersGM(
                                          widget.from,
                                          va.routeNoSelected,
                                          va.regionIdpassed);
                                    }
                                  }
                                }
                                return false;
                              },
                              child: SingleChildScrollView(
                                physics: const AlwaysScrollableScrollPhysics(),
                                child: Column(
                                  children: [
                                    _buildDataTable(
                                        allColumns,
                                        va.filterBranchWiseNewCustomersList,
                                        context),
                                    if (va.isLoadingMoreCustomers)
                                      const Padding(
                                        padding: EdgeInsets.symmetric(
                                            vertical: 16.0),
                                        child: CircularProgressIndicator(),
                                      ),
                                    if (!va.hasMoreCustomers &&
                                        va.filterBranchWiseNewCustomersList
                                            .isNotEmpty)
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 8.0),
                                        child: Text('No more customers to load',
                                            style: TextStyle(
                                                color: Colors.grey[600],
                                                fontSize: 12)),
                                      ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      sizedBoxHT20,
                      // Pagination (removed for infinite scroll)
                      // Padding(
                      //   padding: const EdgeInsets.all(16),
                      //   child:  Consumer<BranchManagerSalesProvider>(
                      //       builder: (contextww,value,child) {
                      //       return _buildPagination(context,value);
                      //     }
                      //   ),
                      // ),
                      Consumer<BranchManagerSalesProvider>(
                        builder: (context45, va, _) {
                          if (va.customerDocCount <= 0) {
                            return const SizedBox();
                          }
                          int totalPages =
                              (va.customerDocCount / va.limit).ceil();
                          int startPage = (va.customerCurrentPageIndex - 4)
                              .clamp(1, totalPages);
                          int endPage =
                              (startPage + 9).clamp(startPage, totalPages);

                          return Container(
                            height: height / 17,
                            padding: EdgeInsets.only(left: width / 185),
                            decoration: BoxDecoration(
                              color: clFFFFFF,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.2),
                                  offset: const Offset(0, -4),
                                  blurRadius: 10,
                                  spreadRadius: 2,
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                SizedBox(width: width / 10),
                                Row(
                                  children: [
                                    SizedBox(
                                      height: width / 50,
                                      width: width / 50,
                                      child: ElevatedButton(
                                        onPressed: va.loaderBool ||
                                                va.customerCurrentPageIndex <= 0
                                            ? null
                                            : () =>
                                                va.fetchCustomersReportsAtPage(
                                                    va.customerCurrentPageIndex -
                                                        1,
                                                    widget.from,
                                                    va.routeNoSelected),
                                        style: ElevatedButton.styleFrom(
                                            padding: EdgeInsets.zero),
                                        child: Icon(
                                          Icons.arrow_back_ios_new_rounded,
                                          color: cl000000,
                                          size: width / 142.51,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    if (va.loaderBool)
                                      const Padding(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 20),
                                        child: SizedBox(
                                          width: 25,
                                          height: 25,
                                          child: CircularProgressIndicator(),
                                        ),
                                      )
                                    else
                                      Row(
                                        children: [
                                          for (int i = startPage;
                                              i <= endPage;
                                              i++)
                                            InkWell(
                                              onTap: () => va
                                                  .fetchCustomersReportsAtPage(
                                                      i - 1,
                                                      widget.from,
                                                      va.routeNoSelected),
                                              child: Container(
                                                margin: EdgeInsets.symmetric(
                                                    horizontal: width / 350),
                                                padding:
                                                    EdgeInsets.all(width / 220),
                                                decoration: BoxDecoration(
                                                  border: Border.all(
                                                    strokeAlign: 0.5,
                                                    color:
                                                        va.customerCurrentPageIndex +
                                                                    1 ==
                                                                i
                                                            ? grey9B9B
                                                            : Colors
                                                                .transparent,
                                                    width: 0.5,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          5.0),
                                                ),
                                                child: Text(
                                                  '$i',
                                                  style: TextStyle(
                                                    color:
                                                        va.customerCurrentPageIndex +
                                                                    1 ==
                                                                i
                                                            ? cl000000
                                                            : grey9B9B,
                                                    fontSize: width / 125,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                              ),
                                            ),
                                        ],
                                      ),
                                    const SizedBox(width: 10),
                                    SizedBox(
                                      height: width / 50,
                                      width: width / 50,
                                      child: ElevatedButton(
                                        onPressed: va.loaderBool ||
                                                (va.customerCurrentPageIndex +
                                                        1) >=
                                                    totalPages
                                            ? null
                                            : () =>
                                                va.fetchCustomersReportsAtPage(
                                                    va.customerCurrentPageIndex +
                                                        1,
                                                    widget.from,
                                                    va.routeNoSelected),
                                        style: ElevatedButton.styleFrom(
                                            padding: EdgeInsets.zero),
                                        child: Icon(
                                          Icons.arrow_forward_ios_rounded,
                                          color: cl000000,
                                          size: width / 142.51,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(width: width / 10),
                              ],
                            ),
                          );
                        },
                      )
                    ],
                  ),
                );
              },
            ),
            ),
            ),
          ],
        ),
      ),
    );
  }
}

class NewCustomerScreenGM extends StatelessWidget {
  String from;
  NewCustomerScreenGM({super.key, required this.from});
  List<String> generateRoutes() {
    return List.generate(
      55,
      (index) => 'Route-${101 + index}',
    );
  }

  List<String> allColumns = [
    'SL',
    'Route',
    'Customer',
    'Joined Date',
    'Sales Executive',
    'Initial Bottles',
    'DSR Bottles',
    'This Week',
    'Last Week',
    '2nd Last week'
  ];
  List<List<String>> allRows = [
    [
      '109',
      'Muhammed AI Waris',
      '08/12/2024',
      'Rahman KP',
      '2',
      '2',
      '2',
      '2',
      '2',
    ],
    ['109', 'Faris KP', '08/12/2024/', 'Muhammed RC', '2', '2', '2', '2', '2'],
    ['108', 'Rahman TH', '07/12/2024', 'Mustafa', '2', '2', '2', '2', '2'],
    ['108', 'Mustafa', '07/12/2024', 'Faris KP', '2', '2', '2', '2', '2'],
    [
      '109',
      'Muhammed AI Waris',
      '08/12/2024',
      'Rahman KP',
      '2',
      '2',
      '2',
      '2',
      '2'
    ],
    ['109', 'Faris KP', '08/12/2024/', 'Muhammed RC', '2', '2', '2', '2', '2'],
    ['108', 'Rahman TH', '07/12/2024', 'Mustafa', '2', '2', '2', '2', '2'],
    ['108', 'Mustafa', '07/12/2024', 'Faris KP', '2', '2', '2', '2', '2'],
    [
      '109',
      'Muhammed AI Waris',
      '08/12/2024',
      'Rahman KP',
      '2',
      '2',
      '2',
      '2',
      '2'
    ],
    [
      '109',
      'Faris KP',
      '08/12/2024/',
      'Muhammed RC',
      '2',
      '2',
      '2',
      '2',
      '2',
    ],
    ['108', 'Rahman TH', '07/12/2024', 'Mustafa', '2', '2', '2', '2', '2'],
    ['108', 'Mustafa', '07/12/2024', 'Faris KP', '2', '2', '2', '2', '2'],
    ['108', 'Mustafa', '07/12/2024', 'Faris KP', '2', '2', '2', '2', '2'],
  ];

  Widget _buildDataTable(List<String> columns,
      List<NewCustomerModel> customerList, BuildContext context) {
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
                headingRowColor: MaterialStateProperty.all(blue8ED0),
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
                ...columns.map((column) {
                  Widget label = Text(
                    column,
                    style: const TextStyle(
                      color: whiteFFFF,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  );

                  if ([
                    'Joined Date',
                    'Initial Bottles',
                    'DSR Bottles',
                    'This Week',
                    'Last Week',
                    '2nd Last week'
                  ].contains(column)) {
                    label = Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        label,
                        sizedBoxWT10,
                        Image.asset(
                          'assets/icons/sortIcon.png',
                          height: 16,
                          width: 16,
                        ),
                      ],
                    );
                  }

                  return DataColumn(label: label);
                }),
              ],
              rows: List.generate(
                customerList.length,
                (index) {
                  final customer = customerList[index];
                  final List<String> rowData = [
                    customer.slNo.toString(),
                    customer.rountNo,
                    customer.name,
                    _formatDate(customer.joinDate),
                    customer.addedExcecutive,
                    customer.intialBottles.toString(),
                    customer.dsrBottles.toString(),
                    customer.thisWeek,
                    customer.lastWeek,
                    customer.secondLastWeek,
                  ];

                  return DataRow(
                    color: MaterialStateProperty.all(
                      index.isEven ? Colors.white : whiteF5F5,
                    ),
                    cells: [
                      ...rowData.asMap().entries.map((entry) {
                        final cell = entry.value;
                        final columnIndex = entry.key;
                        return DataCell(
                          Text(
                            cell,
                            textAlign: _isAlignedRight(columnIndex, columns)
                                ? TextAlign.end
                                : TextAlign.start,
                            style: const TextStyle(
                              color: black2129,
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        );
                      }).toList(),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  bool _isAlignedRight(int columnIndex, List<String> columns) {
    // Define the columns to align to the right
    final alignedColumns = [
      'Initial Bottles',
      'DSR Bottles',
      'This Week',
      'Last Week',
      '2nd Last week'
    ];
    if (columnIndex < columns.length) {
      return alignedColumns.contains(columns[columnIndex]);
    }
    return false;
  }

  // Widget _buildPagination(BuildContext context, BranchManagerSalesProvider provider) {
  //   // if (provider.totalPages <= 1) return const SizedBox.shrink();
  //
  //   // int totalPages = provider.totalPages;
  //   int currentPage = provider.customerCurrentPageIndex;
  //
  //   List<Widget> pageButtons = [];
  //
  //   // Always show first page
  //   pageButtons.add(_pageButton(1, currentPage, provider));
  //
  //   if (totalPages <= 5) {
  //     // ✅ For small totals, show all pages directly
  //     for (int i = 2; i <= totalPages; i++) {
  //       pageButtons.add(_pageButton(i, currentPage, provider));
  //     }
  //   } else {
  //     // ✅ Show left dots if currentPage > 3
  //     if (currentPage > 3) {
  //       pageButtons.add(const Padding(
  //         padding: EdgeInsets.symmetric(horizontal: 1.0),
  //         child: Text("...", style: TextStyle(color: Colors.grey)),
  //       ));
  //     }
  //
  //     // ✅ Dynamic range around current page
  //     int startPage = (currentPage - 1).clamp(2, totalPages - 2);
  //     int endPage = (currentPage + 1).clamp(2, totalPages - 1);
  //
  //     for (int i = startPage; i <= endPage; i++) {
  //       pageButtons.add(_pageButton(i, currentPage, provider));
  //     }
  //
  //     // ✅ Show right dots if currentPage < totalPages - 2
  //     if (currentPage < totalPages - 2) {
  //       pageButtons.add(const Padding(
  //         padding: EdgeInsets.symmetric(horizontal: 1.0),
  //         child: Text("...", style: TextStyle(color: Colors.grey)),
  //       ));
  //     }
  //
  //     // ✅ Always show last page
  //     pageButtons.add(_pageButton(totalPages, currentPage, provider));
  //   }
  //
  //   return Container(
  //     decoration: const BoxDecoration(
  //       color: whiteFFFF,
  //       boxShadow: [
  //         BoxShadow(
  //           color: Color(0x1F000000),
  //           offset: Offset(0, -1),
  //           blurRadius: 16.6,
  //         ),
  //       ],
  //     ),
  //     padding: const EdgeInsets.symmetric(vertical: 8),
  //     child: Row(
  //       mainAxisAlignment: MainAxisAlignment.center,
  //       children: [
  //         // ◀ Previous
  //         IconButton(
  //           icon: const Icon(Icons.arrow_back_ios_rounded, size: 16),
  //           color: currentPage > 1 ? Colors.black : Colors.grey,
  //           onPressed: (currentPage > 1 && !provider.loaderBool)
  //               ? () async {
  //             await provider.fetchPage(currentPage - 1,from,provider.routeNoSelected);
  //           }: null,
  //         ),
  //
  //         const SizedBox(width: 1),
  //         ...pageButtons,
  //         const SizedBox(width: 1),
  //
  //         // ▶ Next
  //         IconButton(
  //           icon: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
  //           color: (currentPage < totalPages) ? Colors.black : Colors.grey,
  //           onPressed: (currentPage < totalPages && !provider.loaderBool)
  //               ? () async {
  //             await provider.fetchPage(currentPage + 1,from,provider.routeNoSelected);
  //           }
  //               : null,
  //         ),
  //
  //         // Loader
  //         if (provider.loaderBool)
  //           const Padding(
  //             padding: EdgeInsets.only(left: 10),
  //             child: SizedBox(
  //               height: 18,
  //               width: 18,
  //               child: CircularProgressIndicator(strokeWidth: 2),
  //             ),
  //           ),
  //       ],
  //     ),
  //   );
  // }

  // Widget _pageButton(int pageNum, int currentPage, BranchManagerSalesProvider provider) {
  //   return
  //     Padding(
  //     padding: const EdgeInsets.symmetric(horizontal: 4),
  //     child:
  //     // TextButton(
  //     //   onPressed: provider.loaderBool
  //     //       ? null
  //     //       : () async {
  //     //     if (pageNum != currentPage) await provider.fetchPage(pageNum);
  //     //   },
  //     //   child:
  //   InkWell(
  //         onTap: provider.loaderBool
  //             ? null
  //             : () async {
  //           if (pageNum != currentPage) await provider.fetchPage(pageNum,from,provider.routeNoSelected);
  //         },
  //         child: Container(
  //           child: Text(
  //             '$pageNum',
  //             style: TextStyle(
  //               color: pageNum == currentPage ? const Color(0xFF3F9DE0) : Colors.black,
  //               fontSize: 14,
  //               fontWeight: pageNum == currentPage ? FontWeight.bold : FontWeight.normal,
  //             ),
  //           ),
  //         ),
  //       ),
  //     // ),
  //   );
  // }
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    BranchManagerSalesProvider bmSalesProvider =
        Provider.of<BranchManagerSalesProvider>(context, listen: false);
    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Expanded(
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(12),
                    topRight: Radius.circular(12),
                  ),
                ),
            child: Consumer<BranchManagerSalesProvider>(
              builder: (context1, salesPro, child) {
                return Padding(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      sizedBoxHT10,
                      // Row(
                      //   mainAxisAlignment: MainAxisAlignment.start,
                      //   children: [
                      //     Container(
                      //       width: width / 4.3,
                      //       padding: EdgeInsets.all(width / 91.42),
                      //       decoration: BoxDecoration(
                      //           color: blueDAEE,
                      //           borderRadius:
                      //               BorderRadius.circular(width / 128)),
                      //       child: Row(
                      //         crossAxisAlignment: CrossAxisAlignment.center,
                      //         children: [
                      //           sizedBoxWT10,
                      //           Flexible(
                      //             // Added Flexible
                      //             child: Column(
                      //               crossAxisAlignment:
                      //                   CrossAxisAlignment.start,
                      //               children: [
                      //                 Text_Widget(
                      //                   text: "Opening Balance",
                      //                   fontSize: 14,
                      //                   color: black1111,
                      //                   fontweight: FontWeight.w600,
                      //                 ),
                      //                 Text_Widget(
                      //                   text: "2152",
                      //                   fontSize: 14,
                      //                   color: black1111,
                      //                   fontweight: FontWeight.w600,
                      //                 ),
                      //               ],
                      //             ),
                      //           )
                      //         ],
                      //       ),
                      //     ),
                      //     sizedBoxWT10,
                      //     Container(
                      //       width: width / 4.3,
                      //       padding: EdgeInsets.all(width / 91.42),
                      //       decoration: BoxDecoration(
                      //           color: blueDAEE,
                      //           borderRadius:
                      //               BorderRadius.circular(width / 128)),
                      //       child: Row(
                      //         crossAxisAlignment: CrossAxisAlignment.center,
                      //         children: [
                      //           sizedBoxWT10,
                      //           Flexible(
                      //             // Added Flexible
                      //             child: Column(
                      //               crossAxisAlignment:
                      //                   CrossAxisAlignment.start,
                      //               children: [
                      //                 Text_Widget(
                      //                   text: "Closing Balance",
                      //                   fontSize: 14,
                      //                   color: black1111,
                      //                   fontweight: FontWeight.w600,
                      //                 ),
                      //                 Text_Widget(
                      //                   text: "2152",
                      //                   fontSize: 14,
                      //                   color: black1111,
                      //                   fontweight: FontWeight.w600,
                      //                 ),
                      //               ],
                      //             ),
                      //           )
                      //         ],
                      //       ),
                      //     ),
                      //   ],
                      // ),
                      // sizedBoxHT10,

                      Row(
                        children: [
                          Expanded(
                            flex: 14,
                            child: Consumer<BranchManagerSalesProvider>(
                                builder: (context, bmPro, child) {
                              return Row(
                                children: [
                                  Visibility(
                                      visible: from == 'ROUTE',
                                      child: IconButton(
                                          onPressed: () {
                                            finish(context);
                                          },
                                          icon: const Icon(
                                              Icons.arrow_back_ios))),
                                  Visibility(
                                    visible: from != 'ROUTE',
                                    child: Expanded(
                                      child: buildDropdownField(
                                        ' Route',
                                        bmPro.routeList,
                                        bmPro.selectedActivityRoute,
                                        (value) {
                                          bmPro.selectedActivityRoutee = value;
                                        },
                                        100,
                                        height / 17,
                                        width / 125,
                                        16,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 16.0),
                                  SizedBox(
                                    width: 300,
                                    child: InkWell(
                                      onTap: () {
                                        _showDateRangePickerDialog(context, salesPro);
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 12),
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(12),
                                          color: Colors.white,
                                          border:
                                              Border.all(color: Colors.grey),
                                        ),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            const Icon(
                                              Icons.calendar_month,
                                              color: black5454,
                                              size: 24,
                                            ),
                                            const SizedBox(width: 5),
                                            Text(
                                              salesPro.selectedFromDate != null &&
                                                      salesPro.selectedToDate != null
                                                  ? "${salesPro.formattedSelectedFromDate} - ${salesPro.formattedSelectedToDate}"
                                                  : "Select Date Range",
                                              style: const TextStyle(
                                                  fontSize: 15,
                                                  fontWeight: FontWeight.w600,
                                                  color: black5454),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 16.0),
                                  Expanded(
                                    child: buildDropdownField(
                                      'Select Added Type',
                                      ['salesman', 'sales executive'],
                                      bmPro.selectedAddedType,
                                      (value) {
                                        bmPro.filterSelectedCategory = value;
                                      },
                                      100,
                                      height / 17,
                                      width / 125,
                                      16,
                                    ),
                                  ),
                                ],
                              );
                            }),
                          ),
                          const SizedBox(
                            width: 10,
                          ),
                          Consumer<BranchManagerSalesProvider>(
                              builder: (context, valuee, child) {
                            return ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                elevation: 0,
                                padding: EdgeInsets.zero,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(30)),
                              ),
                              onPressed: () {
                                if (valuee.selectedFromDate != null ||
                                    valuee.selectedToDate != null ||
                                    valuee.selectedActivityRoutee != null ||
                                    valuee.filterSelectedCategory != null) {
                                  valuee.getBranchAllNewCustomersGM(
                                      from,
                                      valuee.routeNoSelected,
                                      valuee.regionIdpassed);
                                } else {
                                  ScaffoldMessenger.of(context)
                                      .showSnackBar(const SnackBar(
                                    content: Center(
                                        child: Text(
                                            'Please select Filter Options')),
                                    backgroundColor: Colors.black,
                                  ));
                                }
                              },
                              child: Container(
                                width: 80,
                                height: 40,
                                decoration: BoxDecoration(
                                  color: blue3F9D,
                                  borderRadius: BorderRadius.circular(28),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    // const Icon(Icons.search, color: whiteFFFF,size: 15, ),
                                    // sizedBoxWT5,
                                    Text_Widget(
                                        text: "Apply",
                                        fontSize: width / 118,
                                        fontweight: wt500,
                                        color: Colors.white),
                                  ],
                                ),
                              ),
                            );
                          }),
                          const SizedBox(
                            width: 10,
                          ),
                          InkWell(
                            onTap: () {
                              BranchManagerSalesProvider bmSalesProvider =
                                  Provider.of<BranchManagerSalesProvider>(
                                      context,
                                      listen: false);
                              bmSalesProvider.clearFilterNewCustomersGM(from);
                            },
                            child: Container(
                              // margin: EdgeInsets.only(top: 10),
                              width: 35,
                              height: 35,
                              // padding: EdgeInsets.all(5),
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: blue3F9D,
                              ),
                              alignment: Alignment.center,
                              child: const Icon(
                                Icons.refresh,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          const SizedBox(
                            width: 10,
                          ),
                          Consumer<BranchManagerSalesProvider>(
                            builder: (context, val, _) {
                              return InkWell(
                                onTap: val.isExportingExcel
                                    ? null
                                    : () {
                                        val.exportNewCustomersToExcel(
                                          screenType: 'GM',
                                          from: from,
                                          routeNo: val.routeNoSelected,
                                          regionId: val.regionIdpassed,
                                        );
                                      },
                                child: Container(
                                  width: 35,
                                  height: 35,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Colors.white,
                                    border: Border.all(
                                        color: Colors.grey.shade300),
                                  ),
                                  alignment: Alignment.center,
                                  child: val.isExportingExcel
                                      ? const SizedBox(
                                          width: 18,
                                          height: 18,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                          ),
                                        )
                                      : Image.asset(
                                          "assets/icons/excel.png",
                                          height: 20,
                                          width: 20,
                                        ),
                                ),
                              );
                            },
                          )
                        ],
                      ),
                      sizedBoxHT10,
                      // Data Table
                      Expanded(
                        child: Consumer<BranchManagerSalesProvider>(
                            builder: (context, value, child) {
                          return value.loaderBool
                              ? const Center(child: CircularProgressIndicator())
                              : value.filterBranchWiseNewCustomersList.isEmpty
                                  ? const Center(
                                      child: Text("No Customers Available"))
                                  : SingleChildScrollView(
                                      physics:
                                          const AlwaysScrollableScrollPhysics(),
                                      child: _buildDataTable(
                                          allColumns,
                                          value.filterBranchWiseNewCustomersList,
                                          context),
                                    );
                        }),
                      ),
                      sizedBoxHT20,
                      // Pagination
                      // Padding(
                      //   padding: const EdgeInsets.all(16),
                      //   child:  Consumer<BranchManagerSalesProvider>(
                      //       builder: (contextww,value,child) {
                      //       return _buildPagination(context,value);
                      //     }
                      //   ),
                      // ),
                      Consumer<BranchManagerSalesProvider>(
                        builder: (context45, va, _) {
                          if (va.customerDocCount <= 0) {
                            return const SizedBox();
                          }
                          int totalPages =
                              (va.customerDocCount / va.limit).ceil();
                          int startPage = (va.customerCurrentPageIndex - 4)
                              .clamp(1, totalPages);
                          int endPage =
                              (startPage + 9).clamp(startPage, totalPages);

                          return Container(
                            height: height / 17,
                            padding: EdgeInsets.only(left: width / 185),
                            decoration: BoxDecoration(
                              color: clFFFFFF,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.2),
                                  offset: const Offset(0, -4),
                                  blurRadius: 10,
                                  spreadRadius: 2,
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                SizedBox(width: width / 10),
                                Row(
                                  children: [
                                    SizedBox(
                                      height: width / 50,
                                      width: width / 50,
                                      child: ElevatedButton(
                                        onPressed: va.loaderBool ||
                                                va.customerCurrentPageIndex <= 0
                                            ? null
                                            : () => va
                                                .fetchCustomersReportsAtPageGM(
                                                    va.customerCurrentPageIndex -
                                                        1,
                                                    from,
                                                    va.routeNoSelected,
                                                    va.regionIdpassed),
                                        style: ElevatedButton.styleFrom(
                                            padding: EdgeInsets.zero),
                                        child: Icon(
                                          Icons.arrow_back_ios_new_rounded,
                                          color: cl000000,
                                          size: width / 142.51,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    if (va.loaderBool)
                                      const Padding(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 20),
                                        child: SizedBox(
                                          width: 25,
                                          height: 25,
                                          child: CircularProgressIndicator(),
                                        ),
                                      )
                                    else
                                      Row(
                                        children: [
                                          for (int i = startPage;
                                              i <= endPage;
                                              i++)
                                            InkWell(
                                              onTap: () => va
                                                  .fetchCustomersReportsAtPageGM(
                                                      i - 1,
                                                      from,
                                                      va.routeNoSelected,
                                                      va.regionIdpassed),
                                              child: Container(
                                                margin: EdgeInsets.symmetric(
                                                    horizontal: width / 350),
                                                padding:
                                                    EdgeInsets.all(width / 220),
                                                decoration: BoxDecoration(
                                                  border: Border.all(
                                                    strokeAlign: 0.5,
                                                    color:
                                                        va.customerCurrentPageIndex +
                                                                    1 ==
                                                                i
                                                            ? grey9B9B
                                                            : Colors
                                                                .transparent,
                                                    width: 0.5,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          5.0),
                                                ),
                                                child: Text(
                                                  '$i',
                                                  style: TextStyle(
                                                    color:
                                                        va.customerCurrentPageIndex +
                                                                    1 ==
                                                                i
                                                            ? cl000000
                                                            : grey9B9B,
                                                    fontSize: width / 125,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                              ),
                                            ),
                                        ],
                                      ),
                                    const SizedBox(width: 10),
                                    SizedBox(
                                      height: width / 50,
                                      width: width / 50,
                                      child: ElevatedButton(
                                        onPressed: va.loaderBool ||
                                                (va.customerCurrentPageIndex +
                                                        1) >=
                                                    totalPages
                                            ? null
                                            : () => va
                                                .fetchCustomersReportsAtPageGM(
                                                    va.customerCurrentPageIndex +
                                                        1,
                                                    from,
                                                    va.routeNoSelected,
                                                    va.regionIdpassed),
                                        style: ElevatedButton.styleFrom(
                                            padding: EdgeInsets.zero),
                                        child: Icon(
                                          Icons.arrow_forward_ios_rounded,
                                          color: cl000000,
                                          size: width / 142.51,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(width: width / 10),
                              ],
                            ),
                          );
                        },
                      )
                    ],
                  ),
                );
              },
            ),
            ),
            ),
          ],
        ),
      ),
    );
  }
}

class NewCustomerScreenGMHome extends StatelessWidget {
  String from;
  String? fromBack;
  NewCustomerScreenGMHome({super.key, required this.from, this.fromBack});
  List<String> generateRoutes() {
    return List.generate(
      55,
      (index) => 'Route-${101 + index}',
    );
  }

  List<String> allColumns = [
    'SL',
    'Route',
    'Customer',
    'Joined Date',
    'Sales Executive',
    'Initial Bottles',
    'DSR Bottles',
    'This Week',
    'Last Week',
    '2nd Last week'
  ];
  List<List<String>> allRows = [
    [
      '109',
      'Muhammed AI Waris',
      '08/12/2024',
      'Rahman KP',
      '2',
      '2',
      '2',
      '2',
      '2',
    ],
    ['109', 'Faris KP', '08/12/2024/', 'Muhammed RC', '2', '2', '2', '2', '2'],
    ['108', 'Rahman TH', '07/12/2024', 'Mustafa', '2', '2', '2', '2', '2'],
    ['108', 'Mustafa', '07/12/2024', 'Faris KP', '2', '2', '2', '2', '2'],
    [
      '109',
      'Muhammed AI Waris',
      '08/12/2024',
      'Rahman KP',
      '2',
      '2',
      '2',
      '2',
      '2'
    ],
    ['109', 'Faris KP', '08/12/2024/', 'Muhammed RC', '2', '2', '2', '2', '2'],
    ['108', 'Rahman TH', '07/12/2024', 'Mustafa', '2', '2', '2', '2', '2'],
    ['108', 'Mustafa', '07/12/2024', 'Faris KP', '2', '2', '2', '2', '2'],
    [
      '109',
      'Muhammed AI Waris',
      '08/12/2024',
      'Rahman KP',
      '2',
      '2',
      '2',
      '2',
      '2'
    ],
    [
      '109',
      'Faris KP',
      '08/12/2024/',
      'Muhammed RC',
      '2',
      '2',
      '2',
      '2',
      '2',
    ],
    ['108', 'Rahman TH', '07/12/2024', 'Mustafa', '2', '2', '2', '2', '2'],
    ['108', 'Mustafa', '07/12/2024', 'Faris KP', '2', '2', '2', '2', '2'],
    ['108', 'Mustafa', '07/12/2024', 'Faris KP', '2', '2', '2', '2', '2'],
  ];

  Widget _buildDataTable(List<String> columns,
      List<NewCustomerModel> customerList, BuildContext context) {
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
                headingRowColor: MaterialStateProperty.all(blue8ED0),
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
                ...columns.map((column) {
                  Widget label = Text(
                    column,
                    style: const TextStyle(
                      color: whiteFFFF,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  );

                  if ([
                    'Joined Date',
                    'Initial Bottles',
                    'DSR Bottles',
                    'This Week',
                    'Last Week',
                    '2nd Last week'
                  ].contains(column)) {
                    label = Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        label,
                        sizedBoxWT10,
                        Image.asset(
                          'assets/icons/sortIcon.png',
                          height: 16,
                          width: 16,
                        ),
                      ],
                    );
                  }

                  return DataColumn(label: label);
                }),
              ],
              rows: List.generate(
                customerList.length,
                (index) {
                  final customer = customerList[index];
                  final List<String> rowData = [
                    customer.slNo.toString(),
                    customer.rountNo,
                    customer.name,
                    _formatDate(customer.joinDate),
                    customer.addedExcecutive,
                    customer.intialBottles.toString(),
                    customer.dsrBottles.toString(),
                    customer.thisWeek,
                    customer.lastWeek,
                    customer.secondLastWeek,
                  ];

                  return DataRow(
                    color: MaterialStateProperty.all(
                      index.isEven ? Colors.white : whiteF5F5,
                    ),
                    cells: [
                      ...rowData.asMap().entries.map((entry) {
                        final cell = entry.value;
                        final columnIndex = entry.key;
                        return DataCell(
                          Text(
                            cell,
                            textAlign: _isAlignedRight(columnIndex, columns)
                                ? TextAlign.end
                                : TextAlign.start,
                            style: const TextStyle(
                              color: black2129,
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        );
                      }).toList(),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  bool _isAlignedRight(int columnIndex, List<String> columns) {
    // Define the columns to align to the right
    final alignedColumns = [
      'Initial Bottles',
      'DSR Bottles',
      'This Week',
      'Last Week',
      '2nd Last week'
    ];
    if (columnIndex < columns.length) {
      return alignedColumns.contains(columns[columnIndex]);
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    BranchManagerSalesProvider bmSalesProvider =
        Provider.of<BranchManagerSalesProvider>(context, listen: false);
    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Expanded(
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(12),
                    topRight: Radius.circular(12),
                  ),
                ),
                child: Consumer<BranchManagerSalesProvider>(
                  builder: (context1, salesPro, child) {
                    return Padding(
                      padding: const EdgeInsets.all(15),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          // Back button (fromBack == 'gm')
                          fromBack == 'gm'
                              ? Container(
                                  width: double.infinity,
                                  height: 55,
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 16),
                                  decoration: const BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(12),
                                      topRight: Radius.circular(12),
                                    ),
                                  ),
                                  child: Row(
                                    children: [
                                      InkWell(
                                        onTap: () => Navigator.pop(context),
                                        child: const Icon(
                                          Icons.arrow_back_ios_new,
                                          size: 20,
                                          color: Colors.black,
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      const Text(
                                        "New Customer",
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              : const SizedBox(),

                          sizedBoxHT10,

                          // Region selector
                          // Consumer<MainProvider>(
                          //   builder: (context, regionProvider, child) {
                          //     if (regionProvider.isLoadingRegions) {
                          //       return Container(
                          //         height: 50,
                          //         alignment: Alignment.center,
                          //         child: const CircularProgressIndicator(),
                          //       );
                          //     }
                          //     if (regionProvider.regions.isEmpty) {
                          //       return const SizedBox();
                          //     }
                          //     return Consumer<BranchManagerSalesProvider>(
                          //       builder: (context, bmSalesProvider, child) {
                          //         return Container(
                          //           height: 50,
                          //           margin: const EdgeInsets.only(bottom: 15),
                          //           width: double.infinity,
                          //           child: SingleChildScrollView(
                          //             scrollDirection: Axis.horizontal,
                          //             physics:
                          //                 const AlwaysScrollableScrollPhysics(),
                          //             child: Wrap(
                          //               spacing: 10.0,
                          //               runSpacing: 8.0,
                          //               alignment: WrapAlignment.start,
                          //               children: regionProvider.regions
                          //                   .map((region) {
                          //                 final isSelected = bmSalesProvider
                          //                         .selectedRegionNameForCustomer ==
                          //                     region["name"];
                          //                 return InkWell(
                          //                   onTap: () {
                          //                     bmSalesProvider
                          //                         .selectRegionForCustomer(
                          //                       region["name"]!,
                          //                       region["id"]!,
                          //                     );
                          //                   },
                          //                   child: Row(
                          //                     mainAxisSize: MainAxisSize.min,
                          //                     children: [
                          //                       Container(
                          //                         padding: const EdgeInsets
                          //                             .symmetric(
                          //                             horizontal: 20,
                          //                             vertical: 10),
                          //                         decoration: BoxDecoration(
                          //                           color: isSelected
                          //                               ? blue3F9D
                          //                               : whiteFFFF,
                          //                           borderRadius:
                          //                               BorderRadius.circular(
                          //                                   14),
                          //                           border: Border.all(
                          //                             color: isSelected
                          //                                 ? blue3F9D
                          //                                 : grey5454
                          //                                     .withOpacity(0.3),
                          //                             width: 1.5,
                          //                           ),
                          //                         ),
                          //                         child: Text(
                          //                           region["name"]!,
                          //                           style: GoogleFonts.poppins(
                          //                             fontSize: 14,
                          //                             fontWeight:
                          //                                 FontWeight.w500,
                          //                             color: isSelected
                          //                                 ? whiteFFFF
                          //                                 : grey5454,
                          //                           ),
                          //                         ),
                          //                       ),
                          //                       Padding(
                          //                         padding:
                          //                             const EdgeInsets.only(
                          //                                 left: 8),
                          //                         child: Image.asset(
                          //                           "assets/images/location.png",
                          //                           color: isSelected
                          //                               ? blue3F9D
                          //                               : black1111,
                          //                           height: 14,
                          //                         ),
                          //                       ),
                          //                     ],
                          //                   ),
                          //                 );
                          //               }).toList(),
                          //             ),
                          //           ),
                          //         );
                          //       },
                          //     );
                          //   },
                          // ),

                          // Consumer<MainProvider>(
                          //   builder: (context, regionProvider, child) {
                          //     if (regionProvider.isLoadingRegions) {
                          //       return Container(
                          //         height: 50,
                          //         alignment: Alignment.center,
                          //         child: const CircularProgressIndicator(),
                          //       );
                          //     }
                          //     if (regionProvider.regions.isEmpty) {
                          //       return const SizedBox();
                          //     }
                          //     return Consumer<BranchManagerSalesProvider>(
                          //       builder: (context, bmSalesProvider, child) {
                          //         // Deduplicate regions by name
                          //         final uniqueRegions =
                          //             <String, Map<String, String>>{};
                          //         for (final region in regionProvider.regions) {
                          //           uniqueRegions[region['name']!] = region;
                          //         }

                          //         // Build full items list including "All Regions"
                          //         final allItems = [
                          //           {'name': 'All Regions', 'id': ''},
                          //           ...uniqueRegions.values,
                          //         ];

                          //         // Ensure the current value exists in items, else fallback to null
                          //         final currentValue = allItems.any(
                          //           (r) =>
                          //               r['name'] ==
                          //               bmSalesProvider
                          //                   .selectedRegionNameForCustomer,
                          //         )
                          //             ? bmSalesProvider
                          //                 .selectedRegionNameForCustomer
                          //             : null;

                          //         return Container(
                          //           height: 50,
                          //           margin: const EdgeInsets.only(bottom: 15),
                          //           width: 250,
                          //           child: DropdownButtonFormField<String>(
                          //             value: currentValue,
                          //             decoration: InputDecoration(
                          //               contentPadding:
                          //                   const EdgeInsets.symmetric(
                          //                       horizontal: 16, vertical: 10),
                          //               border: OutlineInputBorder(
                          //                 borderRadius:
                          //                     BorderRadius.circular(14),
                          //                 borderSide: BorderSide(
                          //                   color: grey5454.withOpacity(0.3),
                          //                   width: 1.5,
                          //                 ),
                          //               ),
                          //               enabledBorder: OutlineInputBorder(
                          //                 borderRadius:
                          //                     BorderRadius.circular(14),
                          //                 borderSide: BorderSide(
                          //                   color: grey5454.withOpacity(0.3),
                          //                   width: 1.5,
                          //                 ),
                          //               ),
                          //               focusedBorder: OutlineInputBorder(
                          //                 borderRadius:
                          //                     BorderRadius.circular(14),
                          //                 borderSide: const BorderSide(
                          //                   color: blue3F9D,
                          //                   width: 1.5,
                          //                 ),
                          //               ),
                          //             ),
                          //             hint: Text(
                          //               'Select Region',
                          //               style: GoogleFonts.poppins(
                          //                 fontSize: 14,
                          //                 fontWeight: FontWeight.w500,
                          //                 color: grey5454,
                          //               ),
                          //             ),
                          //             icon: const Icon(
                          //               Icons.keyboard_arrow_down,
                          //               color: blue3F9D,
                          //             ),
                          //             dropdownColor: Colors.white,
                          //             style: GoogleFonts.poppins(
                          //               fontSize: 14,
                          //               fontWeight: FontWeight.w500,
                          //               color: black2129,
                          //             ),
                          //             items: allItems.map((region) {
                          //               return DropdownMenuItem<String>(
                          //                 value: region['name'],
                          //                 child: Text(region['name']!),
                          //               );
                          //             }).toList(),
                          //             onChanged: (value) {
                          //               if (value != null) {
                          //                 final region = allItems.firstWhere(
                          //                     (r) => r['name'] == value);
                          //                 bmSalesProvider
                          //                     .selectRegionForCustomer(
                          //                   region['name']!,
                          //                   region['id']!,
                          //                 );
                          //               }
                          //             },
                          //           ),
                          //         );
                          //       },
                          //     );
                          //   },
                          // ),
                          // // Filters Row
                          // Row(
                          //   children: [
                          //     Expanded(
                          //       flex: 14,
                          //       child:
                          //        Consumer<BranchManagerSalesProvider>(
                          //           builder: (context, bmPro, child) {
                          //         return Row(
                          //           children: [
                          //             Visibility(
                          //                 visible: from == 'ROUTE',
                          //                 child: IconButton(
                          //                     onPressed: () => finish(context),
                          //                     icon: const Icon(
                          //                         Icons.arrow_back_ios))),
                          //             Visibility(
                          //               visible: from != 'ROUTE',
                          //               child: Expanded(
                          //                 child: buildDropdownField(
                          //                   ' Route',
                          //                   bmPro.routeList,
                          //                   bmPro.selectedActivityRoute,
                          //                   (value) {
                          //                     bmPro.selectedActivityRoutee =
                          //                         value;
                          //                   },
                          //                   100,
                          //                   height / 17,
                          //                   width / 125,
                          //                   16,
                          //                 ),
                          //               ),
                          //             ),
                          //             const SizedBox(width: 16.0),
                          //             SizedBox(
                          //               width: 300,
                          //               child: InkWell(
                          //                 onTap: () =>
                          //                     salesPro.selectFromDate(context),
                          //                 child: Container(
                          //                   padding: const EdgeInsets.symmetric(
                          //                       vertical: 12),
                          //                   decoration: BoxDecoration(
                          //                     borderRadius:
                          //                         BorderRadius.circular(12),
                          //                     color: Colors.white,
                          //                     border: Border.all(
                          //                         color: Colors.grey),
                          //                   ),
                          //                   child: Row(
                          //                     mainAxisAlignment:
                          //                         MainAxisAlignment.center,
                          //                     children: [
                          //                       const Icon(Icons.calendar_month,
                          //                           color: black5454, size: 24),
                          //                       const SizedBox(width: 5),
                          //                       Text(
                          //                         salesPro
                          //                             .formattedSelectedFromDate,
                          //                         style: const TextStyle(
                          //                             fontSize: 15,
                          //                             fontWeight:
                          //                                 FontWeight.w600,
                          //                             color: black5454),
                          //                         overflow:
                          //                             TextOverflow.ellipsis,
                          //                       ),
                          //                     ],
                          //                   ),
                          //                 ),
                          //               ),
                          //             ),
                          //             const SizedBox(width: 16.0),
                          //             SizedBox(
                          //               width: 300,
                          //               child: InkWell(
                          //                 onTap: () =>
                          //                     salesPro.selectToDate(context),
                          //                 child: Container(
                          //                   padding: const EdgeInsets.symmetric(
                          //                       vertical: 12),
                          //                   decoration: BoxDecoration(
                          //                     borderRadius:
                          //                         BorderRadius.circular(12),
                          //                     color: Colors.white,
                          //                     border: Border.all(
                          //                         color: Colors.grey),
                          //                   ),
                          //                   child: Row(
                          //                     mainAxisAlignment:
                          //                         MainAxisAlignment.center,
                          //                     children: [
                          //                       const Icon(Icons.calendar_month,
                          //                           color: black5454, size: 24),
                          //                       const SizedBox(width: 5),
                          //                       Text(
                          //                         salesPro
                          //                             .formattedSelectedToDate,
                          //                         style: const TextStyle(
                          //                             fontSize: 15,
                          //                             fontWeight:
                          //                                 FontWeight.w600,
                          //                             color: black5454),
                          //                         overflow:
                          //                             TextOverflow.ellipsis,
                          //                       ),
                          //                     ],
                          //                   ),
                          //                 ),
                          //               ),
                          //             ),
                          //             const SizedBox(width: 16.0),
                          //             Expanded(
                          //               child: buildDropdownField(
                          //                 'Select Added Type',
                          //                 ['Salesman', "Sales Executive"],
                          //                 bmPro.selectedAddedType,
                          //                 (value) {
                          //                   bmPro.filterSelectedCategory =
                          //                       value;
                          //                 },
                          //                 100,
                          //                 height / 17,
                          //                 width / 125,
                          //                 16,
                          //               ),
                          //             ),
                          //           ],
                          //         );
                          //       }),
                          //     ),
                          //     const SizedBox(width: 10),
                          //     Consumer<BranchManagerSalesProvider>(
                          //         builder: (context, valuee, child) {
                          //       return ElevatedButton(
                          //         style: ElevatedButton.styleFrom(
                          //           elevation: 0,
                          //           padding: EdgeInsets.zero,
                          //           shape: RoundedRectangleBorder(
                          //               borderRadius:
                          //                   BorderRadius.circular(30)),
                          //         ),
                          //         onPressed: () {
                          //           if (valuee.selectedFromDate != null ||
                          //               valuee.selectedToDate != null ||
                          //               valuee.selectedActivityRoutee != null ||
                          //               valuee.filterSelectedCategory != null) {
                          //             valuee.getBranchAllNewCustomersGMHome(
                          //                 from, valuee.routeNoSelected);
                          //           } else {
                          //             ScaffoldMessenger.of(context)
                          //                 .showSnackBar(const SnackBar(
                          //               content: Center(
                          //                   child: Text(
                          //                       'Please select Filter Options')),
                          //               backgroundColor: Colors.black,
                          //             ));
                          //           }
                          //         },
                          //         child: Container(
                          //           width: 80,
                          //           height: 40,
                          //           decoration: BoxDecoration(
                          //             color: blue3F9D,
                          //             borderRadius: BorderRadius.circular(28),
                          //           ),
                          //           child: Row(
                          //             mainAxisAlignment:
                          //                 MainAxisAlignment.center,
                          //             children: [
                          //               Text_Widget(
                          //                   text: "Apply",
                          //                   fontSize: width / 118,
                          //                   fontweight: wt500,
                          //                   color: Colors.white),
                          //             ],
                          //           ),
                          //         ),
                          //       );
                          //     }),
                          //     const SizedBox(width: 10),
                          //     InkWell(
                          //       onTap: () {
                          //         Provider.of<BranchManagerSalesProvider>(
                          //                 context,
                          //                 listen: false)
                          //             .clearFilterNewCustomersGMHome(from);
                          //       },
                          //       child: Container(
                          //         width: 35,
                          //         height: 35,
                          //         decoration: const BoxDecoration(
                          //           shape: BoxShape.circle,
                          //           color: blue3F9D,
                          //         ),
                          //         alignment: Alignment.center,
                          //         child: const Icon(Icons.refresh,
                          //             color: Colors.white),
                          //       ),
                          //     )
                          //   ],
                          // ),

                          // Filters Row
                          Row(
                            children: [
                              Expanded(
                                flex: 14,
                                child: Consumer<BranchManagerSalesProvider>(
                                  builder: (context, bmPro, child) {
                                    return Row(
                                      children: [
                                        Visibility(
                                          visible: from == 'ROUTE',
                                          child: IconButton(
                                            onPressed: () => finish(context),
                                            icon: const Icon(
                                                Icons.arrow_back_ios),
                                          ),
                                        ),

                                        // Region Dropdown
                                        Consumer<MainProvider>(
                                          builder:
                                              (context, regionProvider, child) {
                                            if (regionProvider
                                                .isLoadingRegions) {
                                              return const SizedBox(
                                                width: 50,
                                                height: 50,
                                                child: Center(
                                                    child:
                                                        CircularProgressIndicator()),
                                              );
                                            }
                                            if (regionProvider
                                                .regions.isEmpty) {
                                              return const SizedBox();
                                            }
                                            return Consumer<
                                                BranchManagerSalesProvider>(
                                              builder: (context,
                                                  bmSalesProvider, child) {
                                                // Deduplicate regions by name AND remove any "All" / "All Regions" from API
                                                final uniqueRegions = <String,
                                                    Map<String, String>>{};
                                                for (final region
                                                    in regionProvider.regions) {
                                                  final name =
                                                      region['name']?.trim() ??
                                                          '';
                                                  if (name.toLowerCase() ==
                                                          'all' ||
                                                      name.toLowerCase() ==
                                                          'all regions')
                                                    continue;
                                                  uniqueRegions[name] = region;
                                                }

                                                // Build names list with "All Regions" at top
                                                final regionNames = [
                                                  'All Regions',
                                                  ...uniqueRegions.keys,
                                                ];

                                                return Expanded(
                                                  child: buildDropdownField(
                                                    'Region',
                                                    regionNames,
                                                    ValueNotifier<String?>(
                                                        bmSalesProvider
                                                            .selectedRegionNameForCustomer),
                                                    (value) {
                                                      if (value != null) {
                                                        final region = value ==
                                                                'All Regions'
                                                            ? {
                                                                'name':
                                                                    'All Regions',
                                                                'id': ''
                                                              }
                                                            : uniqueRegions[
                                                                value]!;
                                                        bmSalesProvider
                                                            .selectRegionForCustomer(
                                                          region['name']!,
                                                          region['id']!,
                                                        );
                                                      }
                                                    },
                                                    100,
                                                    height / 17,
                                                    width / 125,
                                                    16,
                                                  ),
                                                );
                                              },
                                            );
                                          },
                                        ),

                                        const SizedBox(width: 16.0),

                                        // Route Dropdown
                                        Visibility(
                                          visible: from != 'ROUTE',
                                          child: Expanded(
                                            child: buildDropdownField(
                                              ' Route',
                                              bmPro.routeList,
                                              bmPro.selectedActivityRoute,
                                              (value) {
                                                bmPro.selectedActivityRoutee =
                                                    value;
                                              },
                                              100,
                                              height / 17,
                                              width / 125,
                                              16,
                                            ),
                                          ),
                                        ),

                                        const SizedBox(width: 16.0),

                                        // Date Range
                                        SizedBox(
                                          width: 300,
                                          child: InkWell(
                                            onTap: () => _showDateRangePickerDialog(context, salesPro),
                                            child: Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      vertical: 12),
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                                color: Colors.white,
                                                border: Border.all(
                                                    color: Colors.grey),
                                              ),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  const Icon(
                                                      Icons.calendar_month,
                                                      color: black5454,
                                                      size: 24),
                                                  const SizedBox(width: 5),
                                                  Text(
                                                    salesPro.selectedFromDate != null &&
                                                            salesPro.selectedToDate != null
                                                        ? "${salesPro.formattedSelectedFromDate} - ${salesPro.formattedSelectedToDate}"
                                                        : "Select Date Range",
                                                    style: const TextStyle(
                                                      fontSize: 15,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      color: black5454,
                                                    ),
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),

                                        const SizedBox(width: 16.0),

                                        // Added Type Dropdown
                                        Expanded(
                                          child: buildDropdownField(
                                            'Select Added Type',
                                            ['Salesman', "Sales Executive"],
                                            bmPro.selectedAddedType,
                                            (value) {
                                              bmPro.filterSelectedCategory =
                                                  value;
                                            },
                                            100,
                                            height / 17,
                                            width / 125,
                                            16,
                                          ),
                                        ),
                                      ],
                                    );
                                  },
                                ),
                              ),

                              const SizedBox(width: 10),

                              // Apply Button
                              Consumer<BranchManagerSalesProvider>(
                                builder: (context, valuee, child) {
                                  return ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      elevation: 0,
                                      padding: EdgeInsets.zero,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(30),
                                      ),
                                    ),
                                    onPressed: () {
                                      if (valuee.selectedFromDate != null ||
                                          valuee.selectedToDate != null ||
                                          valuee.selectedActivityRoutee !=
                                              null ||
                                          valuee.filterSelectedCategory !=
                                              null) {
                                        valuee.getBranchAllNewCustomersGMHome(
                                            from, valuee.routeNoSelected);
                                      } else {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          const SnackBar(
                                            content: Center(
                                              child: Text(
                                                  'Please select Filter Options'),
                                            ),
                                            backgroundColor: Colors.black,
                                          ),
                                        );
                                      }
                                    },
                                    child: Container(
                                      width: 80,
                                      height: 40,
                                      decoration: BoxDecoration(
                                        color: blue3F9D,
                                        borderRadius: BorderRadius.circular(28),
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Text_Widget(
                                            text: "Apply",
                                            fontSize: width / 118,
                                            fontweight: wt500,
                                            color: Colors.white,
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),

                              const SizedBox(width: 10),

                              // Refresh Button
                              InkWell(
                                onTap: () {
                                  Provider.of<BranchManagerSalesProvider>(
                                          context,
                                          listen: false)
                                      .clearFilterNewCustomersGMHome(from);
                                },
                                child: Container(
                                  width: 35,
                                  height: 35,
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: blue3F9D,
                                  ),
                                  alignment: Alignment.center,
                                  child: const Icon(Icons.refresh,
                                      color: Colors.white),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Consumer<BranchManagerSalesProvider>(
                                builder: (context, val, _) {
                                  return InkWell(
                                    onTap: val.isExportingExcel
                                        ? null
                                        : () {
                                            val.exportNewCustomersToExcel(
                                              screenType: 'GM_HOME',
                                              from: from,
                                              routeNo: val.routeNoSelected,
                                            );
                                          },
                                    child: Container(
                                      width: 35,
                                      height: 35,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: Colors.white,
                                        border: Border.all(
                                            color: Colors.grey.shade300),
                                      ),
                                      alignment: Alignment.center,
                                      child: val.isExportingExcel
                                          ? const SizedBox(
                                              width: 18,
                                              height: 18,
                                              child: CircularProgressIndicator(
                                                strokeWidth: 2,
                                              ),
                                            )
                                          : Image.asset(
                                              "assets/icons/excel.png",
                                              height: 20,
                                              width: 20,
                                            ),
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),

                          sizedBoxHT10,

                          Expanded(
                            child: Consumer<BranchManagerSalesProvider>(
                              builder: (context, va, child) {
                                if (va.loaderBool &&
                                    va.filterBranchWiseNewCustomersList
                                        .isEmpty) {
                                  return const Center(
                                      child: CircularProgressIndicator());
                                }
                                if (va
                                    .filterBranchWiseNewCustomersList.isEmpty) {
                                  return const Center(
                                      child: Text("No Customers Available"));
                                }
                                return NotificationListener<ScrollNotification>(
                                  onNotification:
                                      (ScrollNotification notification) {
                                    if (notification is ScrollEndNotification) {
                                      double maxScroll =
                                          notification.metrics.maxScrollExtent;
                                      double currentScroll =
                                          notification.metrics.pixels;
                                      if (maxScroll - currentScroll < 100) {
                                        if (!va.isLoadingMoreCustomers &&
                                            va.hasMoreCustomers) {
                                          va.loadMoreCustomersGMHome(
                                              from, va.routeNoSelected);
                                        }
                                      }
                                    }
                                    return false;
                                  },
                                  child: SingleChildScrollView(
                                    physics:
                                        const AlwaysScrollableScrollPhysics(),
                                    child: Column(
                                      children: [
                                        _buildDataTable(
                                            allColumns,
                                            va.filterBranchWiseNewCustomersList,
                                            context),
                                        if (va.isLoadingMoreCustomers)
                                          const Padding(
                                            padding: EdgeInsets.symmetric(
                                                vertical: 16.0),
                                            child: CircularProgressIndicator(),
                                          ),
                                        if (!va.hasMoreCustomers &&
                                            va.filterBranchWiseNewCustomersList
                                                .isNotEmpty)
                                          Padding(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 8.0),
                                            child: Text(
                                                'No more customers to load',
                                                style: TextStyle(
                                                    color: Colors.grey[600],
                                                    fontSize: 12)),
                                          ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

String _formatDate(DateTime? date) {
  if (date == null) return '-';
  return '${date.day.toString().padLeft(2, '0')}/'
      '${date.month.toString().padLeft(2, '0')}/'
      '${date.year}';
}

Future<void> _showDateRangePickerDialog(BuildContext context, BranchManagerSalesProvider salesPro) async {
  PickerDateRange? pickedRange;
  await showDialog(
    barrierDismissible: false,
    context: context,
    builder: (context) {
      return StatefulBuilder(
        builder: (context, setState) {
          return AlertDialog(
            title: const Text("Select Date Range"),
            content: SizedBox(
              width: 300,
              height: 350,
              child: SfDateRangePicker(
                headerStyle: DateRangePickerHeaderStyle(
                  textStyle: GoogleFonts.poppins(
                    fontWeight: FontWeight.w500,
                  ),
                ),
                monthCellStyle: DateRangePickerMonthCellStyle(
                  blackoutDateTextStyle: GoogleFonts.poppins(
                    fontWeight: FontWeight.w500,
                  ),
                  disabledDatesTextStyle: GoogleFonts.poppins(
                    fontWeight: FontWeight.w500,
                  ),
                  leadingDatesTextStyle: GoogleFonts.poppins(
                    fontWeight: FontWeight.w500,
                  ),
                  textStyle: GoogleFonts.poppins(
                    fontWeight: FontWeight.w500,
                  ),
                  weekendTextStyle: GoogleFonts.poppins(
                    fontWeight: FontWeight.w500,
                  ),
                  todayTextStyle: GoogleFonts.poppins(
                    fontWeight: FontWeight.w500,
                  ),
                  trailingDatesTextStyle: GoogleFonts.poppins(
                    fontWeight: FontWeight.w500,
                  ),
                  specialDatesTextStyle: GoogleFonts.poppins(
                    fontWeight: FontWeight.w500,
                  ),
                ),
                rangeSelectionColor: blue3F9D.withOpacity(0.1),
                todayHighlightColor: blue3F9D,
                selectionColor: blue3F9D,
                startRangeSelectionColor: blue3F9D,
                endRangeSelectionColor: blue3F9D,
                rangeTextStyle: GoogleFonts.poppins(
                  fontWeight: FontWeight.w500,
                ),
                selectionMode: DateRangePickerSelectionMode.range,
                initialSelectedRange: salesPro.selectedFromDate != null &&
                        salesPro.selectedToDate != null
                    ? PickerDateRange(
                        salesPro.selectedFromDate!,
                        salesPro.selectedToDate!,
                      )
                    : null,
                minDate: DateTime(2020),
                maxDate: DateTime.now(),
                onSelectionChanged: (DateRangePickerSelectionChangedArgs args) {
                  setState(() {
                    pickedRange = args.value;
                  });
                },
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text(
                  "Cancel",
                  style: GoogleFonts.poppins(color: blue3F9D),
                ),
              ),
              ElevatedButton(
                onPressed: (pickedRange != null &&
                        pickedRange!.startDate != null &&
                        pickedRange!.endDate != null)
                    ? () {
                        salesPro.setDateRange(
                          pickedRange!.startDate,
                          pickedRange!.endDate,
                        );
                        Navigator.pop(context);
                      }
                    : null,
                child: Text(
                  "OK",
                  style: GoogleFonts.poppins(color: blue3F9D),
                ),
              ),
            ],
          );
        },
      );
    },
  );
}
