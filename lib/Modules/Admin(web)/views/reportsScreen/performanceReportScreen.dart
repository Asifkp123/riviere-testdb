import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/serviceAgreementReportScreen.dart'
    hide FirestorePaginationWidget;
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/widgets/customDropDouwnButton.dart';
import 'package:riviere/Modules/SalesManager/Widgets/custom_autocomplete_search.dart';
import 'package:riviere/Widgets/firestore_pagination_widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class PerformanceReportScreen extends StatefulWidget {
  const PerformanceReportScreen({super.key});

  @override
  State<PerformanceReportScreen> createState() =>
      _PerformanceReportScreenState();
}

class _PerformanceReportScreenState extends State<PerformanceReportScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final adminPro = Provider.of<AdminProvider>(context, listen: false);
      if (adminPro.regionListForRepost.length <= 1) {
        adminPro.fetchRegionsFromFirestore();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    final sidebarProvider =
        Provider.of<DashboardScreenProviderForAdmin>(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),
      body: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(12),
            topRight: Radius.circular(12),
          ),
        ),
        child: Consumer<AdminProvider>(
          builder: (context, adminPro, child) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Header section
                Container(
                  padding:
                      const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.1),
                        spreadRadius: 1,
                        blurRadius: 2,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      sidebarProvider.isReportSidebarVisible == false
                          ? Container(
                              height: 40,
                              width: 40,
                              decoration: BoxDecoration(
                                color: whiteF4F5,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Center(
                                child: InkWell(
                                  onTap: () {
                                    sidebarProvider
                                        .toggleReportSidebarVisibility();
                                  },
                                  child: Image.asset(
                                    'assets/web/arrow-right-double.png',
                                    scale: 4,
                                  ),
                                ),
                              ),
                            )
                          : const SizedBox(),
                      const SizedBox(width: 16),
                      Text_Widget(
                        text: "Performance Report",
                        fontSize: 22,
                        fontweight: wt500,
                      ),
                    ],
                  ),
                ),
                sizedBoxHT10,

                // First row of filters
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Row(
                    children: [
                      // Date Range Picker
                      GestureDetector(
                        onTap: () async {
                          adminPro.selectCustomerReportDateFilter(context);
                        },
                        child: Container(
                          width: 220,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30),
                            border: Border.all(color: Colors.grey),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.5),
                                spreadRadius: 1,
                                blurRadius: 2,
                                offset: const Offset(0, 1),
                              ),
                            ],
                            color: Colors.white,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  adminPro.fromCustomerReportDate != null &&
                                          adminPro.toCustomerReportDate != null
                                      ? (DateFormat('dd/MM/yyyy').format(adminPro
                                                  .fromCustomerReportDate!) ==
                                              DateFormat('dd/MM/yyyy').format(
                                                  adminPro
                                                      .toCustomerReportDate!)
                                          ? DateFormat('dd/MM/yyyy').format(
                                              adminPro.fromCustomerReportDate!)
                                          : '${DateFormat('dd/MM/yyyy').format(adminPro.fromCustomerReportDate!)} - ${DateFormat('dd/MM/yyyy').format(adminPro.toCustomerReportDate!)}')
                                      : 'Select Date Range',
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    color: grey5454,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                  textAlign: TextAlign.center,
                                ),
                              ),
                              const SizedBox(width: 5),
                              const Icon(
                                Icons.calendar_month,
                                color: grey5454,
                                size: 20,
                              ),
                              const SizedBox(width: 10),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 16.0),

                      // Region Dropdown
                      Expanded(
                        flex: 1,
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.5),
                                spreadRadius: 1,
                                blurRadius: 2,
                                offset: const Offset(0, 1),
                              ),
                            ],
                          ),
                          child: DropdownButtonExample(
                            options: adminPro.regionListForRepost,
                            initialValue: adminPro.selectedPerformanceRegion,
                            onChanged: (region) {
                              adminPro.onPerformanceRegionChanged(region);
                            },
                          ),
                        ),
                      ),
                      const SizedBox(width: 16.0),

                      // Route Dropdown (Dynamically displays based on region)
                      Expanded(
                        flex: 1,
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.5),
                                spreadRadius: 1,
                                blurRadius: 2,
                                offset: const Offset(0, 1),
                              ),
                            ],
                          ),
                          child: CustomAutocomplete(
                            key: ValueKey(adminPro.selectedPerformanceRegion),
                            showTitle: false,
                            onChanged: (v) {
                              if (v.isNotEmpty) {
                                adminPro.setSelectedPerformanceRoute(v);
                              } else {
                                adminPro.setSelectedPerformanceRoute('Route');
                              }
                            },
                            title: "",
                            hintText: "Routes",
                            hintTextSize: 14,
                            hintTextColor: black1111,
                            options: adminPro.getRoutesByRegion(
                              context,
                              adminPro.selectedPerformanceRegion,
                            ),
                            onSelected: (String? selection) {
                              if (selection != null) {
                                adminPro.setSelectedPerformanceRoute(selection);
                              }
                            },
                            borderRadius: 30,
                            borderColor: grey9B9B,
                            showShadow: true,
                            titleStyle: const TextStyle(
                              color: black1111,
                              fontWeight: FontWeight.w500,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ),
                      sizedBoxWT10,

                      // Excel Download Button
                      Consumer<AdminProvider>(
                        builder: (context, adminPro, _) {
                          if (adminPro.isDownloadingPerformanceExcel) {
                            return const Center(
                              child: Padding(
                                padding: EdgeInsets.all(8.0),
                                child: CircularProgressIndicator(),
                              ),
                            );
                          }
                          return InkWell(
                            onTap: () {
                              adminPro.exportAllPerformanceReportExcelApi();
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 12, horizontal: 12),
                              decoration: BoxDecoration(
                                color: whiteFFFF,
                                borderRadius: BorderRadius.circular(30),
                                border: Border.all(color: blue3F9D),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.5),
                                    spreadRadius: 1,
                                    blurRadius: 2,
                                    offset: const Offset(0, 1),
                                  ),
                                ],
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.asset(
                                    'assets/icons/excel.png',
                                    scale: 4,
                                    color: blue3F9D,
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
                sizedBoxHT10,

                // Second row of filters
                Padding(
                  padding: const EdgeInsets.only(
                      left: 16.0, bottom: 16.0, right: 16.0),
                  child: Row(
                    children: [
                      // Staff Type dropdown
                      Container(
                        width: 180,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.5),
                              spreadRadius: 1,
                              blurRadius: 2,
                              offset: const Offset(0, 1),
                            ),
                          ],
                        ),
                        child: DropdownServiceAgreement(
                          options: const [
                            'Staff Type',
                            'Salesman',
                            'Sales Executive',
                            'Driver',
                            'Customer Care'
                          ],
                          value: adminPro.selectedPerformanceStaffType,
                          onChanged: (String? selection) {
                            if (selection != null) {
                              adminPro
                                  .setSelectedPerformanceStaffType(selection);
                            }
                          },
                        ),
                      ),
                      sizedBoxWT10,

                      // Select Staff Autocomplete (Loads list for selected region)
                      SizedBox(
                        width: 220,
                        child: PerformanceStaffAutocomplete(
                          key: ValueKey(
                              "${adminPro.selectedPerformanceRegion}_${adminPro.selectedPerformanceRoute}_${adminPro.selectedPerformanceStaffType}"),
                          options: adminPro.performanceStaffNamesList,
                          initialValue: adminPro.selectedPerformanceStaffName,
                          isRegionSelected: adminPro.selectedPerformanceRegion !=
                                  'Region' &&
                              adminPro.selectedPerformanceRegion != 'All' &&
                              adminPro
                                  .selectedPerformanceRegion.trim().isNotEmpty,
                          onChanged: (val) {
                            adminPro.updateSelectedPerformanceStaffName(val);
                          },
                        ),
                      ),
                      sizedBoxWT10,

                      // Action Buttons: Search & Clear/Reset
                      Row(
                        children: [
                          InkWell(
                            onTap: () {
                              adminPro.fetchInitialPerformanceReport(
                                regionQuery: adminPro.selectedPerformanceRegion,
                                routeQuery: adminPro.selectedPerformanceRoute,
                                staffType:
                                    adminPro.selectedPerformanceStaffType,
                                staffName:
                                    adminPro.selectedPerformanceStaffName,
                                fromDate: adminPro.fromCustomerReportDate,
                                toDate: adminPro.toCustomerReportDate,
                              );
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 12, horizontal: 15),
                              decoration: BoxDecoration(
                                color: blue3F9D,
                                borderRadius: BorderRadius.circular(27),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.5),
                                    spreadRadius: 1,
                                    blurRadius: 2,
                                    offset: const Offset(0, 1),
                                  ),
                                ],
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Icon(
                                    Icons.search,
                                    color: whiteFFFF,
                                  ),
                                  sizedBoxWT5,
                                  const Text_Widget(
                                    text: 'Search',
                                    fontSize: 15,
                                    fontweight: FontWeight.w500,
                                    color: whiteF4F4,
                                  )
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 10.0),
                          InkWell(
                            onTap: () {
                              adminPro.clearPerformanceReports();
                            },
                            child: Container(
                              height: 50,
                              width: 50,
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                border: Border.all(color: grey),
                                shape: BoxShape.circle,
                                color: whiteFFFF,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.3),
                                    spreadRadius: 1,
                                    blurRadius: 2,
                                    offset: const Offset(0, 1),
                                  ),
                                ],
                              ),
                              child: const Center(
                                child: Icon(
                                  Icons.replay,
                                  size: 30,
                                  color: black0000,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // Data Table View
                Expanded(
                  child: PerformanceReportTable(adminPro: adminPro),
                ),

                // Pagination Row
                adminPro.hasSearchedPerformanceReport &&
                        adminPro.filterPerformanceReportList.isNotEmpty
                    ? Container(
                        width: width,
                        color: clFFFFFF,
                        child: const Padding(
                          padding: EdgeInsets.only(top: 10.0, bottom: 10.0),
                          child: Center(child: PerformancePaginationWidget()),
                        ),
                      )
                    : const SizedBox(),
              ],
            );
          },
        ),
      ),
    );
  }
}

