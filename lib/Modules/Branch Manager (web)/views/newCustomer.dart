import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Branch Manager (web)/views/sales/Provider/branchManager_sales_provider.dart';
import 'package:riviere/Modules/Branch Manager (web)/Branch Controller/dashboardScreenProviderforBM.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Customer Care Manager(web)/widgets/widget_for_customer_care_manager.dart';
import 'package:riviere/Modules/Branch Manager (web)/views/sales/Sales Men/models/NewCustomerModel.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_screen_widgets.dart';

class NewCustomer extends StatefulWidget {
  final String from;
  final String? userRole;
  final String? branchRegion;
  final String? branchRegionId;

  const NewCustomer({
    super.key,
    this.from = 'HOME',
    this.userRole,
    this.branchRegion,
    this.branchRegionId,
  });

  @override
  State<NewCustomer> createState() => _NewCustomerState();
}

class _NewCustomerState extends State<NewCustomer> {
  final ValueNotifier<String?> selectedRegionNotifier =
      ValueNotifier<String?>(null);
  String? _savedJobRole;
  int currentPage = 1;
  int rowsPerPage = 50;

  bool get isBranchManager =>
      widget.userRole == 'Branch Manager' ||
      _savedJobRole == 'Branch Manager' ||
      (widget.branchRegion != null && widget.branchRegion!.isNotEmpty);

  String? get effectiveRegion {
    if (selectedRegionNotifier.value != null &&
        selectedRegionNotifier.value!.isNotEmpty) {
      return selectedRegionNotifier.value;
    }
    if (isBranchManager) {
      final adminPro = Provider.of<AdminProvider>(context, listen: false);
      return widget.branchRegion ??
          (adminPro.bmRegionNames.isNotEmpty
              ? adminPro.bmRegionNames.first
              : null);
    }
    return null;
  }

  String _resolveRegionId(AdminProvider adminPro, String? regionName) {
    if (regionName == null ||
        regionName.isEmpty ||
        regionName == 'Region' ||
        regionName == 'All') {
      return '';
    }
    if (widget.branchRegion != null &&
        widget.branchRegion!.toLowerCase() == regionName.toLowerCase() &&
        widget.branchRegionId != null &&
        widget.branchRegionId!.isNotEmpty) {
      return widget.branchRegionId!;
    }
    final bmIdx = adminPro.bmRegionNames.indexOf(regionName);
    if (bmIdx != -1 && bmIdx < adminPro.bmRegionIds.length) {
      return adminPro.bmRegionIds[bmIdx];
    }
    for (var r in adminPro.regionModelList) {
      if (r.regionName.toLowerCase() == regionName.toLowerCase()) {
        return r.regionId;
      }
    }
    return '';
  }