class PerformanceReportTable extends StatelessWidget {
  final AdminProvider adminPro;
  const PerformanceReportTable({super.key, required this.adminPro});

  @override
  Widget build(BuildContext context) {
    final DateFormat fmt = DateFormat('dd/MM/yyyy');

    if (adminPro.isLoadingPerformanceReport) {
      return const Padding(
        padding: EdgeInsets.all(32.0),
        child: Center(
          child: CircularProgressIndicator(color: Color(0xFF3F9DFF)),
        ),
      );
    }

    if (!adminPro.hasSearchedPerformanceReport) {
      return const Padding(
        padding: EdgeInsets.all(32.0),
        child: Center(
          child: Text(
            'Apply filters and click Search to load report data.',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: grey5454,
            ),
          ),
        ),
      );
    }

    if (adminPro.filterPerformanceReportList.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(32.0),
        child: Center(child: Text('No data available')),
      );
    }

    final List<String> columns = [
      'SL',
      'Date',
      'Region',
      'Route',
      'Staff Type',
      'Staff Name',
      'Added by Staff or Reference',
      'Total New Customer Count',
      'Coupon Customer Count',
    ];

    final List<double> colWidths = [
      60, // SL
      130, // Date
      140, // Region
      120, // Route
      160, // Staff Type
      180, // Staff Name
      220, // Added by Staff or Reference
      200, // Total New Customer Count
      190, // Coupon Customer Count
    ];

    double totalWidth =
        colWidths.fold(0.0, (a, b) => a + b) + (columns.length * 20);

    return Container(
      width: double.infinity,
      color: Colors.white,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: SizedBox(
          width: totalWidth,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                decoration: const BoxDecoration(
                  color: blueF3FF,
                  border: Border(
                    top: BorderSide(color: Colors.white, width: 1.5),
                    bottom: BorderSide(color: Colors.white, width: 1.5),
                  ),
                ),
                child: Row(
                  children: List.generate(columns.length, (index) {
                    return Container(
                      width: colWidths[index] + 20,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 16),
                      decoration: BoxDecoration(
                        border: Border(
                          right:
                              const BorderSide(color: Colors.white, width: 1.5),
                          left: index == 0
                              ? const BorderSide(
                                  color: Colors.white, width: 1.5)
                              : BorderSide.none,
                        ),
                      ),
                      alignment: Alignment.centerLeft,
                      child: Text(
                        columns[index],
                        style: _headerStyle,
                      ),
                    );
                  }),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: adminPro.filterPerformanceReportList.length,
                  itemExtent: 52,
                  itemBuilder: (context, index) {
                    final item = adminPro.filterPerformanceReportList[index];
                    final rowColor =
                        index.isEven ? Colors.white : const Color(0xFFF5F5F5);

                    final dateStr =
                        item.date != null ? fmt.format(item.date!) : '-';

                    final slNumber = item.serialNumber != null
                        ? '${item.serialNumber}'
                        : '${(adminPro.performanceReportCurrentPageIndex * adminPro.performanceReportPageSize) + index + 1}';

                    final List<String> cellValues = [
                      slNumber,
                      dateStr,
                      item.region,
                      item.route,
                      item.staffType,
                      item.staffName,
                      item.addedByStaffOrReference,
                      NumberFormat('#,###').format(item.totalNewCustomerCount),
                      NumberFormat('#,###').format(item.couponCustomerCount),
                    ];

                    return Container(
                      decoration: BoxDecoration(
                        color: rowColor,
                        border: const Border(
                          bottom: BorderSide(color: Colors.white, width: 1.5),
                        ),
                      ),
                      child: Row(
                        children: List.generate(cellValues.length, (colIndex) {
                          return Container(
                            width: colWidths[colIndex] + 20,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 10),
                            decoration: BoxDecoration(
                              border: Border(
                                right: const BorderSide(
                                    color: Colors.white, width: 1.5),
                                left: colIndex == 0
                                    ? const BorderSide(
                                        color: Colors.white, width: 1.5)
                                    : BorderSide.none,
                              ),
                            ),
                            alignment: Alignment.centerLeft,
                            child: Text(
                              cellValues[colIndex],
                              style: _cellStyle,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          );
                        }),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static const TextStyle _headerStyle = TextStyle(
    color: black1111,
    fontSize: 14,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle _cellStyle = TextStyle(
    color: Color(0xFF545454),
    fontSize: 14,
    fontWeight: FontWeight.w600,
  );
}

class PerformancePaginationWidget extends StatelessWidget {
  const PerformancePaginationWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(
      builder: (context, provider, child) {
        return FirestorePaginationWidget(
          totalDocCount: provider.performanceReportDocCount,
          pageSize: provider.performanceReportPageSize,
          currentPageIndex: provider.performanceReportCurrentPageIndex,
          isLoading: provider.isLoadingPerformanceReport,
          callType: '',
          onPageSelected: (pageIndex, callType) {
            provider.fetchPerformanceReportAtPage(
              pageIndex,
              regionQuery: provider.selectedPerformanceRegion,
              routeQuery: provider.selectedPerformanceRoute,
              staffType: provider.selectedPerformanceStaffType,
              staffName: provider.selectedPerformanceStaffName,
              fromDate: provider.fromCustomerReportDate,
              toDate: provider.toCustomerReportDate,
            );
          },
          onPreviousPage: () {
            provider.fetchPerformanceReportAtPage(
              provider.performanceReportCurrentPageIndex - 1,
              regionQuery: provider.selectedPerformanceRegion,
              routeQuery: provider.selectedPerformanceRoute,
              staffType: provider.selectedPerformanceStaffType,
              staffName: provider.selectedPerformanceStaffName,
              fromDate: provider.fromCustomerReportDate,
              toDate: provider.toCustomerReportDate,
            );
          },
          onNextPage: (callType) {
            provider.fetchPerformanceReportAtPage(
              provider.performanceReportCurrentPageIndex + 1,
              regionQuery: provider.selectedPerformanceRegion,
              routeQuery: provider.selectedPerformanceRoute,
              staffType: provider.selectedPerformanceStaffType,
              staffName: provider.selectedPerformanceStaffName,
              fromDate: provider.fromCustomerReportDate,
              toDate: provider.toCustomerReportDate,
            );
          },
          selectedColor: const Color(0xFF3F9DFF),
          unselectedColor: Colors.white,
          borderColor: const Color(0xFF9B9B9B),
          textColor: const Color(0xFF111111),
          selectedTextColor: Colors.white,
        );
      },
    );
  }
}

class PerformanceStaffAutocomplete extends StatefulWidget {
  final List<String> options;
  final String initialValue;
  final ValueChanged<String> onChanged;
  final String hintText;
  final bool isRegionSelected;

  const PerformanceStaffAutocomplete({
    super.key,
    required this.options,
    required this.initialValue,
    required this.onChanged,
    this.hintText = 'Select Staff',
    this.isRegionSelected = true,
  });

  @override
  State<PerformanceStaffAutocomplete> createState() =>
      _PerformanceStaffAutocompleteState();
}

class _PerformanceStaffAutocompleteState
    extends State<PerformanceStaffAutocomplete> {
  late TextEditingController _textController;
  late ValueNotifier<List<String>> _optionsNotifier;
  final FocusNode _focusNode = FocusNode();
  final LayerLink _layerLink = LayerLink();
  OverlayEntry? _overlayEntry;
  bool _isOpen = false;

  @override
  void initState() {
    super.initState();
    _textController = TextEditingController(text: widget.initialValue);
    _optionsNotifier = ValueNotifier<List<String>>(widget.options);
    _focusNode.addListener(() {
      if (_focusNode.hasFocus) {
        _showOverlay();
      } else {
        Future.delayed(const Duration(milliseconds: 200), () {
          if (mounted && !_focusNode.hasFocus) {
            _hideOverlay();
          }
        });
      }
    });
  }

  @override
  void didUpdateWidget(covariant PerformanceStaffAutocomplete oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialValue != _textController.text) {
      _textController.text = widget.initialValue;
    }
    _optionsNotifier.value = widget.options;
  }

  @override
  void dispose() {
    _hideOverlay();
    _textController.dispose();
    _optionsNotifier.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  List<String> _getFilteredOptions() {
    if (!widget.isRegionSelected || _optionsNotifier.value.isEmpty) {
      return [];
    }
    final text = _textController.text.trim();
    if (text.isEmpty || text == widget.hintText) {
      return _optionsNotifier.value;
    }
    return _optionsNotifier.value
        .where((opt) => opt.toLowerCase().contains(text.toLowerCase()))
        .toList();
  }

  void _showOverlay() {
    if (!mounted) return;
    if (_isOpen) return;

    final overlay = Overlay.of(context);
    final renderBox = context.findRenderObject() as RenderBox?;
    final size = renderBox?.size ?? const Size(220, 48);

    _overlayEntry = OverlayEntry(
      builder: (context) {
        return Positioned(
          width: size.width,
          child: CompositedTransformFollower(
            link: _layerLink,
            showWhenUnlinked: false,
            offset: Offset(0.0, size.height + 5.0),
            child: Material(
              elevation: 6.0,
              borderRadius: BorderRadius.circular(16),
              color: Colors.white,
              child: Container(
                constraints: const BoxConstraints(maxHeight: 250),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: Colors.white,
                  border: Border.all(color: Colors.grey.shade300),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: AnimatedBuilder(
                  animation: Listenable.merge([_textController, _optionsNotifier]),
                  builder: (context, _) => _buildOptionsList(),
                ),
              ),
            ),
          ),
        );
      },
    );

    overlay.insert(_overlayEntry!);
    _isOpen = true;
  }

  void _hideOverlay() {
    if (_isOpen) {
      _overlayEntry?.remove();
      _overlayEntry = null;
      _isOpen = false;
    }
  }

  void _toggleOverlay() {
    if (_isOpen) {
      _focusNode.unfocus();
      _hideOverlay();
    } else {
      _focusNode.requestFocus();
      _showOverlay();
    }
  }

  Widget _buildOptionsList() {
    if (!widget.isRegionSelected) {
      return Padding(
        padding: const EdgeInsets.all(16.0),
        child: Text(
          'Please select region first',
          style: GoogleFonts.poppins(
            fontSize: 12,
            color: Colors.grey,
          ),
        ),
      );
    }

    final filtered = _getFilteredOptions();

    if (filtered.isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(16.0),
        child: Text(
          'No staff found',
          style: GoogleFonts.poppins(
            fontSize: 12,
            color: Colors.grey,
          ),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 6),
      shrinkWrap: true,
      itemCount: filtered.length,
      itemBuilder: (BuildContext context, int index) {
        final option = filtered[index];
        return InkWell(
          onTap: () {
            _textController.text = option;
            widget.onChanged(option);
            _focusNode.unfocus();
            _hideOverlay();
          },
          hoverColor: const Color(0xFFF3F7FF),
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 10,
            ),
            child: Text(
              option,
              style: GoogleFonts.poppins(
                fontSize: 13,
                color: const Color(0xFF111111),
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return CompositedTransformTarget(
      link: _layerLink,
      child: Container(
        height: 48,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(
            color: const Color(0xFF9B9B9B).withOpacity(0.6),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        padding: const EdgeInsets.symmetric(horizontal: 14),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: _textController,
                focusNode: _focusNode,
                onTap: () {
                  _showOverlay();
                },
                onChanged: (val) {
                  widget.onChanged(val);
                  _showOverlay();
                },
                style: GoogleFonts.poppins(
                  fontSize: 13,
                  color: const Color(0xFF111111),
                  fontWeight: FontWeight.w400,
                ),
                decoration: InputDecoration(
                  hintText: widget.hintText,
                  hintStyle: GoogleFonts.poppins(
                    fontSize: 13,
                    color: Colors.grey.shade600,
                    fontWeight: FontWeight.w400,
                  ),
                  border: InputBorder.none,
                  isDense: true,
                  contentPadding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
            InkWell(
              onTap: _toggleOverlay,
              child: const Icon(
                Icons.keyboard_arrow_down_rounded,
                color: Color(0xFF545454),
                size: 22,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