  @override
  void initState() {
    super.initState();
    if (isBranchManager &&
        widget.branchRegion != null &&
        widget.branchRegion!.isNotEmpty) {
      selectedRegionNotifier.value = widget.branchRegion;
    }

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final prefs = await SharedPreferences.getInstance();
      final storedRole = prefs.getString('job_role') ??
          prefs.getString('STAFF_JOB_ROLE') ??
          prefs.getString('jobRole') ??
          prefs.getString('staffJobRole');
      if (storedRole != null && storedRole.isNotEmpty) {
        _savedJobRole = storedRole;
      }

      if (!mounted) return;
      final adminPro = Provider.of<AdminProvider>(context, listen: false);
      final bmPro =
          Provider.of<BranchManagerSalesProvider>(context, listen: false);

      if (isBranchManager) {
        final regions = await adminPro.loadBmAssignedRegions(
          branchRegion: widget.branchRegion,
          branchRegionId: widget.branchRegionId,
        );
        if (mounted) {
          if (selectedRegionNotifier.value == null ||
              selectedRegionNotifier.value!.isEmpty) {
            final defaultReg = widget.branchRegion ??
                (regions.isNotEmpty ? regions.first : null);
            if (defaultReg != null && defaultReg.isNotEmpty) {
              setState(() {
                selectedRegionNotifier.value = defaultReg;
              });
            }
          }
        }
      }

      if (adminPro.regionListForRepost.length <= 1) {
        adminPro.fetchRegionsFromFirestore();
      }

      final currentReg = effectiveRegion;
      final regId = _resolveRegionId(adminPro, currentReg);
      if (regId.isNotEmpty) {
        bmPro.fetchRoutesByRegionGMHome(regionId: regId);
      } else {
        bmPro.fetchRoutesByRegionGMHome();
      }

      final now = DateTime.now();
      final start = DateTime(now.year, now.month, now.day);
      final end = DateTime(now.year, now.month, now.day, 23, 59, 59);
      bmPro.setDateRange(start, end);

      _fetchData();
    });
  }

  @override
  void dispose() {
    selectedRegionNotifier.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant NewCustomer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.branchRegion != oldWidget.branchRegion ||
        widget.branchRegionId != oldWidget.branchRegionId) {
      if (widget.branchRegion != null && widget.branchRegion!.isNotEmpty) {
        selectedRegionNotifier.value = widget.branchRegion;
      }
      final now = DateTime.now();
      final start = DateTime(now.year, now.month, now.day);
      final end = DateTime(now.year, now.month, now.day, 23, 59, 59);
      final bmPro =
          Provider.of<BranchManagerSalesProvider>(context, listen: false);
      bmPro.setDateRange(start, end);
      _fetchData();
    }
  }

  void _fetchData({int page = 0}) {
    if (!mounted) return;
    final salesPro =
        Provider.of<BranchManagerSalesProvider>(context, listen: false);
    final adminPro = Provider.of<AdminProvider>(context, listen: false);

    final reg = effectiveRegion;
    final regionId = _resolveRegionId(adminPro, reg);

    salesPro.limit = rowsPerPage;
    salesPro.gmLimit = rowsPerPage;

    if (page == 0) {
      if (regionId.isNotEmpty) {
        salesPro.setBranchRegion(regionId);
        salesPro.getBranchAllNewCustomersGM(
          widget.from,
          salesPro.routeNoSelected,
          regionId,
        );
      } else if (isBranchManager) {
        salesPro.getBranchAllNewCustomers(
          widget.from,
          salesPro.routeNoSelected,
        );
      } else {
        salesPro.getBranchAllNewCustomersGMHome(
          widget.from,
          salesPro.routeNoSelected,
        );
      }
    } else {
      if (regionId.isNotEmpty) {
        salesPro.fetchCustomersReportsAtPageGM(
          page,
          widget.from,
          salesPro.routeNoSelected,
          regionId,
        );
      } else if (isBranchManager) {
        salesPro.fetchCustomersReportsAtPage(
          page,
          widget.from,
          salesPro.routeNoSelected,
        );
      } else {
        salesPro.fetchCustomersReportsAtPageGMHome(
          page,
          widget.from,
          salesPro.routeNoSelected,
        );
      }
    }
  }

  void _showRowsPerPageMenu(BuildContext context, TapDownDetails details) {
    final RenderBox overlay =
        Overlay.of(context).context.findRenderObject() as RenderBox;
    final position = RelativeRect.fromRect(
      Rect.fromLTWH(
          details.globalPosition.dx, details.globalPosition.dy - 160, 0, 0),
      Offset.zero & overlay.size,
    );

    showMenu<int>(
      context: context,
      position: position,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      color: Colors.white,
      elevation: 4,
      items: [25, 50, 100, 200].map((int value) {
        final isSelected = rowsPerPage == value;
        return PopupMenuItem<int>(
          value: value,
          height: 38,
          child: Row(
            children: [
              Text(
                "$value rows",
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                  color: isSelected ? const Color(0xFF304BA5) : Colors.black87,
                ),
              ),
              if (isSelected) ...[
                const Spacer(),
                const Icon(Icons.check, size: 16, color: Color(0xFF304BA5)),
              ],
            ],
          ),
        );
      }).toList(),
    ).then((int? newValue) {
      if (newValue != null && newValue != rowsPerPage) {
        setState(() {
          rowsPerPage = newValue;
          currentPage = 1;
        });
        _fetchData(page: 0);
      }
    });
  }

  Widget _buildPaginationRow(
      BranchManagerSalesProvider salesPro, int currentPg, int totalPages) {
    return ReportPaginationWidget(
      currentPage: currentPg,
      totalPages: totalPages,
      rowsPerPage: rowsPerPage,
      onPageChanged: (page) {
        if (salesPro.loaderBool) return;
        setState(() {
          currentPage = page;
        });
        _fetchData(page: page - 1);
      },
      onRowsPerPageTap: (details) {
        _showRowsPerPageMenu(context, details);
      },
    );
  }



  final List<String> allColumns = [
    'Sl No',
    'Region',
    'Route',
    'Join Date',
    'Customer Category',
    'Added By Type',
    'Added By Staff',
    'Customer ID',
    'Customer Name',
    'Initial Bottles',
    'DSR Bottles',
    'This Week',
    'Last Week',
    '2nd Last Week',
  ];

  Widget _buildDataTable(List<String> columns,
      List<NewCustomerModel> customerList, BuildContext context) {
    final Map<int, TableColumnWidth> columnWidths = const {
      0: FixedColumnWidth(60.0), // Sl No
      1: FixedColumnWidth(120.0), // Region
      2: FixedColumnWidth(100.0), // Route
      3: FixedColumnWidth(120.0), // Join Date
      4: FixedColumnWidth(160.0), // Customer Category
      5: FixedColumnWidth(140.0), // Added By Type
      6: FixedColumnWidth(160.0), // Added By Staff
      7: FixedColumnWidth(140.0), // Customer ID
      8: FixedColumnWidth(200.0), // Customer Name
      9: FixedColumnWidth(120.0), // Initial Bottles
      10: FixedColumnWidth(120.0), // DSR Bottles
      11: FixedColumnWidth(100.0), // This Week
      12: FixedColumnWidth(100.0), // Last Week
      13: FixedColumnWidth(120.0), // 2nd Last Week
    };

    final headerTable = Table(
      columnWidths: columnWidths,
      border: TableBorder.all(
        color: Colors.white,
        width: 1.5,
      ),
      children: [
        TableRow(
          decoration: BoxDecoration(color: blue8ED0),
          children: columns.asMap().entries.map((entry) {
            final index = entry.key;
            final column = entry.value;
            Widget label = Text(
              column,
              style: const TextStyle(
                color: whiteFFFF,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            );

            if ([
              'Join Date',
              'Initial Bottles',
              'DSR Bottles',
              'This Week',
              'Last Week',
              '2nd Last Week'
            ].contains(column)) {
              label = Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Expanded(child: label),
                  sizedBoxWT10,
                  Image.asset(
                    'assets/icons/sortIcon.png',
                    height: 16,
                    width: 16,
                  ),
                ],
              );
            }

            return Container(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
              alignment: _isAlignedRight(index, columns)
                  ? Alignment.centerRight
                  : Alignment.centerLeft,
              child: label,
            );
          }).toList(),
        ),
      ],
    );

    final bodyTable = Table(
      columnWidths: columnWidths,
      border: TableBorder.all(
        color: Colors.white,
        width: 1.5,
      ),
      children: List.generate(
        customerList.length,
        (index) {
          final customer = customerList[index];
          final List<String> rowData = [
            customer.slNo.toString(),
            customer.region.isNotEmpty ? customer.region : '-',
            customer.rountNo.isNotEmpty ? customer.rountNo : '-',
            _formatDate(customer.joinDate),
            customer.customerCategory.isNotEmpty
                ? customer.customerCategory
                : '-',
            customer.addedByType.isNotEmpty ? customer.addedByType : '-',
            customer.addedExcecutive.isNotEmpty
                ? customer.addedExcecutive
                : '-',
            customer.displayCustomerId,
            customer.name.isNotEmpty ? customer.name : '-',
            customer.intialBottles.toString(),
            customer.dsrBottles.toString(),
            customer.thisWeek.isNotEmpty ? customer.thisWeek : '-',
            customer.lastWeek.isNotEmpty ? customer.lastWeek : '-',
            customer.secondLastWeek.isNotEmpty ? customer.secondLastWeek : '-',
          ];

          return TableRow(
            decoration: BoxDecoration(
              color: index.isEven ? Colors.white : whiteF5F5,
            ),
            children: rowData.asMap().entries.map((entry) {
              final cell = entry.value;
              final columnIndex = entry.key;
              return Container(
                padding:
                    const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
                alignment: _isAlignedRight(columnIndex, columns)
                    ? Alignment.centerRight
                    : Alignment.centerLeft,
                child: Text(
                  cell,
                  style: const TextStyle(
                    color: black2129,
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              );
            }).toList(),
          );
        },
      ),
    );

    const double totalWidth = 1620.0;

    return SizedBox(
      width: double.infinity,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: SizedBox(
          width: totalWidth,
          child: Column(
            children: [
              headerTable,
              Expanded(
                child: SingleChildScrollView(
                  scrollDirection: Axis.vertical,
                  child: bodyTable,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  bool _isAlignedRight(int columnIndex, List<String> columns) {
    final alignedColumns = [
      'Initial Bottles',
      'DSR Bottles',
      'This Week',
      'Last Week',
      '2nd Last Week'
    ];
    if (columnIndex < columns.length) {
      return alignedColumns.contains(columns[columnIndex]);
    }
    return false;
  }

  Widget _buildFilters(
      BuildContext context,
      BranchManagerSalesProvider salesPro,
      AdminProvider adminPro,
      double height,
      double width) {
    final regionList = isBranchManager
        ? adminPro.bmRegionNames
        : adminPro.regionListForRepost.where((r) => r != 'Region').toList();

    return Row(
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
                    icon: const Icon(Icons.arrow_back_ios),
                  ),
                ),
                // Region Filter (Added to old filters)
                Visibility(
                  visible: widget.from != 'ROUTE',
                  child: Expanded(
                    child: buildDropdownField(
                      'Region',
                      regionList,
                      selectedRegionNotifier,
                      (value) {
                        setState(() {
                          selectedRegionNotifier.value = value;
                          currentPage = 1;
                        });
                        bmPro.selectedActivityRoutee = null;
                        bmPro.selectedActivityRoute.value = null;

                        final regId = _resolveRegionId(adminPro, value);
                        if (regId.isNotEmpty) {
                          bmPro.fetchRoutesByRegionGMHome(regionId: regId);
                        } else {
                          bmPro.fetchRoutesByRegionGMHome();
                        }
                      },
                      100,
                      height / 17,
                      width / 125,
                      16,
                    ),
                  ),
                ),
                if (widget.from != 'ROUTE') const SizedBox(width: 16.0),
                // Route Filter
                Visibility(
                  visible: widget.from != 'ROUTE',
                  child: Expanded(
                    child: buildDropdownField(
                      ' Route',
                      bmPro.routeList,
                      bmPro.selectedActivityRoute,
                      (value) {
                        bmPro.selectedActivityRoutee = value;
                        setState(() {
                          currentPage = 1;
                        });
                      },
                      100,
                      height / 17,
                      width / 125,
                      16,
                    ),
                  ),
                ),
                if (widget.from != 'ROUTE') const SizedBox(width: 16.0),
                // Date Range Filter
                SizedBox(
                  width: 250,
                  child: InkWell(
                    onTap: () {
                      _showDateRangePickerDialog(context, salesPro, () {
                        setState(() {
                          currentPage = 1;
                        });
                      });
                    },
                    child: Container(
                      height: height / 17,
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        color: Colors.white,
                        border: Border.all(
                            color: const Color(0xFF9B9B9B), width: 1),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          const Icon(
                            Icons.calendar_month,
                            color: black5454,
                            size: 20,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              salesPro.selectedFromDate != null &&
                                      salesPro.selectedToDate != null
                                  ? "${_formatDate(salesPro.selectedFromDate)} - ${_formatDate(salesPro.selectedToDate)}"
                                  : "Select Date Range",
                              style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: black5454),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16.0),
                // Added By Type Filter
                Expanded(
                  child: buildDropdownField(
                    'Select Added Type',
                    ['salesman', 'sales executive', 'driver', 'sales manager'],
                    bmPro.selectedAddedType,
                    (value) {
                      bmPro.filterSelectedCategory = value;
                      setState(() {
                        currentPage = 1;
                      });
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
        const SizedBox(width: 10),
        // Apply Button
        Consumer<BranchManagerSalesProvider>(builder: (context, valuee, child) {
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
                  (selectedRegionNotifier.value != null &&
                      selectedRegionNotifier.value!.isNotEmpty)) {
                setState(() {
                  currentPage = 1;
                });
                _fetchData(page: 0);
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Center(child: Text('Please select Filter Options')),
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
                borderRadius: BorderRadius.circular(30),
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
        const SizedBox(width: 10),
        // Refresh Button
        InkWell(
          onTap: () {
            setState(() {
              currentPage = 1;
            });
            BranchManagerSalesProvider bmSalesProvider =
                Provider.of<BranchManagerSalesProvider>(context, listen: false);
            bmSalesProvider.limit = rowsPerPage;
            bmSalesProvider.gmLimit = rowsPerPage;
            final now = DateTime.now();
            final start = DateTime(now.year, now.month, now.day);
            final end = DateTime(now.year, now.month, now.day, 23, 59, 59);
            if (isBranchManager) {
              bmSalesProvider.clearFilterNewCustomers(widget.from);
              bmSalesProvider.setDateRange(start, end);
              final defReg = widget.branchRegion ??
                  (adminPro.bmRegionNames.isNotEmpty
                      ? adminPro.bmRegionNames.first
                      : null);
              setState(() {
                selectedRegionNotifier.value = defReg;
              });
              final regId = _resolveRegionId(adminPro, defReg);
              if (regId.isNotEmpty) {
                bmSalesProvider.fetchRoutesByRegionGMHome(regionId: regId);
                bmSalesProvider.getBranchAllNewCustomersGM(
                    widget.from, '', regId);
              } else {
                bmSalesProvider.getBranchAllNewCustomers(widget.from, '');
              }
            } else {
              bmSalesProvider.clearFilterNewCustomersGMHome(widget.from);
              bmSalesProvider.setDateRange(start, end);
              setState(() {
                selectedRegionNotifier.value = null;
              });
              bmSalesProvider.fetchRoutesByRegionGMHome();
              bmSalesProvider.getBranchAllNewCustomersGMHome(widget.from, '');
            }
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
        const SizedBox(width: 10),
        // Excel Export Button
        Consumer<BranchManagerSalesProvider>(
          builder: (context, val, _) {
            return InkWell(
              onTap: val.isExportingExcel
                  ? null
                  : () {
                      final adminPro =
                          Provider.of<AdminProvider>(context, listen: false);
                      final reg = effectiveRegion;
                      final regId = _resolveRegionId(adminPro, reg);

                      val.exportNewCustomersExcel(
                        context: context,
                        region: reg,
                        regionId: regId,
                        routeNo: val.selectedActivityRoutee,
                        staffType: val.filterSelectedCategory,
                        fromDate: val.selectedFromDate,
                        toDate: val.selectedToDate,
                        from: widget.from,
                        screenType: isBranchManager ? 'BM' : 'GM_HOME',
                      );
                    },
              child: Container(
                width: 35,
                height: 35,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                  border: Border.all(color: Colors.grey.shade300),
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
    );
  }

  Widget _buildTableSection(BranchManagerSalesProvider va, AdminProvider adminPro,
      double height, double width, BuildContext context) {
    if (va.loaderBool && va.filterBranchWiseNewCustomersList.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }
    if (va.isBackendServerNotFound) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.cloud_off, size: 64, color: Colors.redAccent),
            const SizedBox(height: 16),
            const Text(
              "Backend server not found",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.redAccent,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              "Please ensure the backend server is running and try again.",
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: blue0DED,
                padding: const EdgeInsets.symmetric(
                    horizontal: 24, vertical: 12),
              ),
              onPressed: () {
                _fetchData(page: (currentPage - 1).clamp(0, 1000000));
              },
              icon: const Icon(Icons.refresh, color: Colors.white),
              label: const Text(
                "Retry",
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      );
    }
    if (va.filterBranchWiseNewCustomersList.isEmpty) {
      return const Center(child: Text("No Customers Available"));
    }
    if (va.loaderBool) {
      return const Center(child: CircularProgressIndicator());
    }

    final List<NewCustomerModel> displayList;
    if (va.customerDocCount <= 0 &&
        va.filterBranchWiseNewCustomersList.length > rowsPerPage) {
      int start = (currentPage - 1) * rowsPerPage;
      int end = (start + rowsPerPage)
          .clamp(0, va.filterBranchWiseNewCustomersList.length);
      displayList = start < va.filterBranchWiseNewCustomersList.length
          ? va.filterBranchWiseNewCustomersList.sublist(start, end)
          : <NewCustomerModel>[];
    } else {
      displayList = va.filterBranchWiseNewCustomersList;
    }

    return _buildDataTable(allColumns, displayList, context);
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    final sidebarProvider = Provider.of<DashboardScreenProviderForBM>(context);
    final adminPro = Provider.of<AdminProvider>(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),
      body: Column(
        children: [
          // 1. Heading and Back Button
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10),
            child: Container(
              height: 60,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                    color: CupertinoColors.inactiveGray.withOpacity(0.34)),
              ),
              child: Row(
                children: [
                  InkWell(
                    onTap: () {
                      sidebarProvider.backToPreviousScreen();
                    },
                    child: Container(
                      height: 40,
                      width: 40,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(
                            color:
                                CupertinoColors.inactiveGray.withOpacity(0.34)),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.arrow_back_ios_new,
                        color: grey4F4F,
                        size: 16,
                      ),
                    ),
                  ),
                  sizedBoxWT15,
                  Expanded(
                    child: Text_Widget(
                      text: "New Customers",
                      fontSize: 18,
                      fontweight: FontWeight.w600,
                      color: black1111,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // 2. Main Content (Filters, Scrollable Table Body, and Pagination Footer)
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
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
                    final totalCount = salesPro.customerDocCount > 0
                        ? salesPro.customerDocCount
                        : salesPro.filterBranchWiseNewCustomersList.length;
                    final totalPages =
                        totalCount > 0 ? (totalCount / rowsPerPage).ceil() : 1;
                    final currentPg = salesPro.customerDocCount > 0
                        ? (salesPro.customerCurrentPageIndex + 1)
                            .clamp(1, totalPages)
                        : currentPage.clamp(1, totalPages);

                    return Padding(
                      padding: const EdgeInsets.all(15),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _buildFilters(
                              context, salesPro, adminPro, height, width),
                          sizedBoxHT10,
                          Expanded(
                            child: _buildTableSection(
                                salesPro, adminPro, height, width, context),
                          ),
                          if (!salesPro.isBackendServerNotFound) ...[
                            const SizedBox(height: 10),
                            _buildPaginationRow(salesPro, currentPg, totalPages),
                          ],
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ],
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

Future<void> _showDateRangePickerDialog(
    BuildContext context, BranchManagerSalesProvider salesPro,
    [VoidCallback? onApplied]) async {
  DateTime? tempStart = salesPro.selectedFromDate;
  DateTime? tempEnd = salesPro.selectedToDate;
  bool isManual = false;

  final fromController = TextEditingController(
    text: tempStart != null
        ? "${tempStart.day.toString().padLeft(2, '0')}/${tempStart.month.toString().padLeft(2, '0')}/${tempStart.year}"
        : "",
  );
  final toController = TextEditingController(
    text: tempEnd != null
        ? "${tempEnd.day.toString().padLeft(2, '0')}/${tempEnd.month.toString().padLeft(2, '0')}/${tempEnd.year}"
        : "",
  );

  await showDialog(
    context: context,
    builder: (BuildContext ctx) {
      return StatefulBuilder(
        builder: (context, setDialogState) {
          return Dialog(
            surfaceTintColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Container(
              width: 360,
              height: 430,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Select Date Range",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: Icon(
                              isManual
                                  ? Icons.calendar_month
                                  : Icons.edit_calendar_outlined,
                              size: 20,
                              color: const Color(0xFF304BA5),
                            ),
                            tooltip: isManual
                                ? "Switch to Calendar"
                                : "Switch to Manual Input",
                            onPressed: () {
                              setDialogState(() {
                                isManual = !isManual;
                              });
                            },
                          ),
                          InkWell(
                            onTap: () => Navigator.pop(ctx),
                            borderRadius: BorderRadius.circular(15),
                            child: Container(
                              padding: const EdgeInsets.all(4),
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: Color(0xFFF1F3F5),
                              ),
                              child: const Icon(
                                Icons.close,
                                size: 16,
                                color: Color(0xFF364152),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Divider(height: 1),
                  const SizedBox(height: 8),
                  Expanded(
                    child: isManual
                        ? Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 4,
                              vertical: 12,
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                TextField(
                                  controller: fromController,
                                  keyboardType: TextInputType.datetime,
                                  style: const TextStyle(fontSize: 13),
                                  decoration: InputDecoration(
                                    labelText: "From Date (DD/MM/YYYY)",
                                    hintText: "DD/MM/YYYY",
                                    labelStyle: const TextStyle(fontSize: 12),
                                    hintStyle: const TextStyle(
                                      fontSize: 12,
                                      color: Color(0xFF7A8290),
                                    ),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    contentPadding:
                                        const EdgeInsets.symmetric(
                                      horizontal: 14,
                                      vertical: 12,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 18),
                                TextField(
                                  controller: toController,
                                  keyboardType: TextInputType.datetime,
                                  style: const TextStyle(fontSize: 13),
                                  decoration: InputDecoration(
                                    labelText: "To Date (DD/MM/YYYY)",
                                    hintText: "DD/MM/YYYY",
                                    labelStyle: const TextStyle(fontSize: 12),
                                    hintStyle: const TextStyle(
                                      fontSize: 12,
                                      color: Color(0xFF7A8290),
                                    ),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    contentPadding:
                                        const EdgeInsets.symmetric(
                                      horizontal: 14,
                                      vertical: 12,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          )
                        : SfDateRangePicker(
                            backgroundColor: Colors.white,
                            selectionMode: DateRangePickerSelectionMode.range,
                            selectionColor: const Color(0xFF304BA5),
                            startRangeSelectionColor: const Color(0xFF304BA5),
                            endRangeSelectionColor: const Color(0xFF304BA5),
                            rangeSelectionColor:
                                const Color(0xFF304BA5).withOpacity(0.12),
                            todayHighlightColor: const Color(0xFF304BA5),
                            initialSelectedRange: tempStart != null &&
                                    tempEnd != null
                                ? PickerDateRange(tempStart, tempEnd)
                                : (tempStart != null
                                    ? PickerDateRange(tempStart, tempStart)
                                    : null),
                            headerStyle: const DateRangePickerHeaderStyle(
                              backgroundColor: Colors.white,
                              textAlign: TextAlign.center,
                              textStyle: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: Colors.black87,
                              ),
                            ),
                            monthViewSettings:
                                const DateRangePickerMonthViewSettings(
                              firstDayOfWeek: 1,
                              viewHeaderStyle: DateRangePickerViewHeaderStyle(
                                backgroundColor: Colors.white,
                              ),
                            ),
                            monthCellStyle:
                                const DateRangePickerMonthCellStyle(
                              textStyle: TextStyle(color: Colors.black87),
                            ),
                            onSelectionChanged:
                                (DateRangePickerSelectionChangedArgs args) {
                              if (args.value is PickerDateRange) {
                                setDialogState(() {
                                  tempStart = args.value.startDate;
                                  tempEnd = args.value.endDate ??
                                      args.value.startDate;
                                  if (tempStart != null) {
                                    fromController.text =
                                        "${tempStart!.day.toString().padLeft(2, '0')}/${tempStart!.month.toString().padLeft(2, '0')}/${tempStart!.year}";
                                  }
                                  if (tempEnd != null) {
                                    toController.text =
                                        "${tempEnd!.day.toString().padLeft(2, '0')}/${tempEnd!.month.toString().padLeft(2, '0')}/${tempEnd!.year}";
                                  }
                                });
                              }
                            },
                          ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () {
                          salesPro.setDateRange(null, null);
                          onApplied?.call();
                          Navigator.pop(ctx);
                        },
                        child: const Text(
                          "Clear",
                          style: TextStyle(
                            color: Colors.redAccent,
                            fontSize: 12,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton(
                        onPressed: () {
                          if (isManual) {
                            try {
                              List<String> d1 =
                                  fromController.text.trim().split('/');
                              List<String> d2 =
                                  toController.text.trim().split('/');

                              if (d1.length == 3 && d2.length == 3) {
                                final s = DateTime(
                                  int.parse(d1[2]),
                                  int.parse(d1[1]),
                                  int.parse(d1[0]),
                                );
                                final e = DateTime(
                                  int.parse(d2[2]),
                                  int.parse(d2[1]),
                                  int.parse(d2[0]),
                                  23,
                                  59,
                                  59,
                                );
                                salesPro.setDateRange(s, e);
                                onApplied?.call();
                                Navigator.pop(ctx);
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                        "Invalid date format! Use DD/MM/YYYY"),
                                    backgroundColor: Colors.red,
                                  ),
                                );
                              }
                            } catch (e) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                      "Invalid date format! Use DD/MM/YYYY"),
                                  backgroundColor: Colors.red,
                                ),
                              );
                            }
                          } else {
                            if (tempStart != null) {
                              final end = tempEnd ?? tempStart!;
                              salesPro.setDateRange(tempStart!, end);
                              onApplied?.call();
                            }
                            Navigator.pop(ctx);
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF304BA5),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                        ),
                        child: const Text(
                          "Apply",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      );
    },
  );
}
